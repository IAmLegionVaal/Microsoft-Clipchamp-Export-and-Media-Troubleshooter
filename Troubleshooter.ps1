#requires -Version 5.1
<# Created by Dewald Pretorius #>
param([string]$OutputPath)
if(-not $OutputPath){$OutputPath="$([Environment]::GetFolderPath('Desktop'))\Clipchamp_Reports"};New-Item $OutputPath -ItemType Directory -Force|Out-Null
$app=Get-AppxPackage '*Clipchamp*' -ErrorAction SilentlyContinue
$gpu=Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue|Select-Object Name,DriverVersion,Status
$events=Get-WinEvent -FilterHashtable @{LogName='Application';StartTime=(Get-Date).AddDays(-5)} -ErrorAction SilentlyContinue|Where-Object Message -match 'Clipchamp|video'|Select-Object -First 50 TimeCreated,Id,ProviderName,Message
@('MICROSOFT CLIPCHAMP DIAGNOSTICS','Created by Dewald Pretorius',"Generated: $(Get-Date)",($app|Select-Object Name,Version,Status,InstallLocation|Format-List|Out-String -Width 220),($gpu|Format-Table -AutoSize|Out-String -Width 220),($events|Format-List|Out-String -Width 220),'Guidance: verify media format, free disk space, app cache, graphics settings, source file availability, export resolution, and network stability.')|Set-Content (Join-Path $OutputPath 'Report.txt') -Encoding UTF8