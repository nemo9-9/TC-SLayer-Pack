$lines = @()
foreach ($hive in 'HKLM:\SOFTWARE\Classes','HKCU:\Software\Classes') {
  Get-ChildItem $hive -Name | Where-Object { $_ -like '.*' } | ForEach-Object {
    $progid = (Get-ItemProperty -Path (Join-Path $hive $_) -ErrorAction SilentlyContinue).'(default)'
    if ($progid -like 'AIMP*') { $lines += "$_,$progid" }
  }
}
$lines | Sort-Object -Unique | Set-Content fta-AIMP.cfg -Encoding ASCII
