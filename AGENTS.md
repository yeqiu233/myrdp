# MyRDP 仓库维护规则

- 每次功能更新/修复只递增补丁版本号（如 1.1.5 → 1.1.6），不擅自改主/次版本。
- 根目录 RDP-Panel.ps1 是 UTF-8 BOM 的主面板源码；普通更新同步版本号与 CHANGELOG.md。
- MyRDP.exe 是 Launcher/ 下的 WinExe 启动器，内嵌初始面板源码，运行时缓存到 LocalAppData 并从 GitHub main 拉取经过 Git blob、长度、编码、版本和语法校验的源码。
- 普通面板源码更新不重建 EXE；只有 Launcher/ 或启动器工作流变化才需要重建。保持日常源码提交不触发打包。
- 启动器普通用户运行，WPF 面板按需 UAC 提权；缓存不得写入 Program Files 或 EXE 所在目录。
- 更新失败必须继续使用本地缓存；下载到临时文件、校验通过后替换，保留上一版本。
- 保持 Windows PowerShell 5.1、.NET Framework 4.8 兼容。不得将静态检查说成真实 Windows 运行测试。
- 启动不修改注册表；实际设置需用户确认，不备份注册表、不自动重启。

- 产品定位：Windows 原生 RDP 设置与诊断中心。只管理 Windows RDP 设置、网络/Tailscale 检查、会话性能诊断和更新；不开发视频串流、屏幕采集/编码传输、Moonlight/Sunshine/Parsec 替代功能。
- 不把本机端口监听、UDP 绑定、历史事件或 GPU 总体利用率表述为端到端 RDP 连接或当前会话的确定证据。
- 不自动开启公网访问或创建后台远控服务；修改系统配置前保留确认步骤。
