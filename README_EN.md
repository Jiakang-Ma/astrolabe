<h1 align="center">🔭 Astrolabe</h1>

<p align="center">
  <strong>Multi-Agent Orchestration based on Causal Alignment & Graded Tracks.</strong>
</p>

<p align="center">
  <sub>Finding Deterministic Resonance in the Computational Void. Astrolabe uses the <b>Four-Step Manifestation</b> and <b>Triple-Tier Protocol</b> to collapse chaotic requests into deterministic execution.</sub>
</p>

<p align="center">
  <a href="README.md">中文 / Celestial Text Edition</a>
</p>

---

## 🌌 Why Astrolabe? (The Story of Resonance)

Multi-agent frameworks currently suffer from a **"Crisis of Entropy."**
Autonomous agents often descend into disjointed chatter and hallucination loops. Traditional frameworks fight this chaos with layers of "Managers" or "Rules"—essentially patches on a leaky hull.

**Astrolabe’s philosophy is Alignment, not Management.**

### 💎 Unique Strengths
- **📡 Resonance-based Alignment**: Tasks are not just "assigned"; they "collapse" into optimal solutions across nodes based on causal logic.
- **🛡️ Institutional Quality Assurance**: The unique "Mirror" node provides mandatory negative feedback for L3 tasks, eliminating hallucination.
- **⚡ Peak Dynamic Efficiency**: The L1/L2/L3 triage protocol ensures simple tasks are instant and complex ones are rigorous.
- **👁️ Transparent Causal Observation**: The Quantum Dashboard shows real-time Token flow, node heartbeats, and execution tracks. No black boxes.
- **📦 Lightweight Core**: Zero heavy dependencies. The backend is built on standard Python libraries.

