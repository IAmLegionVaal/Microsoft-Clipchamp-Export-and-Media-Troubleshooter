# Microsoft Clipchamp Export and Media Troubleshooter

Created by **Dewald Pretorius**.

The repository includes the original import, export, rendering, codec, acceleration, and media diagnostics plus a guarded `Repair.ps1` helper.

- `Diagnose` records Clipchamp, Edge, and browser-cache state.
- `ResetBrowserCache` requires Clipchamp and Edge to be closed, preserves the existing cache as a timestamped backup, and creates a clean cache folder.

```powershell
.\Repair.ps1 -Action Diagnose
.\Repair.ps1 -Action ResetBrowserCache -WhatIf
.\Repair.ps1 -Action ResetBrowserCache -Confirm
```

The helper does not alter projects or source media. Source-reviewed for Windows PowerShell 5.1; not runtime-tested against every Clipchamp build or export format.
