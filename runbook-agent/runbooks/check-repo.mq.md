---
title: check-repo
description: Inspect the runbook-agent project root and write reports/check-repo.txt
> lib/fs.mq.md
> lib/sys.mq.md
> lib/time.mq.md
---

# main

check-repo runbook. Note: marqdo sets cwd to this file's folder (runbooks/), so project files are referenced with ../.

> print text==== runbook: check-repo ===

*`root` = > cwd *
> print text=File cwd (runbooks/):
> print text=`root`

> ensure_reports_dir
> inspect_layout
> write_report

> print text=[ok] report written to ../reports/check-repo.txt

## ensure_reports_dir

*`has` = > exists path=../reports *
+ `has`
  > print text=[ok] ../reports exists
+ *
  > make_dir path=../reports
  > print text=[ok] created ../reports

---

## inspect_layout

> print text=--- layout ---

*`readme_ok` = > exists path=../README.md *
+ `readme_ok`
  > print text=[ok] README.md
+ *
  > print text=[missing] README.md

*`rb_ok` = > exists path=../runbooks *
+ `rb_ok`
  > print text=[ok] runbooks/
+ *
  > print text=[missing] runbooks/

*`ag_ok` = > exists path=../agents *
+ `ag_ok`
  > print text=[ok] agents/
+ *
  > print text=[missing] agents/

*`tpl_ok` = > exists path=../templates *
+ `tpl_ok`
  > print text=[ok] templates/
+ *
  > print text=[missing] templates/

*`names` = > list_dir path=.. *
> print text=Project top-level names:
> print text=`names`

---

## write_report

*`ts` = > now_unix *
*`ts_t` = > str value=`ts` *
> write_text path=../reports/check-repo.txt text=Runbook Agent check-repo report
> append_text path=../reports/check-repo.txt text=; see console for layout; unix_time=
> append_text path=../reports/check-repo.txt text=`ts_t`

****
