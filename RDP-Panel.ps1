# MyRDP
$script:AppVersion = '1.1.6'
$ErrorActionPreference = 'Stop'
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process "$PSHOME\powershell.exe" -Verb RunAs -WindowStyle Hidden -ArgumentList ('-NoProfile -STA -ExecutionPolicy Bypass -File "' + $PSCommandPath + '"')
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
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Title="MyRDP" Width="1100" Height="740" MinWidth="760" MinHeight="490" WindowStartupLocation="CenterScreen" WindowStyle="SingleBorderWindow" ResizeMode="CanResize" Background="#F5F6F8" FontFamily="Segoe UI, Microsoft YaHei UI" FontSize="13" Foreground="#253041" UseLayoutRounding="True" SnapsToDevicePixels="True" ShowInTaskbar="True">
<Window.Resources>
<Style TargetType="TextBlock"><Setter Property="TextWrapping" Value="Wrap"/></Style>
<Style x:Key="Heading" TargetType="TextBlock"><Setter Property="FontSize" Value="16"/><Setter Property="FontWeight" Value="SemiBold"/><Setter Property="Margin" Value="0,0,0,10"/></Style>
<Style x:Key="Hint" TargetType="TextBlock"><Setter Property="Foreground" Value="#667386"/><Setter Property="FontSize" Value="12"/><Setter Property="Margin" Value="0,3,0,0"/></Style>
<Style x:Key="Card" TargetType="Border"><Setter Property="Background" Value="White"/><Setter Property="BorderBrush" Value="#E3E7ED"/><Setter Property="BorderThickness" Value="1"/><Setter Property="CornerRadius" Value="9"/><Setter Property="Padding" Value="17,15"/><Setter Property="Margin" Value="0,0,0,12"/></Style>
<Style TargetType="Button"><Setter Property="Background" Value="#FFFFFF"/><Setter Property="Foreground" Value="#26364B"/><Setter Property="BorderBrush" Value="#D4DAE3"/><Setter Property="BorderThickness" Value="1"/><Setter Property="Padding" Value="13,7"/><Setter Property="MinHeight" Value="33"/><Setter Property="Margin" Value="0,0,8,6"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button"><Border x:Name="Surface" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" Padding="{TemplateBinding Padding}" CornerRadius="6"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center" RecognizesAccessKey="True"/></Border><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Surface" Property="Opacity" Value=".83"/></Trigger><Trigger Property="IsPressed" Value="True"><Setter TargetName="Surface" Property="Opacity" Value=".65"/></Trigger><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Surface" Property="BorderBrush" Value="#60A5FA"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="Surface" Property="Opacity" Value=".43"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style x:Key="Primary" TargetType="Button" BasedOn="{StaticResource {x:Type Button}}"><Setter Property="Background" Value="#1766D8"/><Setter Property="Foreground" Value="White"/><Setter Property="BorderBrush" Value="#1766D8"/></Style>
<Style TargetType="ComboBox"><Setter Property="MinHeight" Value="32"/><Setter Property="Padding" Value="7,4"/><Setter Property="VerticalContentAlignment" Value="Center"/></Style>
<Style TargetType="TextBox"><Setter Property="MinHeight" Value="32"/><Setter Property="Padding" Value="8,5"/><Setter Property="Background" Value="#FAFBFC"/><Setter Property="BorderBrush" Value="#D4DAE3"/></Style>
<Style x:Key="Report" TargetType="TextBox" BasedOn="{StaticResource {x:Type TextBox}}"><Setter Property="IsReadOnly" Value="True"/><Setter Property="TextWrapping" Value="Wrap"/><Setter Property="VerticalScrollBarVisibility" Value="Auto"/><Setter Property="HorizontalScrollBarVisibility" Value="Disabled"/><Setter Property="FontFamily" Value="Consolas, Microsoft YaHei UI"/><Setter Property="FontSize" Value="12"/><Setter Property="Padding" Value="12"/></Style>
<Style TargetType="TabItem"><Setter Property="Foreground" Value="#536174"/><Setter Property="Background" Value="Transparent"/><Setter Property="Padding" Value="12,10"/><Setter Property="Margin" Value="0,0,0,4"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TabItem"><Border x:Name="Nav" Background="{TemplateBinding Background}" CornerRadius="6" Padding="{TemplateBinding Padding}"><ContentPresenter ContentSource="Header" HorizontalAlignment="Left" VerticalAlignment="Center"/></Border><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Nav" Property="Background" Value="#E9EDF3"/></Trigger><Trigger Property="IsSelected" Value="True"><Setter TargetName="Nav" Property="Background" Value="#E3EEFC"/><Setter Property="Foreground" Value="#155DC0"/><Setter Property="FontWeight" Value="SemiBold"/></Trigger><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Nav" Property="Background" Value="#DCE9FA"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
<Style TargetType="TabControl"><Setter Property="TabStripPlacement" Value="Left"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TabControl"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="183"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Background="#F0F2F5" BorderBrush="#DFE4EA" BorderThickness="0,0,1,0" Padding="12,18,12,12"><DockPanel><StackPanel DockPanel.Dock="Top" Orientation="Horizontal" Margin="5,0,0,23"><Border Width="32" Height="32" CornerRadius="8" Background="#1766D8"><TextBlock Text="&#xE7F4;" FontFamily="Segoe MDL2 Assets" Foreground="White" FontSize="18" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Text="MyRDP" FontSize="19" FontWeight="SemiBold" VerticalAlignment="Center" Margin="9,0,0,0"/></StackPanel><StackPanel DockPanel.Dock="Bottom" Margin="8,12,0,0"><TextBlock Text="v1.1.6" Foreground="#64748B" FontSize="11"/></StackPanel><TabPanel IsItemsHost="True" KeyboardNavigation.TabIndex="1" VerticalAlignment="Top"/></DockPanel></Border><ContentPresenter Grid.Column="1" x:Name="PART_SelectedContentHost" ContentSource="SelectedContent"/></Grid></ControlTemplate></Setter.Value></Setter></Style>
</Window.Resources>
<Grid><Grid.RowDefinitions><RowDefinition Height="*"/><RowDefinition Height="30"/></Grid.RowDefinitions><TabControl x:Name="MainTabs" Grid.Row="0">
<TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE80F;" Width="28" VerticalAlignment="Center"/><TextBlock Text="总览" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10"><UniformGrid Columns="3" Margin="0,0,0,12"><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="远程桌面"/><TextBlock x:Name="OverviewRdpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="TCP 监听"/><TextBlock x:Name="OverviewTcpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="UDP 绑定"/><TextBlock x:Name="OverviewUdpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border></UniformGrid><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="当前配置"/><TextBox x:Name="OverviewSummary" Style="{StaticResource Report}" Height="260"/><WrapPanel Margin="0,12,0,0"><Button x:Name="OverviewRefresh" Content="刷新状态" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="快速入口"/><WrapPanel Margin="0,12,0,0"><Button x:Name="OverviewHost" Content="被控端"/><Button x:Name="OverviewClient" Content="控制端"/><Button x:Name="OverviewNetwork" Content="网络诊断"/><Button x:Name="OverviewSession" Content="会话诊断"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE7F4;" Width="28" VerticalAlignment="Center"/><TextBlock Text="被控端设置" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="优化方案"/><TextBlock Style="{StaticResource Hint}" Text="选择方案后检查参数，再应用到本机被控端。"/><WrapPanel Margin="0,12,0,0"><Button x:Name="Preset60" Content="局域网高性能 · 60 FPS"/><Button x:Name="Preset120" Content="高帧率 · 实验"/><Button x:Name="PresetQuality" Content="高画质"/><Button x:Name="PresetLow" Content="低带宽"/><Button x:Name="PresetTail" Content="远程办公"/><Button x:Name="Defaults" Content="系统默认"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="图形与编码"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="GPU 硬件渲染" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Gpu"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="H.264 硬件编码" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Encode"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="AVC444 优先" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Chroma"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="WDDM 图形驱动" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Wddm"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="帧率参数" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="120 / 144 FPS 为实验值"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Frame"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="ApplyHost" Content="应用被控端设置" Style="{StaticResource Primary}"/><Button x:Name="ReloadHost" Content="重新读取"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接与系统"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="传输协议" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Transport"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="EnableRules" Content="启用 RDP 防火墙规则"/><Button x:Name="Settings" Content="Windows 远程桌面设置"/><Button x:Name="Restart" Content="重启电脑…"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="本机检查"/><UniformGrid Columns="3" Margin="0,0,0,12"><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="TCP 监听"/><TextBlock x:Name="TcpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="UDP 绑定"/><TextBlock x:Name="UdpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="已建立 TCP"/><TextBlock x:Name="ConnMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border></UniformGrid><TextBox x:Name="HostReport" Style="{StaticResource Report}" Height="210"/><WrapPanel Margin="0,12,0,0"><Button x:Name="RefreshHost" Content="检查本机"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE770;" Width="28" VerticalAlignment="Center"/><TextBlock Text="控制端设置" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="本机客户端策略"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="UDP 传输" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ClientUdp"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="ApplyClient" Content="应用策略" Style="{StaticResource Primary}"/><Button x:Name="ReloadClient" Content="重新读取"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接文件 · 显示"/><TextBlock Style="{StaticResource Hint}" Text="以下设置仅写入导出的 .rdp 文件，不修改全局显示配置。"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="目标地址" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="ProfileAddress" Text=""/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="显示模式" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="DisplayMode"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="分辨率" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Resolution"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自定义宽度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="CustomWidth" Text="2560"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自定义高度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="CustomHeight" Text="1440"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="颜色深度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ColorDepth"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="缩放方式" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ScaleMode"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="使用全部显示器" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="MultiMonitor" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接文件 · 性能"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="网络自动检测" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="NetworkAuto" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="带宽自动检测" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="BandwidthAuto" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="持久位图缓存" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="BitmapCache" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="桌面背景" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="Wallpaper" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="字体平滑" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="FontSmooth" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="菜单动画" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="MenuAnim" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="ExportRdp" Content="保存 .rdp 文件" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE968;" Width="28" VerticalAlignment="Center"/><TextBlock Text="网络诊断" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="目标主机"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="IP / 主机名" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="Target" Text=""/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="RDP 端口" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="TargetPort" Text="3389"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="TestTcp" Content="测试 TCP" Style="{StaticResource Primary}"/><Button x:Name="PingHost" Content="Ping 延迟"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="Tailscale"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="子网路由器 IP / 名称" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="Peer" Text=""/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="TsPing" Content="直连 / 中继"/><Button x:Name="TsStatus" Content="节点状态"/><Button x:Name="TsNetcheck" Content="网络环境"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="检测结果"/><TextBox x:Name="ClientReport" Style="{StaticResource Report}" Height="245"/><WrapPanel Margin="0,12,0,0"><Button x:Name="ClientEvents" Content="客户端连接日志"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE9D9;" Width="28" VerticalAlignment="Center"/><TextBlock Text="会话诊断" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="会话检测"/><WrapPanel Margin="0,12,0,0"><Button x:Name="SessionEvents" Content="UDP / 编码事件" Style="{StaticResource Primary}"/><Button x:Name="Perf" Content="帧率采样"/><Button x:Name="Nvidia" Content="NVIDIA 状态"/><Button x:Name="Perfmon" Content="性能监视器"/></WrapPanel><TextBlock Style="{StaticResource Hint}" Text="历史日志并非当前会话；帧率取决于可用计数器。"/></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="检测结果"/><TextBox x:Name="SessionReport" Style="{StaticResource Report}" Height="360"/><WrapPanel Margin="0,12,0,0"><Button x:Name="SaveReport" Content="导出诊断报告"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE895;" Width="28" VerticalAlignment="Center"/><TextBlock Text="版本更新" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10"><Border Style="{StaticResource Card}"><StackPanel><TextBlock x:Name="VersionInfo" FontSize="21" FontWeight="SemiBold" Margin="0,0,0,8"/><TextBlock Style="{StaticResource Hint}" Text="GitHub · 源码更新"/><WrapPanel Margin="0,12,0,0"><Button x:Name="CheckUpdate" Content="检查更新" Style="{StaticResource Primary}"/><Button x:Name="InstallUpdate" Content="安装更新" IsEnabled="False"/><Button x:Name="Rollback" Content="回退上一版…"/><Button x:Name="OpenRepo" Content="GitHub"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="更新状态"/><TextBox x:Name="UpdateReport" Style="{StaticResource Report}" Height="250"/></StackPanel></Border></StackPanel></ScrollViewer></TabItem>
</TabControl><Border Grid.Row="1" Background="#FFFFFF" BorderBrush="#DFE4EA" BorderThickness="0,1,0,0" Padding="12,0"><DockPanel VerticalAlignment="Center"><TextBlock x:Name="Machine" DockPanel.Dock="Right" FontSize="11" Foreground="#667386" Margin="12,0,0,0"/><TextBlock x:Name="Status" Text="就绪" FontSize="11" Foreground="#536174"/></DockPanel></Border></Grid>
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
    $ui.TcpMetric.Text = [string]$tcp.Count
    $ui.UdpMetric.Text = [string]$udp.Count
    $ui.ConnMetric.Text = [string]$est.Count
    $ui.HostReport.Text = $rows -join $nl
}
function Update-Overview {
    $port = Get-RdpPort
    $deny = Get-RegValue $ts 'fDenyTSConnections'
    $svc = Get-Service TermService -ErrorAction SilentlyContinue
    $tcp = @(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue)
    $udp = @(Get-NetUDPEndpoint -LocalPort $port -ErrorAction SilentlyContinue)
    $clientValue = Get-RegValue $client 'fClientDisableUDP'
    $clientText = if ($null -eq $clientValue) { '系统默认 / 自动' } elseif ([int]$clientValue -eq 0) { '允许 UDP' } else { '禁用 UDP / 仅 TCP' }
    $rdpText = if ($deny -eq 0) { '已启用' } elseif ($deny -eq 1) { '已禁用' } else { '未确认' }
    $serviceText = if ($svc) { [string]$svc.Status } else { '未找到服务' }
    $ui.OverviewRdpMetric.Text = if ($deny -eq 0 -and $svc -and $svc.Status -eq 'Running') { '运行中' } else { $rdpText }
    $ui.OverviewTcpMetric.Text = [string]$tcp.Count
    $ui.OverviewUdpMetric.Text = [string]$udp.Count
    $rows = @(
        "检查时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')",
        "设备：$env:COMPUTERNAME",
        "RDP 服务开关：$rdpText",
        "TermService：$serviceText",
        "监听端口：$port",
        "TCP 监听端点：$($tcp.Count)",
        "UDP 绑定端点：$($udp.Count)",
        "客户端 UDP 策略：$clientText",
        '',
        '=== 被控端图形与传输参数 ==='
    )
    foreach ($key in $hostFields.Keys) {
        $path = if ($key -eq 'Frame') { $stations } else { $policy }
        $value = Get-RegValue $path $hostFields[$key]
        $label = switch ($key) {
            'Transport' { 'RDP 传输协议' }
            'Gpu' { 'GPU 硬件渲染' }
            'Encode' { 'H.264 硬件编码' }
            'Chroma' { 'AVC444 优先' }
            'Wddm' { 'WDDM 驱动' }
            'Frame' { 'DWM 帧间隔' }
        }
        $display = if ($null -eq $value) { '系统默认 / 未配置' } else { [string]$value }
        $rows += "${label}：$display"
    }
    $rows += ''
    $rows += '提示：监听端点数量不代表公网/局域网端到端可达；UDP 绑定也不代表当前 RDP 会话正在使用 UDP。'
    $ui.OverviewSummary.Text = $rows -join $nl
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
$ui.OverviewRefresh.Add_Click({ Invoke-Ui '刷新总览' { Read-HostSettings; Read-ClientSettings; Check-Host; Update-Overview } })
$ui.OverviewHost.Add_Click({ $ui.MainTabs.SelectedIndex = 1 })
$ui.OverviewClient.Add_Click({ $ui.MainTabs.SelectedIndex = 2 })
$ui.OverviewNetwork.Add_Click({ $ui.MainTabs.SelectedIndex = 3 })
$ui.OverviewSession.Add_Click({ $ui.MainTabs.SelectedIndex = 4 })
function Initialize-Profile {
    Add-Options $ui.DisplayMode @(, @('全屏',2); , @('窗口',1))
    Add-Options $ui.Resolution @(, @('客户端默认',$null); , @('1920 × 1080','1920x1080'); , @('2560 × 1440','2560x1440'); , @('3840 × 2160','3840x2160'); , @('3440 × 1440','3440x1440'); , @('自定义','custom'))
    Add-Options $ui.ColorDepth @(, @('32 位',32); , @('24 位',24); , @('16 位',16))
    Add-Options $ui.ScaleMode @(, @('固定分辨率','fixed'); , @('智能缩放','smart'); , @('动态分辨率（客户端支持时）','dynamic'))
    $ui.Resolution.Add_SelectionChanged({ $custom = $ui.Resolution.SelectedItem.Tag -eq 'custom'; $ui.CustomWidth.IsEnabled = $custom; $ui.CustomHeight.IsEnabled = $custom })
    $ui.CustomWidth.IsEnabled = $false; $ui.CustomHeight.IsEnabled = $false
    $ui.MultiMonitor.Add_Checked({ $ui.DisplayMode.SelectedIndex = 0; $ui.DisplayMode.IsEnabled = $false; $ui.Resolution.SelectedIndex = 0; $ui.Resolution.IsEnabled = $false })
    $ui.MultiMonitor.Add_Unchecked({ $ui.DisplayMode.IsEnabled = $true; $ui.Resolution.IsEnabled = $true })
}
function Export-ConnectionProfile {
    $address = $ui.ProfileAddress.Text.Trim()
    if ($address -notmatch '^[a-zA-Z0-9_.:\-\[\]]+({ Set-Preset 15 })
$ui.Preset120.Add_Click({ Set-Preset 8 })
$ui.Defaults.Add_Click({ foreach ($key in $hostFields.Keys) { Select-Value $ui[$key] $null }; $ui.Status.Text = '已选中系统默认，尚未写入。' })
$ui.ReloadHost.Add_Click({ Invoke-Ui '读取被控端设置' { Read-HostSettings; Check-Host } })
$ui.RefreshHost.Add_Click({ Invoke-Ui '本机检测' { Check-Host } })
$ui.ApplyHost.Add_Click({
    $summary = @($hostFields.Keys | ForEach-Object { "$($hostFields[$_]) = $($ui[$_].SelectedItem.Content)" }) -join $nl
    if (Confirm-Action ("直接写入注册表，不创建备份；系统默认将删除对应值。"+$nl+$summary+$nl+'应用后需要重连或重启。继续？')) {
        Invoke-Ui '应用被控端设置' { foreach ($key in $hostFields.Keys) { $path = if ($key -eq 'Frame') { $stations } else { $policy }; if ((Get-RegValue $path $hostFields[$key]) -ne $ui[$key].SelectedItem.Tag) { Set-RegValue $path $hostFields[$key] $ui[$key].SelectedItem.Tag } }; Read-HostSettings; Check-Host; Update-Overview }
    }
})
$ui.EnableRules.Add_Click({ if (Confirm-Action '启用本机现有 RDP TCP/UDP 入站规则（保留原范围）？') { Invoke-Ui '启用防火墙规则' { if ((Get-RdpPort) -ne 3389) { throw '当前使用自定义端口，请手动核对防火墙。' }; Enable-NetFirewallRule -Name 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP'; Check-Host } } })
$ui.Settings.Add_Click({ Start-Process 'ms-settings:remotedesktop' })
$ui.Restart.Add_Click({ if (Confirm-Action '保存所有工作后再继续。现在重启本机？远程会话将断开。') { Invoke-Ui '重启' { Restart-Computer } } })
$ui.ReloadClient.Add_Click({ Invoke-Ui '读取客户端设置' { Read-ClientSettings } })
$ui.ApplyClient.Add_Click({ if (Confirm-Action '写入本机客户端 UDP 策略，不备份。请关闭 mstsc 后重连。继续？') { Invoke-Ui '应用客户端设置' { Set-RegValue $client 'fClientDisableUDP' $ui.ClientUdp.SelectedItem.Tag; Read-ClientSettings; Update-Overview } } })
$ui.TestTcp.Add_Click({ Invoke-Ui 'TCP 检测' {
    $targetInfo = Get-Target; $tcpClient = New-Object Net.Sockets.TcpClient; $sw = [Diagnostics.Stopwatch]::StartNew(); $outcome = ''
    try { $pending = $tcpClient.BeginConnect($targetInfo.Address,$targetInfo.Port,$null,$null); if ($pending.AsyncWaitHandle.WaitOne(3500)) { $tcpClient.EndConnect($pending); $outcome = '成功' } else { $outcome = '超时' } }
    catch { $outcome = '失败：' + $_.Exception.Message } finally { $tcpClient.Close(); $sw.Stop() }
    $ui.ClientReport.Text = @("目标：$($targetInfo.Address):$($targetInfo.Port)","TCP：$outcome","耗时：$($sw.ElapsedMilliseconds) ms（连接耗时，不是 RTT）",'此测试不验证 UDP 或 RDP 登录。') -join $nl
} })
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
$ui.Machine.Text = "$env:COMPUTERNAME · $($os.Caption) · 管理员"
$ui.VersionInfo.Text = "当前版本 v$script:AppVersion | $repo"
$ui.OverviewSummary.Text = '正在读取本机 RDP 配置…'
$ui.UpdateReport.Text = '点击检查更新，直接读取 GitHub main 分支。无需等待打包；不会自动安装。'
Read-HostSettings; Read-ClientSettings; Initialize-Profile
try { Check-Host; Update-Overview } catch { $ui.OverviewSummary.Text = '首次读取本机状态失败：' + $_.Exception.Message }
if (-not $ui.HostReport.Text) { $ui.HostReport.Text = '点击检查本机。' }
$ui.ClientReport.Text = '请选择测试 TCP、Tailscale 或读取客户端日志。请输入实际目标地址。'
$ui.SessionReport.Text = '请选择会话检测项目；导出会保存当前三个页面的诊断结果。'
[void]$window.ShowDialog()
 -or $address.StartsWith('-')) { throw '请输入目标主机名或 IP，可附带端口。' }
    $multi = [int][bool]$ui.MultiMonitor.IsChecked
    $mode = [int]$ui.DisplayMode.SelectedItem.Tag
    $res = $ui.Resolution.SelectedItem.Tag
    $scale = $ui.ScaleMode.SelectedItem.Tag
    $lines = @("full address:s:$address","screen mode id:i:$mode","use multimon:i:$multi","session bpp:i:$($ui.ColorDepth.SelectedItem.Tag)","smart sizing:i:$([int]($scale -eq 'smart'))","dynamic resolution:i:$([int]($scale -eq 'dynamic'))","networkautodetect:i:$([int][bool]$ui.NetworkAuto.IsChecked)","bandwidthautodetect:i:$([int][bool]$ui.BandwidthAuto.IsChecked)","bitmapcachepersistenable:i:$([int][bool]$ui.BitmapCache.IsChecked)","disable wallpaper:i:$([int](-not $ui.Wallpaper.IsChecked))","allow font smoothing:i:$([int][bool]$ui.FontSmooth.IsChecked)","disable menu anims:i:$([int](-not $ui.MenuAnim.IsChecked))")
    if ($multi -eq 0 -and $res) {
        $w = 0; $h = 0
        if ($res -eq 'custom') {
            if (-not [int]::TryParse($ui.CustomWidth.Text,[ref]$w) -or -not [int]::TryParse($ui.CustomHeight.Text,[ref]$h)) { throw '分辨率必须为整数。' }
        } else { $parts = $res.Split('x'); $w = [int]$parts[0]; $h = [int]$parts[1] }
        if ($w -lt 200 -or $w -gt 8192 -or $h -lt 200 -or $h -gt 8192) { throw '宽高须在 200–8192 像素之间。' }
        $lines += "desktopwidth:i:$w","desktopheight:i:$h"
    }
    $dialog = New-Object Microsoft.Win32.SaveFileDialog
    $dialog.Filter = '远程桌面配置 (*.rdp)|*.rdp'; $dialog.DefaultExt = '.rdp'; $dialog.FileName = 'MyRDP.rdp'; $dialog.OverwritePrompt = $true
    if ($dialog.ShowDialog($window)) { [IO.File]::WriteAllText($dialog.FileName,($lines -join $nl)+$nl,[Text.Encoding]::Unicode) }
}
$ui.ExportRdp.Add_Click({ Invoke-Ui '保存连接文件' { Export-ConnectionProfile } })
$ui.PingHost.Add_Click({ Invoke-Ui 'Ping 检测' {
    $t = Get-Target; $p = New-Object Net.NetworkInformation.Ping
    try { $reply = $p.Send($t.Address,2500); $ui.ClientReport.Text = @("目标：$($t.Address)","ICMP：$($reply.Status)","往返延迟：$(if ($reply.Status -eq 'Success') { [string]$reply.RoundtripTime + ' ms' } else { '不可用' })",'ICMP 不代表 RDP UDP 可达。') -join $nl } finally { $p.Dispose() }
} })
$ui.PresetQuality.Add_Click({ Set-Preset 15; Select-Value $ui.Chroma 1 })
$ui.PresetLow.Add_Click({ Set-Preset 33; Select-Value $ui.Chroma 0 })
$ui.PresetTail.Add_Click({ Set-Preset 15; Select-Value $ui.Chroma $null })
$ui.Preset60.Add_Click({ Set-Preset 15 })
$ui.Preset120.Add_Click({ Set-Preset 8 })
$ui.Defaults.Add_Click({ foreach ($key in $hostFields.Keys) { Select-Value $ui[$key] $null }; $ui.Status.Text = '已选中系统默认，尚未写入。' })
$ui.ReloadHost.Add_Click({ Invoke-Ui '读取被控端设置' { Read-HostSettings; Check-Host } })
$ui.RefreshHost.Add_Click({ Invoke-Ui '本机检测' { Check-Host } })
$ui.ApplyHost.Add_Click({
    $summary = @($hostFields.Keys | ForEach-Object { "$($hostFields[$_]) = $($ui[$_].SelectedItem.Content)" }) -join $nl
    if (Confirm-Action ("直接写入注册表，不创建备份；系统默认将删除对应值。"+$nl+$summary+$nl+'应用后需要重连或重启。继续？')) {
        Invoke-Ui '应用被控端设置' { foreach ($key in $hostFields.Keys) { $path = if ($key -eq 'Frame') { $stations } else { $policy }; if ((Get-RegValue $path $hostFields[$key]) -ne $ui[$key].SelectedItem.Tag) { Set-RegValue $path $hostFields[$key] $ui[$key].SelectedItem.Tag } }; Read-HostSettings; Check-Host; Update-Overview }
    }
})
$ui.EnableRules.Add_Click({ if (Confirm-Action '启用本机现有 RDP TCP/UDP 入站规则（保留原范围）？') { Invoke-Ui '启用防火墙规则' { if ((Get-RdpPort) -ne 3389) { throw '当前使用自定义端口，请手动核对防火墙。' }; Enable-NetFirewallRule -Name 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP'; Check-Host } } })
$ui.Settings.Add_Click({ Start-Process 'ms-settings:remotedesktop' })
$ui.Restart.Add_Click({ if (Confirm-Action '保存所有工作后再继续。现在重启本机？远程会话将断开。') { Invoke-Ui '重启' { Restart-Computer } } })
$ui.ReloadClient.Add_Click({ Invoke-Ui '读取客户端设置' { Read-ClientSettings } })
$ui.ApplyClient.Add_Click({ if (Confirm-Action '写入本机客户端 UDP 策略，不备份。请关闭 mstsc 后重连。继续？') { Invoke-Ui '应用客户端设置' { Set-RegValue $client 'fClientDisableUDP' $ui.ClientUdp.SelectedItem.Tag; Read-ClientSettings; Update-Overview } } })
$ui.TestTcp.Add_Click({ Invoke-Ui 'TCP 检测' {
    $targetInfo = Get-Target; $tcpClient = New-Object Net.Sockets.TcpClient; $sw = [Diagnostics.Stopwatch]::StartNew(); $outcome = ''
    try { $pending = $tcpClient.BeginConnect($targetInfo.Address,$targetInfo.Port,$null,$null); if ($pending.AsyncWaitHandle.WaitOne(3500)) { $tcpClient.EndConnect($pending); $outcome = '成功' } else { $outcome = '超时' } }
    catch { $outcome = '失败：' + $_.Exception.Message } finally { $tcpClient.Close(); $sw.Stop() }
    $ui.ClientReport.Text = @("目标：$($targetInfo.Address):$($targetInfo.Port)","TCP：$outcome","耗时：$($sw.ElapsedMilliseconds) ms（连接耗时，不是 RTT）",'此测试不验证 UDP 或 RDP 登录。') -join $nl
} })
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
$ui.Machine.Text = "$env:COMPUTERNAME · $($os.Caption) · 管理员"
$ui.VersionInfo.Text = "当前版本 v$script:AppVersion | $repo"
$ui.OverviewSummary.Text = '正在读取本机 RDP 配置…'
$ui.UpdateReport.Text = '点击检查更新，直接读取 GitHub main 分支。无需等待打包；不会自动安装。'
Read-HostSettings; Read-ClientSettings; Initialize-Profile
try { Check-Host; Update-Overview } catch { $ui.OverviewSummary.Text = '首次读取本机状态失败：' + $_.Exception.Message }
if (-not $ui.HostReport.Text) { $ui.HostReport.Text = '点击检查本机。' }
$ui.ClientReport.Text = '请选择测试 TCP、Tailscale 或读取客户端日志。请输入实际目标地址。'
$ui.SessionReport.Text = '请选择会话检测项目；导出会保存当前三个页面的诊断结果。'
[void]$window.ShowDialog()
