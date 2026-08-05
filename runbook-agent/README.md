# Runbook Agent（仓库运行手册智能体）

| | |
|---|---|
| 状态 | **起步** |
| 语言 | Marqdo ≥ 0.1.1 |
| 目标 | 用可执行 `.mq.md` 手册操作仓库；智能体生成/更新手册 |

## 它是什么（人话）

- **Runbook** = 打开能读、运行能干的操作说明书（`.mq.md`）。
- **Agent** = 根据模板/仓库线索，写出或更新这些说明书。
- 第一期先做：**可跑的手册** + **会写新手册文件的脚手架智能体**（尚不接大模型；证明语言与工作流）。

## 目录

```
runbook-agent/
  index.mq.md           # 入口：打印导航并跑默认检查
  run.ps1               # 设置 MARQDO_LIB 后调用 marqdo
  runbooks/             # 人工维护的可执行手册
  agents/               # 智能体程序（生成手册）
  templates/            # 生成时用的骨架
  reports/              # 运行产物（gitignore）
```

注意：`marqdo run path/to/file.mq.md` 会把 **cwd 设为该文件所在目录**。因此 `runbooks/`、`agents/` 里访问项目根文件要用 `../…`。

## 怎么跑

在 **本目录** 下：

```powershell
.\run.ps1 run index.mq.md
.\run.ps1 run runbooks/check-repo.mq.md
.\run.ps1 run agents/scaffold-runbook.mq.md
```

`run.ps1` 默认把 `MARQDO_LIB` 指到旁路 `..\marqdo\lib`。若 CLI/库在别处，可改脚本顶部变量。

## 下一阶段

1. 接 Cursor / LLM：按 `../marqdo/skills/marqdo` 生成更完整手册  
2. 针对目标仓库路径做探测（Cargo.toml、package.json、测试命令）  
3. `marqdo catalog` 汇总 runbooks 知识页  
