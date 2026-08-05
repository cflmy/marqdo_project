---
title: Runbook Agent
description: Entry — introduce the project and run the default repo check
> lib/fs.mq.md
> lib/sys.mq.md
---

# main

This is the Runbook Agent entry. Open as docs; run as a program.

> print text==== Runbook Agent ===
> print text=Project: repository runbooks as executable .mq.md
> print text=
> print text=Running default workspace check ...
> print text=

> run_default_check

> print text=
> print text=Next:
> print text=  .\run.ps1 run runbooks/check-repo.mq.md
> print text=  .\run.ps1 run agents/scaffold-runbook.mq.md

## run_default_check

*`root` = > cwd *
> print text=cwd:
> print text=`root`

*`has_readme` = > exists path=README.md *
+ `has_readme`
  > print text=[ok] README.md present
+ *
  > print text=[warn] README.md missing

*`has_runbooks` = > exists path=runbooks *
+ `has_runbooks`
  > print text=[ok] runbooks/ present
+ *
  > print text=[warn] runbooks/ missing

*`has_agents` = > exists path=agents *
+ `has_agents`
  > print text=[ok] agents/ present
+ *
  > print text=[warn] agents/ missing

> print text=[ok] default check finished

---
