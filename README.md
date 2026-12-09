# MyRDP · Windows 原生 RDP 设置与诊断中心

MyRDP 是一个 Windows 桌面管理工具，专注于配置和诊断 Windows 自带的远程桌面（RDP）。它不是远程串流软件，不实现视频采集、编码传输或远程画面接收，也不替代 Windows 自带的 mstsc。

## 功能范围

- **总览**：查看远程桌面服务、RDP TCP 监听、UDP 绑定，以及当前被控端/控制端配置摘要。
- **被控端设置**：管理 RDP 传输策略、GPU 硬件渲染、H.264 硬件编码、AVC444、WDDM、帧间隔/FPS 相关设置；检查 TermService、端口监听和防火墙规则。
- **控制端设置**：管理本机 RDP 客户端 UDP 策略，支持导出 .rdp 配置文件（显示、缩放、多屏、网络检测、缓存和视觉效果）；不修改全局显示设置。
- **网络诊断**：检查 TCP 连通性、ICMP 延迟，调用 Tailscale CLI 查看 ping 直连/中继、连接状态和 netcheck。
- **会话与性能诊断**：读取 RDP 事件日志、可用的帧率性能计数器及 NVIDIA 编码/解码利用率，支持导出诊断文本。
- **版本更新**：通过 GitHub main 更新 PowerShell 面板源码，支持校验、离线启动和上一版源码回退。

## 明确不做的事情

- 不集成 Sunshine、Moonlight、Parsec 或 RustDesk 串流引擎。
- 不采集、编码、转发或接收远程桌面视频画面。
- 不承诺通过修改注册表就能强制实现某个实际 FPS、HDR、HEVC、AV1 或 4:4:4 输出；实际能力由 Windows 版本、客户端、GPU、驱动和连接路径共同决定。
- 不自动开启远程访问、不自动开放公网端口、不创建后台远控服务。

## 使用

1. 从 [GitHub Releases](https://github.com/yeqiu233/myrdp/releases) 下载 `MyRDP-x.y.z.exe`。
2. 双击运行。启动器会把内置面板源码初始化到 `%LocalAppData%\MyRDP`。
3. 启动时尝试从 GitHub main 获取新版源码；网络不可用时使用本地缓存。
4. 面板需要管理员权限时会显示 Windows UAC 提示。
5. 修改系统配置前会显示确认；默认不备份注册表、不自动重启 Windows。

## 版本与更新规则

当前版本：**v1.1.8**。

- 每次功能更新或修复只递增补丁版本，例如 `1.1.8 → 1.1.9`。
- 普通面板功能、界面和检测逻辑更新，只需更新根目录 `RDP-Panel.ps1`、版本号和 `CHANGELOG.md`，不需要重建 EXE。
- 只有 `Launcher/` 启动器本身或启动器构建流程变化时，才需要重新构建 EXE。
- 源码更新会校验 Git blob SHA-1、文件长度、UTF-8 BOM、版本和 PowerShell 语法；校验通过才替换本地缓存。
- 源码缓存和日志位于 `%LocalAppData%\MyRDP`；更新失败时继续使用本地源码，上一版源码保留为 `RDP-Panel.ps1.previous`。

> Git blob 哈希用于校验下载内容与 GitHub 仓库对象一致，不等于发布者数字签名。EXE 当前未签名，请仅从本仓库 Releases 下载。

## 运行要求

- Windows 10/11。
- Windows PowerShell 5.1、WPF、.NET Framework 4.8。
- 部分系统配置操作需要管理员权限。
- Tailscale 与 NVIDIA 诊断分别要求对应 CLI/驱动工具已安装；未安装时对应检查不可用，不影响 RDP 基础设置。

- v1.1.7：总览与本机检查默认中文简明结果，可切换原始报告或导出 TXT；客户端连接类型可手动选择，带宽自动检测可关闭。帧率档位 30/60/90/120/144/240 FPS，90 及以上实验值，不保证实际输出。

## 远程桌面账号管理

被控端读取 Administrators 与 Remote Desktop Users 的直接成员（按组 SID，兼容中文/英文系统），并可取消筛选查看本机其他账号和已删除账号的残留配置。支持授予/移除本地账号的直接 RDP 授权、启用/停用账号、删除普通本地账号、可选清理用户配置（通过 Windows Win32_UserProfile），不删除域或云端账号，不清理安全审计日志。管理员组权限和实际登录权受系统/域策略影响。删除及停用保护当前、内置、使用中账号和最后一个已启用的直接本地管理员；删除配置默认关闭，需确认。仅支持有 LocalAccounts 模块的 64 位 Windows PowerShell。