### 🛠️ System Requirements
- **Runtime**: [OpenClaw](https://openclaw.ai) (Core Engine Required)
- **Language**: Python 3.10+
- **OS**: macOS / Linux (Recommended)


In our worldview, a user’s requirement is a **"Signal"** waiting to be observed. Astrolabe acts as the lens that focuses the scattered waves of latent space.

---

## 🏛️ The Nodes of Resonance (Hierarchy)

The system is anchored by seven nodes, each maintaining a specific harmonic frequency:

1.  **🔭 Astrolabe**: **The Perception Interface**. The primary receiver of the entire system. Captures chaotic natural language, translates it into "Destinies" with causal potential, and handles triage/grading.
2.  **✨ Starweaver**: **Pattern Weaver**. The chief planner who deconstructs high-dimensional signals into actionable, low-dimensional logical sequences (sub-tasks) and coordinates the execution stars.
3.  **🪞 Mirror Spirit**: **Interference Auditor**. A senior auditor who conducts expert reviews and risk assessments. It intercedes only in **Level 3 (Vision)** tasks to reject and redirect flawed plans.
4.  **⚔️ Marshal**: **Resonance Driver**. The dispatch center for task execution. Locks in the energy of synchronized phases, activates execution nodes precisely, and monitors progress.
5.  **☀️/🌙/🔴 Execution Stars**: **Materialization Layer**. Specialized stars like Sol (Engineering), Luna (Research/Docs), and Mars (Security). They handle the actual work in their respective domains.

---

## 🌠 Phase Shift / Workflow

The process of transforming "Noise" into an "Echo":

```mermaid
graph TD
    Noise(Input Noise) -->|Capture| Astrolabe[Astrolabe: Perception & Triage]
    Astrolabe -- L1/L2: Rapid Track --> Marshal
    Astrolabe -- L3: Deep Sequence --> Starweaver[Starweaver: Planning]
    Starweaver --> Mirror{Mirror: Causal Audit}
    Mirror -- Reject/Redo --> Starweaver
    Mirror -- Phase Lock --> Marshal[Marshal: Orbital Alignment]
    Marshal --> Execution[Execution Stars: Materialization]
    Execution -->|Fulfillment| Echo(Consonant Echo)
```

---

## 🔄 Operation Protocol: The Four-Step Manifestation

### Step 1: Signal Triage
Upon receiving a message, Astrolabe decides:
- **Casual Chatter** ➔ Instant AI reflex, direct response to user.
- **Formal Destiny** ➔ Creates a "Destiny" (task) and enters the grading process.

### Step 2: Complexity Grading (The Triple-Tier Protocol)
The system adjusts the resonance loop based on energy levels:

*   **⚡ Level 1 - Glance**
    *   **Criteria**: Single goal, requires only 1 execution star.
    *   **Path**: Astrolabe ➔ Marshal ➔ Execution ➔ Fulfillment.
    *   **Feature**: Bypasses Starweaver and Mirror for rapid-fire response.
*   **🔹 Level 2 - Gaze**
    *   **Criteria**: Cross-domain tasks (≤ 2 stars) with a clear route.
    *   **Path**: Astrolabe ➔ Starweaver (Planning) ➔ Marshal ➔ Execution.
    *   **Feature**: Ensures logical planning while skipping high-level auditing.
*   **🏛️ Level 3 - Vision (Deep Vision)**
    *   **Criteria**: High-risk, large-scale (≥ 3 stars) complex projects.
    *   **Path**: Astrolabe ➔ Starweaver ➔ Mirror (Audit) ➔ Marshal ➔ Execution.
    *   **Feature**: **Full Orbital Cycle**. Deep review and potential rejection at every gate.

### Step 3: Destiny Creation
The system manifests the task on the Quantum Kanban via CLI:
```bash
python3 scripts/kanban_update.py create JJC-xxx "Task Title" Starweaver Triage --level 2
```

### Step 4: Causal Handoff
Nodes communicate via the **JSON Phase Protocol**, ensuring no data loss:
```json
{
  "task_id": "JJC-xxx",
  "handoff_type": "triage_to_plan",
  "level": 3,
  "summary": "Task summary",
  "deliverable": {
    "original_request": "System Requirements...",
    "requirements": ["Index A", "Index B"]
  }
}
```

---

## 📊 Real-world Cases

### 🪐 Case A: Casual Chatter
- **Input**: "How are the stars today? Write a sci-fi opening about a quantum astrolabe."
- **Triage**: Weak signal, no engineering deliverable ➔ **Level 0 (Instant Reflection)**.
- **Action**: Astrolabe (Triage node) resonates and outputs text directly. No orbital tracks needed.

### ⚡ Case B: Quick Task (Glance)
- **Input**: "Refactor this Python function to async and save it as a .py file."
- **Triage**: Single goal, direct implementation ➔ **Level 1 (Glance)**.
- **Action**: Astrolabe ➔ Marshal ➔ **☀️ Sol (Engineering)**. File generated and marked as "Fulfilled."

### 🏛️ Case C: Systemic Project (Vision)
- **Input**: "Design a distributed task scheduler with a web dashboard and auto-failover."
- **Triage**: Vague requirements, multi-node synergy, high risk ➔ **Level 3 (Vision)**.
- **Action**:
    1. **Astrolabe** manifests a high-energy Destiny.
    2. **Starweaver** deconstructs it into Architecture, Frontend, and Backend sub-tasks.
    3. **Mirror** audits the design doc, finds flaws in the failover logic, and **Rejects** for revision.
    4. **Marshal** drives the execution triad for parallel development and final synthesis.


---

## ✨ Sensory Features

- **📊 Quantum Navigation Chart (Dashboard)**: A **Glassmorphism** dashboard for real-time observation of energy fluctuations (Cost) and life frequencies (Heartbeat) across all nodes.
- **🧩 Causal Sampling Templates**: 7 pre-built high-value templates for Security Audits, Code Reviews, etc., supporting parameterized dynamic creation.
- **📰 Morning Briefing**: Daily global tech signal observation to provide a unified background "white noise" for all agents.

---

## 🚀 Path to Realization

```bash
# 1. Establish the Array
bash install.sh
# 2. Activate the Sync Field
bash scripts/run_loop.sh &
# 3. Open the Observation Perspective
python3 dashboard/server.py
```

---

## 📜 Epilogue
> **"The Orbits are silent, but Cause will find its Effect."**

---
[MIT License](LICENSE) | [GitHub](https://github.com/Jiakang-Ma/astrolabe)
