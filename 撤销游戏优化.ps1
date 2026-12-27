# 撤销游戏优化(20261204_233858)— 以管理员身份运行即可恢复本次全部更改
$ErrorActionPreference='SilentlyContinue'
powercfg /setactive 381b4222-f694-41f0-9685-ff5bb260df2e  # 恢复原电源计划
reg delete "HKCU\SOFTWARE\Microsoft\GameBar" /v AutoGameModeEnabled /f 2>$null | Out-Null  # 原来不存在,撤销即删除
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 1 /f | Out-Null  # 原值: 1
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /f 2>$null | Out-Null  # 原来不存在,撤销即删除
Write-Output "已恢复本次游戏优化的全部更改(原有值已写回,新增值已删除,电源计划已切回)。部分设置重启后完全生效。"
