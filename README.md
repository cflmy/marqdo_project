# marqdo_project

用 **Marqdo** 做真实项目验证的工作区。每个子目录是一个**独立项目**。

| 项目 | 说明 |
|------|------|
| [`runbook-agent/`](runbook-agent/) | 仓库运行手册智能体（第一个项目） |

语言与标准库来自旁路仓库 [`../marqdo`](../marqdo)（CLI ≥ 0.1.1）。运行子项目时请用该项目内的 `run.ps1`，它会设置 `MARQDO_LIB`。
