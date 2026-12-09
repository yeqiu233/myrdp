# MyRDP · RDP 控制中心

MyRDP.exe 是 Windows GUI 启动器，主面板继续使用 Windows PowerShell 5.1 + WPF。

## 使用

当前界面版本：v1.1.4。采用可拖动、可缩放的 Windows 自定义窗口框架，左侧浅色导航和卡片式工作区。已有 MyRDP.exe 启动器会在启动时拉取最新主面板源码，无需重建 EXE。

## 使用
1. 从 [Releases](https://github.com/yeqiu233/myrdp/releases) 下载 MyRDP-x.y.z.exe，双击运行。
2. 首次启动将 EXE 内嵌的面板源码初始化到 %LocalAppData%\MyRDP。
3. 启动时尝试从 GitHub main 获取新版源码；离线时继续运行本地缓存。
4. 需要管理员权限时，面板自身显示 UAC 提示。启动器本身不需要管理员权限。
5. 普通功能更新只更新仓库根目录 RDP-Panel.ps1、版本号和 CHANGELOG.md，无需重新构建 EXE。

启动器验证 GitHub Contents API 返回的文件长度、Git blob SHA-1、UTF-8 BOM、版本号和 PowerShell 语法。校验通过才替换源码，旧版保留为 RDP-Panel.ps1.previous。日志：%LocalAppData%\MyRDP\launcher.log。网络或更新失败不会阻止离线启动。

Git blob 哈希不是发布者数字签名；EXE 当前未签名，请仅从本仓库 Releases 下载。后续建议添加 Authenticode 签名。

## 开发规则
- 每次功能更新只增加补丁版本：1.1.3 → 1.1.4 → 1.1.5。
- 普通面板改动不重建 EXE。只有 Launcher/ 启动器本身或构建配置改变才需重建。
- Launcher 工作流仅在 Launcher/、内置脚本或 workflow 变更时自动构建，也可手动运行。
- 面板仍需 Windows PowerShell 5.1、WPF 和 .NET Framework 4.8。启动器不做常驻后台服务，不开启网络监听。
