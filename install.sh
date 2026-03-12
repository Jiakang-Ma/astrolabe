#!/bin/bash
# ══════════════════════════════════════════════════════════════
# 🔭 占星术塔 · Astrolabe 一键安装与注册脚本
# ══════════════════════════════════════════════════════════════
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OC_HOME="$HOME/.openclaw"
OC_CFG="$OC_HOME/openclaw.json"

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'

banner() {
  echo ""
  echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
  echo -e "${BLUE}║  🔭  占星术塔 · Astrolabe Multi-Agent   ║${NC}"
  echo -e "${BLUE}║       一键安装与注册                        ║${NC}"
  echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
  echo ""
}

log()   { echo -e "${GREEN}✅ $1${NC}"; }
warn()  { echo -e "${YELLOW}⚠️  $1${NC}"; }
error() { echo -e "${RED}❌ $1${NC}"; }
info()  { echo -e "${BLUE}ℹ️  $1${NC}"; }

check_deps() {
  info "检查环境依赖..."
  if ! command -v openclaw &>/dev/null; then
    error "未找到 openclaw CLI。请先安装 OpenClaw。"
    exit 1
  fi
  if [ ! -f "$OC_CFG" ]; then
    error "未找到 openclaw.json。请先运行 openclaw 完成初始化。"
    exit 1
  fi
  log "环境检查通过"
}

create_workspaces() {
  info "创建七曜星位工作区 (Workspaces)..."
  AGENTS=(astrolabe starweaver mirror marshal sol luna mars)
  for agent in "${AGENTS[@]}"; do
    ws="$OC_HOME/workspace-$agent"
    mkdir -p "$ws/skills"
    # 部署 SOUL.md
    if [ -f "$REPO_DIR/agents/$agent/SOUL.md" ]; then
      cp "$REPO_DIR/agents/$agent/SOUL.md" "$ws/SOUL.md"
    fi
    # 部署通用协议
    cat > "$ws/AGENTS.md" << 'EOF'
# 🌠 星轨协议
1. 接到星命先回复"感应成功"。
2. 输出必须包含：星命ID、执行结果、摘要。
3. 发现因果悖论或阻塞，及时上报执星官。
EOF
    log "[已就绪] $ws"
  done
}

register_agents() {
  info "正在注册七曜 Agent 到 OpenClaw..."
  python3 << 'PYEOF'
import json, pathlib
cfg_path = pathlib.Path.home() / '.openclaw' / 'openclaw.json'
cfg = json.loads(cfg_path.read_text())

AGENTS = [
    {"id": "astrolabe",  "subagents": {"allowAgents": ["starweaver"]}},
    {"id": "starweaver", "subagents": {"allowAgents": ["mirror", "marshal"]}},
    {"id": "mirror",     "subagents": {"allowAgents": ["starweaver", "marshal"]}},
    {"id": "marshal",    "subagents": {"allowAgents": ["sol", "luna", "mars"]}},
    {"id": "sol",        "subagents": {"allowAgents": ["marshal", "mars"]}},
    {"id": "luna",       "subagents": {"allowAgents": ["marshal"]}},
    {"id": "mars",       "subagents": {"allowAgents": ["marshal", "sol"]}},
]

agents_cfg = cfg.setdefault('agents', {})
agents_list = agents_cfg.get('list', [])
existing_ids = {a['id'] for a in agents_list}

for ag in AGENTS:
    ag_id = ag['id']
    ws = str(pathlib.Path.home() / f'.openclaw/workspace-{ag_id}')
    if ag_id not in existing_ids:
        entry = {'id': ag_id, 'workspace': ws, **ag}
        agents_list.append(entry)
        print(f'  [+新注册] {ag_id}')
    else:
        # 更新已存在的 workspace
        for item in agents_list:
            if item['id'] == ag_id:
                item['workspace'] = ws
        print(f'  [~已同步] {ag_id}')

agents_cfg['list'] = agents_list
cfg_path.write_text(json.dumps(cfg, ensure_ascii=False, indent=2))
PYEOF
}

init_data() {
  info "初始化塔内星图数据..."
  mkdir -p "$REPO_DIR/data"
  for f in live_status.json agent_config.json review_cache.json; do
    [ ! -f "$REPO_DIR/data/$f" ] && echo '{}' > "$REPO_DIR/data/$f"
  done
  
  if [ ! -f "$REPO_DIR/data/tasks_source.json" ]; then
    cat > "$REPO_DIR/data/tasks_source.json" << 'EOF'
[
  {
    "id": "AST-INIT-001",
    "title": "🔭 占星术塔开启",
    "star": "执星官",
    "org": "执星官",
    "state": "Done",
    "now": "星轨已校准，七曜归位",
    "flow_log": [
      {"at": "2024-03-08T12:00:00Z", "from": "求问者", "to": "执星官", "remark": "开启占星术塔一键安装"}
    ]
  }
]
EOF
  fi
}

final_sync() {
  info "执行首次星轨同步..."
  export REPO_DIR="$REPO_DIR"
  python3 "$REPO_DIR/scripts/sync_agent_config.py"
  python3 "$REPO_DIR/scripts/refresh_live_data.py"
  log "同步完成"
}

restart_gateway() {
  info "正在重启星轨网关 (Gateway)..."
  openclaw gateway restart || warn "请手动重启网关: openclaw gateway restart"
}

banner
check_deps
create_workspaces
register_agents
init_data
final_sync
restart_gateway

echo -e "\n${GREEN}✨ 占星术塔安装与注册完成！七曜星轨已就绪。${NC}\n"
echo "下一步操作："
echo "  1. 启动看板服务器:    python3 dashboard/server.py"
echo "  2. 开启实时星象监控:  bash scripts/run_loop.sh &"
echo "  3. 访问看板:          http://127.0.0.1:7891/dashboard.html"
echo ""
