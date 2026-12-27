$ids = @()
foreach ($hive in 'HKLM:\SOFTWARE\Classes','HKCU:\Software\Classes') {
  $ids += (Get-ChildItem $hive -Name | Where-Object { $_ -like 'XnViewMP.*' })
}
$ids = $ids | Sort-Object -Unique
$ids | ForEach-Object { ".$($_.Substring(9)),$_" } | Set-Content fta-XNVeiwMP.cfg -Encoding ASCII
