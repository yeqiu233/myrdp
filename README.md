# MyRDP · RDP 控制中心

Windows 11 图形化 RDP 调优与诊断面板，基于系统自带 Windows PowerShell 5.1 / WPF，无需额外运行库。

## 安装

- 首次使用：下载 [main 源码 ZIP](https://github.com/yeqiu233/myrdp/archive/refs/heads/main.zip)，或下载 [Releases](https://github.com/yeqiu233/myrdp/releases) 中按需发布的完整 MyRDP ZIP。源码 ZIP 包含最新主程序，但不一定经过 Windows 构建测试。
- 解压到本机独立、管理员控制的 NTFS 目录，双击 Start-RDP-Panel.cmd，确认 UAC。控制端和被控端可使用同一程序。
- v1.0 无升级入口，需手动替换。v1.1.0 使用旧 Release 升级器，可通过 v1.1.1 过渡 Release 更新一次；之后不再依赖 Release。

## 功能

- 被控端：TCP/UDP、GPU、H.264 硬件编码、AVC444、WDDM、帧间隔预设、端口监听、防火墙规则与显卡状态。
- 控制端：UDP 客户端策略、TCP 连通性、启动 mstsc、Tailscale ping/status/netcheck。
- 会话检测：RDP 历史日志、RemoteFX Graphics 帧率采样（如支持）、NVIDIA 编解码利用率、TXT 诊断导出。

## 日常升级（v1.1.1 起）

「版本与升级」→「检查更新」→「下载升级」。通过 GitHub Contents API 直接读取 main 分支 RDP-Panel.ps1，比对文件内 AppVersion。获取的同一份文件快照会校验 Git blob 哈希（SHA-1）、长度、UTF-8 BOM、版本及 PowerShell 语法，用户确认后才原子替换本地脚本；不需要 GitHub Actions、Release 或 ZIP 包。哈希验证是文件一致性检查，不是数字签名；必须信任 main 分支维护者。网络或校验失败则不安装。

升级保留 RDP-Panel.ps1.previous，重新打开面板生效，无须重启 Windows。可使用面板回退，或关闭程序后手动复制 .previous 覆盖主程序。不修改、备份或撤销注册表配置。旧版回退后更新渠道可能随旧版变化。

## 版本及发布规则

- **每次功能更新或修复只递增补丁版本号 1**：1.1.0 → 1.1.1 → 1.1.2 → 1.1.3；除非用户明确要求，不擅自修改主版本号或次版本号。
- 在同一提交中修改 RDP-Panel.ps1 的功能、AppVersion 和 CHANGELOG.md，保留 UTF-8 BOM；提交到 main 即可供面板更新。避免同版本覆盖及多次分散发布。日常功能更新无需构建包。
- 只有需要专门完整 ZIP 时，在 [Actions](https://github.com/yeqiu233/myrdp/actions) 手动运行 Package MyRDP (on demand) 工作流（main 分支）。工作流检查 Windows PowerShell 5.1 语法、WPF 加载，生成 ZIP 与 Release。已存在同版本脚本的 Release 可以补充 ZIP，不能覆盖不同内容。
- 主程序直接升级协议只替换 RDP-Panel.ps1。如果后续增加必要依赖或改为 EXE，应先迁移升级机制或按需提供完整包。
- 日常更新绕过 Windows 构建流程，因此要在提交前验证变更，真实环境测试与签名不能由语法/哈希校验代替。

## 注意事项

启动只读取配置；应用设置需确认，不备份注册表、不自动重启、不修改 NLA 或加密。恢复默认会删除对应自定义值，而非还原先前值。域策略可能覆盖设置。120/144 FPS 为实验参数；H.265、AV1、HDR 不提供未确认的开关。端口监听及历史日志不能证明当前会话 UDP 正在传输；可用 mstsc 连接信息或抓包复核。TCP 测试不验证 UDP。

[微软 RDP 策略文档](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-admx-terminalserver) · [60 FPS 配置](https://learn.microsoft.com/en-us/troubleshoot/windows-server/remote/frame-rate-limited-to-30-fps)
