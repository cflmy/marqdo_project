---
title: scaffold-runbook agent
description: Phase-1 agent — copy the skeleton into runbooks/ as a new executable handbook
> lib/fs.mq.md
> lib/sys.mq.md
---

# main

scaffold-runbook agent (phase 1, no LLM yet). cwd is agents/, so templates and runbooks are under ../.

> print text==== agent: scaffold-runbook ===

*`tpl_ok` = > exists path=../templates/runbook-skeleton.mq.md *
+ `tpl_ok`
  > scaffold
+ *
  > print text=[fail] missing ../templates/runbook-skeleton.mq.md

## scaffold

*`src` = > read_text path=../templates/runbook-skeleton.mq.md *
> write_text path=../runbooks/generated-demo.mq.md text=`src`

*`out_ok` = > exists path=../runbooks/generated-demo.mq.md *
+ `out_ok`
  > print text=[ok] wrote ../runbooks/generated-demo.mq.md
  > print text=Run it with:
  > print text=  .\run.ps1 run runbooks/generated-demo.mq.md
+ *
  > print text=[fail] write did not create output file

---
