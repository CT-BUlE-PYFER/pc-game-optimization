# pc-game-optimization

Windows 游戏性能优化注册表备份 + 一键撤销脚本。

## 内容

| 文件 | 说明 |
|---|---|
| `GameDVR.reg` | 关闭 Game DVR / 后台录制相关项 |
| `GameBar.reg` | Game Bar 配置备份 |
| `GameConfigStore.reg` | 游戏配置存储（含 GPU 优先级等） |
| `GraphicsDrivers.reg` | 显卡驱动相关配置 |
| `撤销游戏优化.ps1` | 一键恢复以上注册表项并清理优化状态 |

## 用法

1. 双击对应 `.reg` 文件导入（或 `reg import xxx.reg`）应用优化。
2. 如需回滚，在 PowerShell 中执行：

```powershell
powershell -ExecutionPolicy Bypass -File .\撤销游戏优化.ps1
```

> 注册表文件导出自 Windows 11（i5-14600KF / RTX 5060），不同机器或驱动版本可能存在差异，建议导入前先 `reg export` 备份当前值。