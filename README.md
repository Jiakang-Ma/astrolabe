<h1 align="center">🔭 占星术塔 · Astrolabe</h1>

<p align="center">
  <strong>基于因果对齐与分级星轨的多智能体协同编排系统</strong><br>
  <strong>Multi-Agent Orchestration System based on Causal Alignment & Graded Tracks.</strong>
</p>

<p align="center">
  <sub>在计算的虚空中，寻找确定性的共鸣。Astrolabe 通过<b>四步起卦法</b>与<b>三级分流协议</b>，将混沌的需求坍缩为确定性的执行流。</sub>
</p>

<p align="center">
  <a href="README_EN.md">English / 🌍 Global Edition</a>
</p>

---

## 🌌 为什么是 Astrolabe？(The Core Story)

当下的 AI 智能体框架正面临一场**“熵增危机”**：
多智能体协作往往陷入无序的对话和循环的幻觉。现有的框架通过增加“管理员”或“规则集”来对抗混乱，但这只是在代码上叠加补丁。

**Astrolabe 的哲学是：对齐，而非管理。**

### 💎 核心优势 / Unique Strengths
- **📡 谐振对齐而非生硬管理**：任务不是被“派发”，而是基于因果律在节点间“坍缩”成最优解。
- **🛡️ 制度化质量保障**：独有的“镜灵”节点为 L3 任务提供强制性负反馈审核，杜绝幻觉扩散。
- **⚡ 极致的动态效率**：L1/L2/L3 三级分流协议，让简单任务秒回，复杂任务严谨。
- **👁️ 全透明因果观测**：量子看板实时展示 Token 消耗、节点心跳与执行轨迹，拒绝黑盒。
- **📦 轻量化核心**：后端基于 Python 标准库构建，零重度依赖，即插即用。

