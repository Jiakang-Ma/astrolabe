#!/usr/bin/env python3
"""
SQLite 事件日志 — 替代纯 JSON 文件的频繁读写，提供持久化事件流。
零外部依赖（sqlite3 是 Python 标准库）。
"""
import sqlite3
import json
import datetime
import pathlib
import threading

DB_PATH = pathlib.Path(__file__).resolve().parent.parent / 'data' / 'events.db'
_local = threading.local()


def _conn():
    """获取线程本地的 SQLite 连接。"""
    if not hasattr(_local, 'conn') or _local.conn is None:
        DB_PATH.parent.mkdir(parents=True, exist_ok=True)
        _local.conn = sqlite3.connect(str(DB_PATH), check_same_thread=False)
        _local.conn.execute('''CREATE TABLE IF NOT EXISTS events (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            task_id TEXT NOT NULL,
            event_type TEXT NOT NULL,
            agent_id TEXT DEFAULT '',
            payload TEXT DEFAULT '{}',
            created_at TEXT DEFAULT (datetime('now'))
        )''')
        _local.conn.execute('CREATE INDEX IF NOT EXISTS idx_task ON events(task_id)')
        _local.conn.execute('CREATE INDEX IF NOT EXISTS idx_type ON events(event_type)')
        _local.conn.commit()
    return _local.conn


def emit(task_id, event_type, agent_id='', payload=None):
    """写入一条事件记录。"""
    db = _conn()
    db.execute(
        'INSERT INTO events (task_id, event_type, agent_id, payload) VALUES (?,?,?,?)',
        (task_id, event_type, agent_id, json.dumps(payload or {}, ensure_ascii=False))
    )
    db.commit()


def query(task_id, limit=100, event_type=None):
    """查询任务相关事件，按时间倒序。"""
    db = _conn()
    if event_type:
        rows = db.execute(
            'SELECT event_type, agent_id, payload, created_at FROM events '
            'WHERE task_id=? AND event_type=? ORDER BY id DESC LIMIT ?',
            (task_id, event_type, limit)
        ).fetchall()
    else:
        rows = db.execute(
            'SELECT event_type, agent_id, payload, created_at FROM events '
            'WHERE task_id=? ORDER BY id DESC LIMIT ?',
            (task_id, limit)
        ).fetchall()
    return [{'type': r[0], 'agent': r[1], 'payload': json.loads(r[2]), 'at': r[3]} for r in rows]


def query_recent(limit=50):
    """查询最近的事件，不限任务。"""
    db = _conn()
    rows = db.execute(
        'SELECT task_id, event_type, agent_id, payload, created_at FROM events '
        'ORDER BY id DESC LIMIT ?',
        (limit,)
    ).fetchall()
    return [{'task_id': r[0], 'type': r[1], 'agent': r[2], 'payload': json.loads(r[3]), 'at': r[4]} for r in rows]


def stats():
    """返回简要统计。"""
    db = _conn()
    total = db.execute('SELECT COUNT(*) FROM events').fetchone()[0]
    types = db.execute(
        'SELECT event_type, COUNT(*) FROM events GROUP BY event_type ORDER BY COUNT(*) DESC'
    ).fetchall()
    return {
        'total_events': total,
        'by_type': {r[0]: r[1] for r in types},
    }
