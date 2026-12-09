# MyRDP
$script:AppVersion = '1.1.1'
$ErrorActionPreference = 'Stop'
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process "$PSHOME\powershell.exe" -Verb RunAs -ArgumentList ('-NoProfile -STA -ExecutionPolicy Bypass -File "' + $PSCommandPath + '"')
    return
}
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
$script:AppPath = $PSCommandPath
$script:Release = $null
$repo = 'yeqiu233/myrdp'
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'
$client = "$policy\Client"
$stations = 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations'
$ts = 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server'
$nl = [Environment]::NewLine
[xml]$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Title="MyRDP 控制中心" Width="1080" Height="790" MinWidth="800" MinHeight="570" WindowStartupLocation="CenterScreen" Background="#F2F5F9" FontFamily="Microsoft YaHei UI" FontSize="13">
 <Window.Resources>
  <Style TargetType="Button"><Setter Property="Padding" Value="13,7"/><Setter Property="Margin" Value="0,0,8,8"/><Setter Property="Cursor" Value="Hand"/><Setter Property="MinHeight" Value="32"/></Style>
  <Style TargetType="ComboBox"><Setter Property="MinHeight" Value="32"/><Setter Property="Margin" Value="0,0,0,9"/></Style>
  <Style TargetType="TextBlock"><Setter Property="TextWrapping" Value="Wrap"/></Style>
  <Style x:Key="Heading" TargetType="TextBlock"><Setter Property="FontSize" Value="18"/><Setter Property="FontWeight" Value="SemiBold"/><Setter Property="Margin" Value="0,0,0,13"/></Style>
  <Style x:Key="Report" TargetType="TextBox"><Setter Property="IsReadOnly" Value="True"/><Setter Property="TextWrapping" Value="Wrap"/><Setter Property="VerticalScrollBarVisibility" Value="Auto"/><Setter Property="Background" Value="#F8FAFC"/><Setter Property="Padding" Value="12"/><Setter Property="FontFamily" Value="Consolas, Microsoft YaHei UI"/></Style>
 </Window.Resources>
 <DockPanel Margin="18">
  <Border DockPanel.Dock="Top" Background="#142B49" CornerRadius="9" Padding="18,15" Margin="0,0,0,13"><StackPanel><TextBlock x:Name="TitleText" Foreground="White" FontSize="25" FontWeight="SemiBold"/><TextBlock x:Name="Machine" Foreground="#D1E2F8" Margin="0,5,0,0"/></StackPanel></Border>
  <Border DockPanel.Dock="Bottom" Padding="8,7,8,0"><TextBlock x:Name="Status" Foreground="#42556E" Text="就绪 | 启动不修改配置"/></Border>
  <TabControl Background="White">
   <TabItem Header="  01  被控端设置  ">
    <Grid Margin="17"><Grid.ColumnDefinitions><ColumnDefinition Width="390"/><ColumnDefinition Width="15"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
     <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel Margin="0,0,8,0">
      <TextBlock Style="{StaticResource Heading}" Text="远程桌面 · 图形与传输"/>
      <TextBlock Text="RDP 传输协议"/><ComboBox x:Name="Transport"/>
      <TextBlock Text="GPU 硬件渲染"/><ComboBox x:Name="Gpu"/>
      <TextBlock Text="H.264 / AVC 硬件编码"/><ComboBox x:Name="Encode"/>
      <TextBlock Text="AVC444 图形模式优先"/><ComboBox x:Name="Chroma"/>
      <TextBlock Text="WDDM 图形显示驱动"/><ComboBox x:Name="Wddm"/>
      <TextBlock Text="帧间隔 / DWMFRAMEINTERVAL"/><ComboBox x:Name="Frame"/>
      <TextBlock Text="120/144 FPS 为实验值，不保证实际输出；H.265、AV1、HDR 不提供未确认开关。" Foreground="#687B92" Margin="0,0,0,12"/>
      <WrapPanel><Button x:Name="Preset60" Content="推荐 60 FPS"/><Button x:Name="Preset120" Content="实验 120 FPS"/><Button x:Name="Defaults" Content="选中系统默认"/></WrapPanel>
      <WrapPanel><Button x:Name="ApplyHost" Content="应用被控端设置" Background="#DCEBFF"/><Button x:Name="ReloadHost" Content="重新读取"/></WrapPanel>
      <WrapPanel><Button x:Name="EnableRules" Content="启用 RDP 防火墙规则"/><Button x:Name="Restart" Content="重启电脑…"/></WrapPanel>
      <TextBlock Text="不备份注册表、不自动重启、不修改 NLA 或加密。域策略可能覆盖配置。" Foreground="#687B92"/>
     </StackPanel></ScrollViewer>
     <DockPanel Grid.Column="2"><TextBlock DockPanel.Dock="Top" Style="{StaticResource Heading}" Text="本机状态与端口检查"/><WrapPanel DockPanel.Dock="Top"><Button x:Name="RefreshHost" Content="检查本机"/><Button x:Name="Settings" Content="系统远程桌面设置"/></WrapPanel><TextBox x:Name="HostReport" Style="{StaticResource Report}"/></DockPanel>
    </Grid>
   </TabItem>
   <TabItem Header="  02  控制端 / Tailscale  ">
    <Grid Margin="17"><Grid.ColumnDefinitions><ColumnDefinition Width="330"/><ColumnDefinition Width="15"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
     <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel Margin="0,0,8,0">
      <TextBlock Style="{StaticResource Heading}" Text="客户端 · 网络检测"/>
      <TextBlock Text="RDP 客户端 UDP 策略"/><ComboBox x:Name="ClientUdp"/>
      <WrapPanel><Button x:Name="ApplyClient" Content="应用客户端设置" Background="#DCEBFF"/><Button x:Name="ReloadClient" Content="读取"/></WrapPanel>
      <TextBlock Text="被控电脑 IP / 主机名" Margin="0,10,0,4"/><TextBox x:Name="Target" Text="192.168.9.15" Padding="7" Margin="0,0,0,9"/>
      <TextBlock Text="RDP 端口"/><TextBox x:Name="TargetPort" Text="3389" Padding="7" Margin="0,0,0,9"/>
      <WrapPanel><Button x:Name="TestTcp" Content="测试 TCP"/><Button x:Name="Connect" Content="启动 RDP"/></WrapPanel>
      <TextBlock Text="子网路由器 Tailscale IP / 名称" Margin="0,13,0,4"/><TextBox x:Name="Peer" Padding="7" Margin="0,0,0,9"/>
      <WrapPanel><Button x:Name="TsPing" Content="检测直连 / 中继"/><Button x:Name="TsStatus" Content="Tailscale 状态"/><Button x:Name="TsNetcheck" Content="网络环境"/></WrapPanel>
      <TextBlock Text="打洞检测对象是子网路由器，而非被控电脑 LAN IP。TCP 测试不能证明 UDP 已连通。" Foreground="#687B92"/>
     </StackPanel></ScrollViewer>
     <DockPanel Grid.Column="2"><TextBlock DockPanel.Dock="Top" Style="{StaticResource Heading}" Text="网络与客户端诊断"/><Button DockPanel.Dock="Top" x:Name="ClientEvents" Content="读取最近客户端连接日志" HorizontalAlignment="Left"/><TextBox x:Name="ClientReport" Style="{StaticResource Report}"/></DockPanel>
    </Grid>
   </TabItem>
   <TabItem Header="  03  实际会话检测  ">
    <DockPanel Margin="17">
     <TextBlock DockPanel.Dock="Top" Style="{StaticResource Heading}" Text="运行证据 · 编码、UDP、实际帧率"/>
     <TextBlock DockPanel.Dock="Top" Text="事件属于历史证据，可能来自其他会话。帧率采样时请持续滚动网页或播放视频。" Foreground="#687B92" Margin="0,0,0,12"/>
     <WrapPanel DockPanel.Dock="Top"><Button x:Name="SessionEvents" Content="检测 UDP / AVC444 / 硬件编码"/><Button x:Name="Perf" Content="采样实际帧率"/><Button x:Name="Nvidia" Content="NVIDIA 编码状态"/><Button x:Name="Perfmon" Content="打开性能监视器"/><Button x:Name="SaveReport" Content="导出诊断 TXT"/></WrapPanel>
     <TextBox x:Name="SessionReport" Style="{StaticResource Report}"/>
    </DockPanel>
   </TabItem>
   <TabItem Header="  04  版本与升级  ">
    <DockPanel Margin="17">
     <TextBlock DockPanel.Dock="Top" Style="{StaticResource Heading}" Text="GitHub main · 直接更新"/>
     <TextBlock DockPanel.Dock="Top" x:Name="VersionInfo" Margin="0,0,0,10"/>
     <TextBlock DockPanel.Dock="Top" Text="从 yeqiu233/myrdp 的 main 分支直接获取主程序，无需构建或 Release；校验 Git 文件哈希、版本与语法。确认后替换程序，保留上一版。不会改变注册表。" Foreground="#687B92" Margin="0,0,0,12"/>
     <WrapPanel DockPanel.Dock="Top"><Button x:Name="CheckUpdate" Content="检查更新" Background="#DCEBFF"/><Button x:Name="InstallUpdate" Content="下载升级" IsEnabled="False"/><Button x:Name="Rollback" Content="回退上一版程序…"/><Button x:Name="OpenRepo" Content="打开 GitHub 仓库"/></WrapPanel>
     <TextBox x:Name="UpdateReport" Style="{StaticResource Report}"/>
    </DockPanel>
   </TabItem>
  </TabControl>
 </DockPanel>