### 🛠️ 环境准备 / System Requirements
- **Runtime**: [OpenClaw](https://openclaw.ai) (必备核心引擎)
- **Language**: Python 3.10+
- **OS**: macOS / Linux (推荐)


在我们的世界观里，用户的每一个需求都是一个待观测的**“信号（Signal）”**。这个信号经过“占星术塔”的处理，由散漫的概率波坍缩为一条清晰的执行路径。

---

## 🏛️ 占星术塔的组织架构 / Nodes of Resonance

系统由七个具有特定固有频率的节点构成，它们共同维持着因果的稳定性：

1.  **🔭 星像仪 (Astrolabe)**：**感测界面**。整个系统的第一接收器。捕捉混沌的自然语言，将其转换为具备因果潜能的“星命”，并进行分拣与复杂度分级。
2.  **✨ 织星者 (Starweaver)**：**模式编织**。首席规划者，将高维信号拆解为可执行的低维逻辑序列（子任务），并协调各执行星的工作。
3.  **🪞 镜灵 (Mirror Spirit)**：**干涉校验**。高级审议者，通过对立面的镜像审视，发现逻辑坍缩的隐患；仅在深观级别（L3）任务中介入，对方案进行风险评估与封驳。
4.  **⚔️ 执星官 (Marshal)**：**共鸣驱动**。任务执行的调度中心，锁定同步相位的能量，精准激活对应的执行节点并监控进度。
5.  **☀️/🌙/🔴 执行三曜 (Stars)**：**物化层**。Sol (工程实现), Luna (深度调研/文档), Mars (安全审计) 等专业执行者，各自负责特定领域的实际工作。

---

## 🌠 相位流转 / Phase Shift

一个指令从“噪声”变为“回响”的过程：

```mermaid
graph TD
    Noise(用户噪声) -->|捕获| Astrolabe[星象仪: 信号感知与分级]
    Astrolabe -- L1/L2: 快速通道 --> Marshal
    Astrolabe -- L3: 深度链条 --> Starweaver[织星者: 模式推演]
    Starweaver --> Mirror{镜灵: 交叉验证}
    Mirror -- 封驳重织 --> Starweaver
    Mirror -- 频率锁定 --> Marshal[执星官: 轨道对齐]
    Marshal --> Execution[执行三曜: 职责物化]
    Execution -->|归位| Echo(共鸣回响)
```

---

## 🔄 运行协议：四步起卦法 / Operation Protocol

### 第一步：信号分拣
星象仪收到消息后会判断：
- **凡人之语** (简单问答/闲聊) ➔ 直接回复。
- **正式星命** (任务指令) ➔ 创建星命，进入分级流程。

### 第二步：复杂度分级 (Grading)
根据任务能量等级，自动调整共鸣回路：

*   **⚡ Level 1 - 浅观 (Glance)**
    *   **判定**：目标单一，仅需1个执行星。
    *   **路径**：星象仪 ➔ 执星官 ➔ 单星执行 ➔ 完成。跳过织星者和镜灵，极速响应。
*   **🔹 Level 2 - 中观 (Gaze)**
    *   **判定**：涉及≤2个执行星，路线明确。
    *   **路径**：星象仪 ➔ 织星者规划 ➔ 执星官 ➔ 执行。需要规划但跳过镜灵审议。
*   **🏛️ Level 3 - 深观 (Vision)**
    *   **判定**：涉及≥3个执行星，高风险或方案不明确。
    *   **路径**：星象仪 ➔ 织星者 ➔ 镜灵审议 ➔ 执星官 ➔ 执行。完整星轨，层层把关。

### 第三步：星命创建 (Manifestation)
使用看板系统记录任务状态：
```bash
python3 scripts/kanban_update.py create JJC-xxx "任务标题" Starweaver 织星者 星象仪 --level 2
```

### 第四步：因果交接 (Handoff)
节点间通过精密的 **JSON 相位协议** 传递状态：
```json
{
  "task_id": "JJC-xxx",
  "handoff_type": "triage_to_plan",
  "level": 2,
  "summary": "任务摘要",
  "deliverable": {
    "original_request": "用户原话",
    "requirements": ["要求1", "要求2"]
  }
}
```

---

## 📊 实际案例 / Real-world Cases

### 🪐 案例 A：凡人之语 (Casual Chat)
- **输入**：“今天星象如何？帮我写个关于量子星盘的小说开头。”
- **判定**：信号强度弱，无固定工程交付物 ➔ **Level 0 (即时反射)**。
- **执行**：星象仪 (Astrolabe) 直接谐振输出，回复文字，无需建立星轨。

### ⚡ 案例 B：浅观任务 (Quick Task)
- **输入**：“帮我把这个 Python 函数重构为异步模式，并保存为 .py 文件。”
- **判定**：目标单一，仅需工程实现 ➔ **Level 1 (Glance)**。
- **执行**：星象仪 ➔ 执星官 ➔ **☀️ 太阳 (Sol)**。生成文件并直接标记“归位”。

### 🏛️ 案例 C：深观项目 (Systemic Project)
- **输入**：“设计一个完整的分布式任务调度系统，要求具备 Web 看板和自动容错。”
- **判定**：需求模糊，多节点协同，高技术风险 ➔ **Level 3 (Vision)**。
- **执行**：
    1. **星象仪** 创建高能星命。
    2. **织星者** 拆解为架构设计、前端开发、后端实现子任务。
    3. **镜灵** 审查设计文档，发现容错机制缺陷并**封驳 (Reject)** 修正。
    4. **执星官** 驱动三曜并行执行，最终汇总成果。


---

## ✨ 量子感官特性 / Sensory Features

- **📊 实时全域星图 (Dashboard)**：基于 **Glassmorphism (玻璃拟态)** 的看板是你实时观测每一个计算节点能量起伏（Cost）与生命频率（Heartbeat）的航海图。
- **🧩 交互式起卦模板**：预设代码审查、安全审计等 7 大高价值模板，支持参数化动态起卦。
- **📰 寰宇要闻 (Morning Brief)**：每日自动校准背景白噪音，确保所有 Agent 协同不偏移时代频率。

---

## 🚀 启动路径 / Path to Realization

```bash
# 1. 建立基阵
bash install.sh
# 2. 激活同步场
bash scripts/run_loop.sh &
# 3. 开启观测视角
python3 dashboard/server.py
```

---

## 📜 寄语 / Epilogue
> **"星轨不语，但因果必达。"**  
> **"The Orbits are silent, but Cause will find its Effect."**

---
[MIT License](LICENSE) | [GitHub](https://github.com/Jiakang-Ma/astrolabe)
