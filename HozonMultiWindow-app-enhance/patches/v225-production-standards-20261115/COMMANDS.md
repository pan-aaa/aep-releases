# Actual review commands

From `E:/muwindown/HozonMultiWindow-app-enhance`:

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'patches/v225-production-standards-20261115/audit_production.py'
```

Observed exit code: 0. Full stdout ended with status=passed; 14729 complete production inputs, 46 changed existing/5 added/0 deleted vs V224, 248 exact cumulative changes, and all five original read-only release gates passed. The audit script directly invokes only original production read-only contract functions; it runs no compiler, exporter replay, builder candidate module or release mode.

Directed `rg --files` discovery for AGENTS/CONTRIBUTING/CODING_STANDARDS returned exit 1 with no matches. Explicit ancestor AGENTS paths do not exist. No candidate or production file was changed by these reads.
