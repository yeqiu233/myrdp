# MyRDP · RDP 控制中心

Windows 11 图形化 RDP 调优与诊断面板，基于系统自带 Windows PowerShell 5.1 / WPF，无需额外安装运行库。

## 安装

1. 打开 [Releases](https://github.com/yeqiu233/myrdp/releases/latest)，下载 `MyRDP-v版本号.zip`。
2. 解压到本机独立目录（建议管理员控制的 NTFS 目录，不能直接在 ZIP 中运行）。
3. 双击 `Start-RDP-Panel.cmd`，确认 UAC。控制端和被控端可以使用同一套程序。
4. 首次从 v1.0 迁移必须手动下载 v1.1.0 或更新版本；旧版没有升级入口。

如果首个 Release 尚未生成，可以从 [main 源码 ZIP](https://github.com/yeqiu233/myrdp/archive/refs/heads/main.zip) 手动获取当前源码，注意源码未经正式发布检查时不宜用于生产环境。

## 功能

- 被控端：TCP/UDP、GPU、H.264 硬件编码、AVC444、WDDM、帧间隔预设、端口监听、防火墙规则与显卡状态。
- 控制端：UDP 客户端策略、TCP 连通性、启动 mstsc、Tailscale ping/status/netcheck。
- 会话检测：RDP 历史日志、RemoteFX Graphics 实际帧率采样（如系统支持）、NVIDIA 编解码利用率及 TXT 诊断导出。
- 版本与升级：用户点击检查更新，比较正式 Release 版本；用户确认后下载并替换单个程序文件。

## 升级与回退

进入「版本与升级」→「检查更新」→「下载升级」。下载地址固定在本仓库，校验 GitHub API 提供的 SHA-256 摘要、长度、版本、UTF-8 BOM 和 PowerShell 语法；缺少摘要或校验失败则拒绝安装。升级完成后重新启动面板，无需重启 Windows。

升级只替换 RDP-Panel.ps1，保留 RDP-Panel.ps1.previous。可通过「回退上一版程序」回退；若新版本无法启动，关闭面板后手动把 .previous 文件复制回 RDP-Panel.ps1。升级和回退不修改或备份注册表，也不撤销已有的 RDP 设置。

注意：哈希只能核验发布文件一致性，不代表数字签名或代码安全审计。程序以管理员身份执行；请信任并保护仓库维护权限，避免在其他用户可修改的共享目录运行。

## 开发与发布

- 修改 RDP-Panel.ps1 中的功能与 `$script:AppVersion`（如 1.1.0 → 1.1.1），保留 UTF-8 BOM。
- 更新 CHANGELOG.md，将代码提交到 main。GitHub Actions 的 Publish MyRDP 工作流会使用 Windows PowerShell 5.1 检查语法、加载 WPF 界面，然后打包并发布同名版本的 ZIP 和独立 RDP-Panel.ps1。
- 同一个版本不会被覆盖。修复问题后应提高版本号；没有提高版本号的提交不会生成新 Release。
- 可在 Actions 页面手动运行工作流。发布依赖仓库 Actions 启用及 contents: write 权限。
- 当前升级协议仅更新单个 PS1；未来新增必须同步更新的文件时，应先扩展升级器，或要求重新安装完整 ZIP。

## 注意事项

启动仅读取配置，不自动修改；应用设置需确认，不备份注册表、不自动重启，不修改 NLA 或加密。恢复默认会删除管理的自定义值，而非恢复曾经的值。域策略可能覆盖配置。120/144 FPS 为实验参数，不能保证真实帧率；H.265、AV1、HDR 不提供未经确认的开关。端口监听及历史日志不等于当前会话 UDP 正在传输；建议使用 mstsc 连接信息或抓包复核。TCP 测试不验证 UDP。首次发布前仍需在真实 Win11 环境完成端到端测试。

[微软 RDP 策略文档](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-admx-terminalserver) · [60 FPS 配置](https://learn.microsoft.com/en-us/troubleshoot/windows-server/remote/frame-rate-limited-to-30-fps)