</Window>
'@
$reader = New-Object System.Xml.XmlNodeReader($xaml)
$window = [Windows.Markup.XamlReader]::Load($reader)
$ui = @{}
foreach ($node in $xaml.SelectNodes('//*[@*[local-name()="Name"]]')) {
    $name = $node.GetAttribute('Name','http://schemas.microsoft.com/winfx/2006/xaml')
    if ($name) { $ui[$name] = $window.FindName($name) }
}
function Get-RegValue($path,$name) {
    try { (Get-ItemProperty -LiteralPath $path -Name $name -ErrorAction Stop).$name } catch { $null }
}
function Set-RegValue($path,$name,$value) {
    if ($null -eq $value) {
        if ($null -ne (Get-RegValue $path $name)) { Remove-ItemProperty -LiteralPath $path -Name $name }
    } else {
        if (-not (Test-Path -LiteralPath $path)) { New-Item -Path $path -Force | Out-Null }
        New-ItemProperty -LiteralPath $path -Name $name -PropertyType DWord -Value ([int]$value) -Force | Out-Null
    }
}
function Get-RdpPort {
    $p = Get-RegValue "$stations\RDP-Tcp" 'PortNumber'
    if ($null -eq $p) { 3389 } else { [int]$p }
}
function Add-Options($control,$choices) {
    $control.Items.Clear()
    foreach ($choice in $choices) {
        $item = New-Object Windows.Controls.ComboBoxItem
        $item.Content = $choice[0]; $item.Tag = $choice[1]
        [void]$control.Items.Add($item)
    }
    $control.SelectedIndex = 0
}
function Select-Value($control,$value) {
    foreach ($item in $control.Items) {
        if (($null -eq $value -and $null -eq $item.Tag) -or ($null -ne $value -and $null -ne $item.Tag -and [string]$value -eq [string]$item.Tag)) { $control.SelectedItem = $item; return }
    }
    $item = New-Object Windows.Controls.ComboBoxItem
    $item.Content = "当前自定义值：$value"; $item.Tag = $value
    [void]$control.Items.Add($item); $control.SelectedItem = $item
}
$boolChoices = @(, @('系统默认 / 未配置',$null); , @('启用',1); , @('禁用',0))
$transportChoices = @(, @('系统默认 / 自动',$null); , @('允许 TCP + UDP',2); , @('仅 TCP',1))
$frameChoices = @(, @('系统默认 / 删除自定义参数',$null); , @('60 FPS（微软文档方案） | 15',15); , @('约 30 FPS | 33',33); , @('实验 120 FPS | 8',8); , @('实验 144 FPS | 7',7))
$clientChoices = @(, @('系统默认 / 自动',$null); , @('允许 UDP',0); , @('禁用 UDP / 仅 TCP',1))
$hostFields = [ordered]@{ Transport='SelectTransport'; Gpu='bEnumerateHWBeforeSW'; Encode='AVCHardwareEncodePreferred'; Chroma='AVC444ModePreferred'; Wddm='fEnableWddmDriver'; Frame='DWMFRAMEINTERVAL' }
function Read-HostSettings {
    foreach ($key in $hostFields.Keys) {
        $choices = $boolChoices
        if ($key -eq 'Transport') { $choices = $transportChoices }
        if ($key -eq 'Frame') { $choices = $frameChoices }
        Add-Options $ui[$key] $choices
        $path = if ($key -eq 'Frame') { $stations } else { $policy }
        Select-Value $ui[$key] (Get-RegValue $path $hostFields[$key])
    }
}
function Read-ClientSettings { Add-Options $ui.ClientUdp $clientChoices; Select-Value $ui.ClientUdp (Get-RegValue $client 'fClientDisableUDP') }
function Set-Preset($value) {
    Select-Value $ui.Transport 2
    foreach ($key in @('Gpu','Encode','Chroma','Wddm')) { Select-Value $ui[$key] 1 }
    Select-Value $ui.Frame $value
    $ui.Status.Text = '预设已选中，尚未写入注册表。点击应用生效。'
}
function Confirm-Action($msg) { ([Windows.MessageBox]::Show($window,$msg,'MyRDP',[Windows.MessageBoxButton]::YesNo,[Windows.MessageBoxImage]::Warning) -eq [Windows.MessageBoxResult]::Yes) }
function Invoke-Ui($label,[scriptblock]$work) {
    $ui.Status.Text = "$label …"; $window.Cursor = [Windows.Input.Cursors]::Wait
    try { & $work; $ui.Status.Text = "$label 完成 | $(Get-Date -Format 'HH:mm:ss')" }
    catch { $ui.Status.Text = "$label 失败"; [void][Windows.MessageBox]::Show($window,$_.Exception.Message,'操作失败') }
    finally { $window.Cursor = [Windows.Input.Cursors]::Arrow }
}
function To-Report($value) { ($value | Out-String -Width 125).Trim() }
function Check-Host {
    $port = Get-RdpPort
    $deny = Get-RegValue $ts 'fDenyTSConnections'
    $svc = Get-Service TermService -ErrorAction SilentlyContinue
    $tcp = @(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue)
    $udp = @(Get-NetUDPEndpoint -LocalPort $port -ErrorAction SilentlyContinue)
    $est = @(Get-NetTCPConnection -LocalPort $port -State Established -ErrorAction SilentlyContinue)
    $fw = @(Get-NetFirewallRule -PolicyStore ActiveStore -Name 'RemoteDesktop-UserMode-In-*' -ErrorAction SilentlyContinue)
    $rows = @("时间：$(Get-Date)","RDP 端口：$port","远程桌面开关：$(if ($deny -eq 0) {'开启'} elseif ($deny -eq 1) {'关闭'} else {'未知'})","TermService：$($svc.Status)","TCP 监听：$($tcp.Count) 个","UDP 绑定：$($udp.Count) 个","TCP 已建立连接：$($est.Count) 个",'=== TCP / UDP 监听 ===')
    $rows += To-Report ($tcp | Select-Object LocalAddress,LocalPort,OwningProcess | Format-Table -AutoSize)
    $rows += To-Report ($udp | Select-Object LocalAddress,LocalPort,OwningProcess | Format-Table -AutoSize)
    $rows += '=== TCP 对端（可能为子网路由 SNAT 地址） ==='
    $rows += To-Report ($est | Select-Object RemoteAddress,RemotePort,State | Format-Table -AutoSize)
    $rows += '=== 内置防火墙规则（有效策略） ==='
    foreach ($r in $fw) {
        $pf = Get-NetFirewallPortFilter -AssociatedNetFirewallRule $r
        $af = Get-NetFirewallAddressFilter -AssociatedNetFirewallRule $r
        $rows += "$($r.Name) | $($r.Enabled) | $($r.Direction) | $($r.Action) | $($r.Profile) | $($pf.Protocol) $($pf.LocalPort) | 对端：$($af.RemoteAddress -join ',')"
    }
    if (-not $fw.Count) { $rows += '未找到内置规则；检查自定义规则或域策略。' }
    $rows += To-Report (Get-NetConnectionProfile -ErrorAction SilentlyContinue | Select-Object InterfaceAlias,NetworkCategory | Format-Table -AutoSize)
    $rows += To-Report (Get-NetFirewallProfile -PolicyStore ActiveStore -ErrorAction SilentlyContinue | Select-Object Name,Enabled,DefaultInboundAction,DefaultOutboundAction | Format-Table -AutoSize)
    $rows += '=== 显卡 ==='
    $rows += To-Report (Get-CimInstance Win32_VideoController | Select-Object Name,DriverVersion | Format-Table -AutoSize)
    $rows += '监听和 Allow 规则不等于端到端可达。'
    $ui.HostReport.Text = $rows -join $nl
}
function Read-Events($log,$ids) {
    try { @(Get-WinEvent -FilterHashtable @{LogName=$log; Id=$ids; StartTime=(Get-Date).AddHours(-24)} -MaxEvents 80) }
    catch { if ($_.FullyQualifiedErrorId -like 'NoMatchingEventsFound*') { @() } else { throw } }
}
function Event-Text($evt) { if ($null -eq $evt) { return '无匹配事件' }; "[$($evt.TimeCreated)] ID $($evt.Id)" + $nl + $evt.Message }
function Check-Session {
    $events = @(Read-Events 'Microsoft-Windows-RemoteDesktopServices-RdpCoreTS/Operational' @(131,132,162,170))
    $udpLast = $events | Where-Object { $_.Id -eq 131 -and ($_.ToXml() -match '(?i)>UDP<' -or $_.Message -match '(?i)\bUDP\b') } | Select-Object -First 1
    $avc = $events | Where-Object Id -eq 162 | Select-Object -First 1
    $enc = $events | Where-Object Id -eq 170 | Select-Object -First 1
    $r = @('最近 24 小时：历史记录，不代表当前会话。', ('UDP：' + $(if ($udpLast) {'发现 UDP 接入证据'} else {'未找到证据（不等于不通）'})), (Event-Text $udpLast), ('AVC444：' + $(if ($avc -and $avc.Message -match '(?i)AVC\s+Available\s*:\s*1' -and $avc.Message -match '(?i)Initial\s+Profile\s*:\s*2048') {'最近事件符合 AVC444 特征'} else {'未自动确认'})), (Event-Text $avc), ('硬件编码：' + $(if ($enc -and $enc.Message -match '(?i)AVC\s+hardware\s+encoder\s+enabled\s*:\s*1') {'最近事件报告启用'} else {'未自动确认'})), (Event-Text $enc),'=== 原始事件 ===')
    foreach ($e in ($events | Select-Object -First 30)) { $r += Event-Text $e; $r += '' }
    $ui.SessionReport.Text = $r -join $nl
}
function Check-Perf {
    $r = @('=== 实际帧率：连续 3 次采样 ===','RemoteFX Graphics 格式化计数器（若存在），各实例分别显示。')
    $classes = @(Get-CimClass -ClassName 'Win32_PerfFormattedData_*RemoteFX*' -ErrorAction SilentlyContinue | Where-Object { $_.CimClassName -match 'Graphics' })
    if (-not $classes.Count) { $ui.SessionReport.Text = ($r + '未找到对应计数器；请打开 perfmon 查找 RemoteFX Graphics，此处不能报告实际 FPS。') -join $nl; return }
    for ($i=1; $i -le 3; $i++) {
        $r += "--- 样本 $i / $(Get-Date -Format 'HH:mm:ss') ---"
        foreach ($cl in $classes) {
            $instances = @(Get-CimInstance -ClassName $cl.CimClassName -ErrorAction SilentlyContinue)
            $names = @($cl.CimClassProperties | Where-Object Name -match '^(Name|InputFrames|OutputFrames|AverageEncoding|FramesSkipped|FrameQuality)' | Select-Object -ExpandProperty Name)
            if (-not $instances.Count -or -not $names.Count) { $r += '无有效样本'; continue }
            foreach ($inst in $instances) { $r += To-Report ($inst | Select-Object -Property $names | Format-List) }
        }
        if ($i -lt 3) { Start-Sleep -Seconds 1 }
    }
    $ui.SessionReport.Text = $r -join $nl
}
function Run-Tailscale([string[]]$arguments) {
    $cmd = Get-Command tailscale.exe -ErrorAction SilentlyContinue
    $exe = if ($cmd) { $cmd.Source } else { Join-Path $env:ProgramFiles 'Tailscale\tailscale.exe' }
    if (-not (Test-Path -LiteralPath $exe)) { throw '本机未找到 Tailscale CLI。' }
    $old = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    try { $result = & $exe @arguments 2>&1; $code = $LASTEXITCODE } finally { $ErrorActionPreference = $old }
    $ui.ClientReport.Text = @("tailscale $($arguments -join ' ')","退出码：$code",(To-Report $result),'Direct = 直连；peer-relay = 对等中继；DERP/relay = 中继。netcheck UDP true 不代表 RDP UDP 已连接。') -join $nl
}
function Get-Target {
    $address = $ui.Target.Text.Trim(); $port = 0
    if ($address -notmatch '^[a-zA-Z0-9_.:\-]+$' -or $address.StartsWith('-')) { throw '请输入有效 IP 或主机名。IPv6 不带方括号。' }
    if (-not [int]::TryParse($ui.TargetPort.Text.Trim(),[ref]$port) -or $port -lt 1 -or $port -gt 65535) { throw '端口必须为 1–65535。' }
    @{ Address=$address; Port=$port }
}
function Get-PanelVersion($path) {
    $content = [IO.File]::ReadAllText($path)
    $m = [regex]::Match($content,'(?m)^\$script:AppVersion\s*=\s*''(\d+\.\d+\.\d+)''\s*$')
    if (-not $m.Success) { throw '无法确认程序版本号。' }
    $tokens = $null; $errors = $null
    [void][Management.Automation.Language.Parser]::ParseFile($path,[ref]$tokens,[ref]$errors)
    if ($errors.Count -gt 0) { throw "脚本语法校验失败：$($errors[0].Message)" }
    return [version]$m.Groups[1].Value
}
function Get-GitBlobSha([byte[]]$bytes) {
    [byte[]]$objectBytes = [Text.Encoding]::ASCII.GetBytes("blob $($bytes.Length)" + [char]0) + $bytes
    $hasher = [Security.Cryptography.SHA1]::Create()
    try { [BitConverter]::ToString($hasher.ComputeHash($objectBytes)).Replace('-','').ToLowerInvariant() }
    finally { $hasher.Dispose() }
}
function Find-Update {
    $script:Release = $null; $ui.InstallUpdate.IsEnabled = $false
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $snapshot = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/contents/RDP-Panel.ps1?ref=main" -Headers @{'User-Agent'='MyRDP';Accept='application/vnd.github+json';'Cache-Control'='no-cache'} -TimeoutSec 25
    if ($snapshot.type -ne 'file' -or $snapshot.path -cne 'RDP-Panel.ps1' -or $snapshot.encoding -ne 'base64' -or $snapshot.sha -notmatch '^[0-9a-fA-F]{40}$' -or $snapshot.size -lt 3 -or $snapshot.size -gt 900000) { throw '仓库文件元数据异常，拒绝升级。' }
    [byte[]]$bytes = [Convert]::FromBase64String($snapshot.content)
    if ($bytes.Length -ne $snapshot.size -or (Get-GitBlobSha $bytes) -ine $snapshot.sha) { throw 'Git 文件完整性校验失败。' }
    if ($bytes[0] -ne 239 -or $bytes[1] -ne 187 -or $bytes[2] -ne 191) { throw '缺少 UTF-8 BOM。' }
    $source = [Text.Encoding]::UTF8.GetString($bytes,3,$bytes.Length-3)
    $match = [regex]::Match($source,'(?m)^\$script:AppVersion\s*=\s*''(\d+\.\d+\.\d+)''\s*$')
    if (-not $match.Success) { throw '无法识别仓库版本号。' }
    $remote = [version]$match.Groups[1].Value
    $ui.UpdateReport.Text = @("当前版本：$script:AppVersion","仓库版本：$remote","更新渠道：$repo / main","Git blob：$($snapshot.sha)") -join $nl
    if ($remote -le [version]$script:AppVersion) { $ui.UpdateReport.AppendText($nl+'未发现更高版本。'); return }
    $tokens = $null; $errors = $null
    [void][Management.Automation.Language.Parser]::ParseInput($source,[ref]$tokens,[ref]$errors)
    if ($errors.Count -gt 0) { throw "仓库脚本语法校验失败：$($errors[0].Message)" }
    $script:Release = @{Version=$remote; Bytes=$bytes; BlobSha=$snapshot.sha; Size=$bytes.Length}
    $ui.InstallUpdate.IsEnabled = $true
    $ui.UpdateReport.AppendText($nl+'发现新版本。已获取并校验仓库文件快照，点击下载升级后才会替换本地程序。')
}
function Install-Update {
    if (-not $script:Release) { throw '请先检查更新。' }
    $pending = $script:Release
    if (-not (Confirm-Action "从 $repo 安装 v$($pending.Version)？程序以管理员权限运行，请确认信任该仓库 main 分支的代码。不会修改注册表。")) { return }
    if ((Get-Item -LiteralPath $script:AppPath).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw '不支持链接文件；请解压到本地独立目录。' }
    if ((Get-PanelVersion $script:AppPath) -ne [version]$script:AppVersion) { throw '磁盘版本已变化，请重新打开面板。' }
    $temp = Join-Path (Split-Path -Parent $script:AppPath) ('.myrdp-' + [guid]::NewGuid().ToString('N') + '.tmp')
    $previous = "$script:AppPath.previous"
    try {
        [IO.File]::WriteAllBytes($temp,[byte[]]$pending.Bytes)
        if ((Get-Item -LiteralPath $temp).Length -ne $pending.Size) { throw '文件长度不匹配。' }
        if ((Get-GitBlobSha ([IO.File]::ReadAllBytes($temp))) -ine $pending.BlobSha) { throw 'Git 文件完整性校验失败，未安装。' }
        if ((Get-PanelVersion $temp) -ne $pending.Version) { throw '版本校验失败，未安装。' }
        $bytes = [IO.File]::ReadAllBytes($temp)
        if ($bytes.Length -lt 3 -or $bytes[0] -ne 239 -or $bytes[1] -ne 187 -or $bytes[2] -ne 191) { throw '缺少 UTF-8 BOM，拒绝安装。' }
        [IO.File]::Replace($temp,$script:AppPath,$previous)
        [void][Windows.MessageBox]::Show($window,'升级成功，请重新打开面板。无需重启 Windows。','MyRDP')
        $window.Close()
    } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force -ErrorAction SilentlyContinue } }
}
function Restore-Previous {
    $previous = "$script:AppPath.previous"
    if (-not (Test-Path -LiteralPath $previous -PathType Leaf)) { throw '尚未保留上一版程序。' }
    $v = Get-PanelVersion $previous
    if (-not (Confirm-Action "回退程序至 $v？仅替换程序文件，不撤销 RDP 注册表配置。")) { return }
    $temp = Join-Path (Split-Path -Parent $script:AppPath) ('.myrdp-' + [guid]::NewGuid().ToString('N') + '.tmp')
    try {
        Copy-Item -LiteralPath $previous -Destination $temp
        [IO.File]::Replace($temp,$script:AppPath,$null)
        [void][Windows.MessageBox]::Show($window,'回退完成，请重新打开面板。','MyRDP')
        $window.Close()
    } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force -ErrorAction SilentlyContinue } }
}
$ui.Preset60.Add_Click({ Set-Preset 15 })
$ui.Preset120.Add_Click({ Set-Preset 8 })
$ui.Defaults.Add_Click({ foreach ($key in $hostFields.Keys) { Select-Value $ui[$key] $null }; $ui.Status.Text = '已选中系统默认，尚未写入。' })
$ui.ReloadHost.Add_Click({ Invoke-Ui '读取被控端设置' { Read-HostSettings; Check-Host } })
$ui.RefreshHost.Add_Click({ Invoke-Ui '本机检测' { Check-Host } })
$ui.ApplyHost.Add_Click({
    $summary = @($hostFields.Keys | ForEach-Object { "$($hostFields[$_]) = $($ui[$_].SelectedItem.Content)" }) -join $nl
    if (Confirm-Action ("直接写入注册表，不创建备份；系统默认将删除对应值。"+$nl+$summary+$nl+'应用后需要重连或重启。继续？')) {
        Invoke-Ui '应用被控端设置' { foreach ($key in $hostFields.Keys) { $path = if ($key -eq 'Frame') { $stations } else { $policy }; if ((Get-RegValue $path $hostFields[$key]) -ne $ui[$key].SelectedItem.Tag) { Set-RegValue $path $hostFields[$key] $ui[$key].SelectedItem.Tag } }; Read-HostSettings; Check-Host }
    }
})
$ui.EnableRules.Add_Click({ if (Confirm-Action '启用本机现有 RDP TCP/UDP 入站规则（保留原范围）？') { Invoke-Ui '启用防火墙规则' { if ((Get-RdpPort) -ne 3389) { throw '当前使用自定义端口，请手动核对防火墙。' }; Enable-NetFirewallRule -Name 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP'; Check-Host } } })
$ui.Settings.Add_Click({ Start-Process 'ms-settings:remotedesktop' })
$ui.Restart.Add_Click({ if (Confirm-Action '保存所有工作后再继续。现在重启本机？远程会话将断开。') { Invoke-Ui '重启' { Restart-Computer } } })
$ui.ReloadClient.Add_Click({ Invoke-Ui '读取客户端设置' { Read-ClientSettings } })
$ui.ApplyClient.Add_Click({ if (Confirm-Action '写入本机客户端 UDP 策略，不备份。请关闭 mstsc 后重连。继续？') { Invoke-Ui '应用客户端设置' { Set-RegValue $client 'fClientDisableUDP' $ui.ClientUdp.SelectedItem.Tag; Read-ClientSettings } } })
$ui.TestTcp.Add_Click({ Invoke-Ui 'TCP 检测' {
    $targetInfo = Get-Target; $tcpClient = New-Object Net.Sockets.TcpClient; $sw = [Diagnostics.Stopwatch]::StartNew(); $outcome = ''
    try { $pending = $tcpClient.BeginConnect($targetInfo.Address,$targetInfo.Port,$null,$null); if ($pending.AsyncWaitHandle.WaitOne(3500)) { $tcpClient.EndConnect($pending); $outcome = '成功' } else { $outcome = '超时' } }
    catch { $outcome = '失败：' + $_.Exception.Message } finally { $tcpClient.Close(); $sw.Stop() }
    $ui.ClientReport.Text = @("目标：$($targetInfo.Address):$($targetInfo.Port)","TCP：$outcome","耗时：$($sw.ElapsedMilliseconds) ms（连接耗时，不是 RTT）",'此测试不验证 UDP 或 RDP 登录。') -join $nl
} })
$ui.Connect.Add_Click({ Invoke-Ui '启动 RDP' { $t = Get-Target; $a = $t.Address; if ($a.Contains(':')) { $a = "[$a]" }; Start-Process mstsc.exe -ArgumentList ('/v:{0}:{1}' -f $a,$t.Port) } })
$ui.TsPing.Add_Click({ Invoke-Ui 'Tailscale 连接检测' { $peerName = $ui.Peer.Text.Trim(); if ($peerName -notmatch '^[a-zA-Z0-9_.:\-]+$' -or $peerName.StartsWith('-')) { throw '请输入子网路由器的 Tailscale IP 或名称。' }; Run-Tailscale @('ping','--c=3','--timeout=2s',$peerName) } })
$ui.TsStatus.Add_Click({ Invoke-Ui 'Tailscale 状态' { Run-Tailscale @('status') } })
$ui.TsNetcheck.Add_Click({ Invoke-Ui 'Tailscale 网络检测' { Run-Tailscale @('netcheck') } })
$ui.ClientEvents.Add_Click({ Invoke-Ui '客户端日志' {
    $events = @(Read-Events 'Microsoft-Windows-TerminalServices-RDPClient/Operational' @(1102,1103,1104))
    $rows = @('最近 24 小时客户端多传输日志；1102 为发起请求，不代表成功。请在 mstsc 连接栏核对当前 UDP。')
    foreach ($e in ($events | Select-Object -First 30)) { $rows += Event-Text $e; $rows += '' }; if (-not $events.Count) { $rows += '无匹配日志。' }; $ui.ClientReport.Text = $rows -join $nl
} })
$ui.SessionEvents.Add_Click({ Invoke-Ui '会话事件检测' { Check-Session } })
$ui.Perf.Add_Click({ Invoke-Ui '实际帧率采样' { Check-Perf } })
$ui.Nvidia.Add_Click({ Invoke-Ui 'NVIDIA 检测' {
    $cmd = Get-Command nvidia-smi.exe -ErrorAction SilentlyContinue
    $exe = if ($cmd) { $cmd.Source } else { Join-Path $env:ProgramFiles 'NVIDIA Corporation\NVSMI\nvidia-smi.exe' }
    if (-not (Test-Path -LiteralPath $exe)) { throw '未找到 nvidia-smi.exe。可在任务管理器查看 Video Encode。' }
    $result = & $exe '--query-gpu=name,driver_version,utilization.gpu,utilization.encoder,utilization.decoder' '--format=csv' 2>&1
    $ui.SessionReport.Text = @('NVIDIA GPU 瞬时利用率：',(To-Report $result),'编码利用率是全 GPU 的瞬时值，不是 RDP 专属。') -join $nl
} })
$ui.Perfmon.Add_Click({ Start-Process perfmon.exe })
$ui.SaveReport.Add_Click({ Invoke-Ui '导出诊断' {
    $dlg = New-Object Microsoft.Win32.SaveFileDialog; $dlg.Filter = '文本文件 (*.txt)|*.txt'; $dlg.FileName = 'RDP-Diagnostics-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.txt'
    if ($dlg.ShowDialog($window)) { @("MyRDP $script:AppVersion","Computer: $env:COMPUTERNAME",'=== HOST ===',$ui.HostReport.Text,'=== CLIENT ===',$ui.ClientReport.Text,'=== SESSION ===',$ui.SessionReport.Text) | Set-Content -LiteralPath $dlg.FileName -Encoding UTF8 }
} })
$ui.CheckUpdate.Add_Click({ Invoke-Ui '检查更新' { Find-Update } })
$ui.InstallUpdate.Add_Click({ Invoke-Ui '下载升级' { Install-Update } })
$ui.Rollback.Add_Click({ Invoke-Ui '回退程序' { Restore-Previous } })
$ui.OpenRepo.Add_Click({ Start-Process "https://github.com/$repo" })
$os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
$ui.TitleText.Text = "MyRDP 控制中心 | v$script:AppVersion"
$ui.Machine.Text = "$env:COMPUTERNAME | $($os.Caption) | Build $($os.BuildNumber) | 管理员模式"
$ui.VersionInfo.Text = "当前版本 v$script:AppVersion | $repo"
$ui.UpdateReport.Text = '点击检查更新，直接读取 GitHub main 分支。无需等待打包；不会自动安装。'
Read-HostSettings; Read-ClientSettings
$ui.HostReport.Text = '点击检查本机；修改下拉框不会自动保存。'
$ui.ClientReport.Text = '请选择测试 TCP、Tailscale 或读取客户端日志。被控 IP 为示例。'
$ui.SessionReport.Text = '请选择会话检测项目；导出会保存当前三个页面的诊断结果。'
[void]$window.ShowDialog()
