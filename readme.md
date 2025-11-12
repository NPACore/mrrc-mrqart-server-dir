# MRQART Server
This computer lives in the Prisma1 control room. 
This readme file is  ~mrrc/src/readme.md

Other related servers include
  * `cerebro2` HPC head node also running flywheel engine listener and dicom sqlitedb creation (via gyrus mount).
  * `zeus` RAID host for /raidzeus/ and flywheel VM host
  * `recontwix` (aka `ptx`). Beefier server for offline TWIX reconstruction (yarra), multi-tilt slice angle orientation, FIRE(?).

See https://wiki.mrrc.pitt.edu/doku.php?id=it for more.

## Projects directories

 * `mrrc-hdr-qa/` python project for both realtime web ui and nighly protcol QC alerts

 * `yarra`        offline image reconstruction. moved to recontwix/ptx server. (link to `/raidzeus/yarra/`
 * `fw-mrrcqa/`   flyhweel QA runner
 * `mrqart/`      proof of concept lisp verson of near-realtime dicom inotify-over-samba listener
 * `lncdtools/`   support functions namely for bash scripting (`dryrun`, `mknii`)

## Cron

mrrc-hdr-qa sqlite database is built on npac@cerebro w/ to access mount to dicom session store on gyrus.
That db DB is sync here at 4am.

```
# 20241125 using npac_ecdsa. cerebro runs at 12:30am
  0  4    *   *   *   rsync npac-cerebro2:src/mrrc-hdr-qa/db.sqlite ~/src/mrrc-hdr-qa
```


 * TODO(20251112): QA email Alerting should also happen here
 * TODO(20251112): QA protocol page to mrqart:/var/www/html/protocol/ for internal http://10.48.88.92/protocol/; 

## Notes

20251112WF - readme, dedicate mrrc@mrqart repo. In lieu of proper submodule setup, see `repos.txt`.
