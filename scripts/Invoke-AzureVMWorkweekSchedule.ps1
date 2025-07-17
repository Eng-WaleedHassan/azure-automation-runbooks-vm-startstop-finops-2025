# Azure Automation Runbook (Managed Identity) - Sun-Thu KSA/Egypt Business Hours VM Scheduler
param([ValidateSet('Start','Stop')][string]$Action='Stop', [string]$TagName='AutoSchedule', [string]$TagValue='SunThu')
Connect-AzAccount -Identity | Out-Null
$vms = Get-AzVM | Where-Object { $_.Tags[$TagName] -eq $TagValue }
foreach ($vm in $vms) { if ($Action -eq 'Stop') { Stop-AzVM -ResourceGroupName $vm.ResourceGroupName -Name $vm.Name -Force -NoWait } else { Start-AzVM -ResourceGroupName $vm.ResourceGroupName -Name $vm.Name -NoWait } }
