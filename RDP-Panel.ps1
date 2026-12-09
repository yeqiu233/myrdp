# MyRDP
$script:AppVersion = '1.1.10'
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
<Style TargetType="TabControl"><Setter Property="TabStripPlacement" Value="Left"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TabControl"><Grid><Grid.ColumnDefinitions><ColumnDefinition Width="183"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions><Border Background="#F0F2F5" BorderBrush="#DFE4EA" BorderThickness="0,0,1,0" Padding="12,18,12,12"><DockPanel><StackPanel DockPanel.Dock="Top" Orientation="Horizontal" Margin="5,0,0,23"><Border Width="32" Height="32" CornerRadius="8" Background="#1766D8"><TextBlock Text="&#xE7F4;" FontFamily="Segoe MDL2 Assets" Foreground="White" FontSize="18" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><TextBlock Text="MyRDP" FontSize="19" FontWeight="SemiBold" VerticalAlignment="Center" Margin="9,0,0,0"/></StackPanel><StackPanel DockPanel.Dock="Bottom" Margin="8,12,0,0"><TextBlock Text="v1.1.10" Foreground="#64748B" FontSize="11"/></StackPanel><TabPanel IsItemsHost="True" KeyboardNavigation.TabIndex="1" VerticalAlignment="Top"/></DockPanel></Border><ContentPresenter Grid.Column="1" x:Name="PART_SelectedContentHost" ContentSource="SelectedContent"/></Grid></ControlTemplate></Setter.Value></Setter></Style>
</Window.Resources>
<Grid><Grid.RowDefinitions><RowDefinition Height="*"/><RowDefinition Height="30"/></Grid.RowDefinitions><TabControl x:Name="MainTabs" Grid.Row="0">
<TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE80F;" Width="28" VerticalAlignment="Center"/><TextBlock Text="总览" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10" MaxWidth="1100"><UniformGrid Columns="3" Margin="0,0,0,12"><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="远程桌面"/><TextBlock x:Name="OverviewRdpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="TCP 监听"/><TextBlock x:Name="OverviewTcpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="UDP 绑定"/><TextBlock x:Name="OverviewUdpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border></UniformGrid><Border Style="{StaticResource Card}"><StackPanel><DockPanel LastChildFill="True" Margin="0,0,0,8"><WrapPanel DockPanel.Dock="Right" VerticalAlignment="Center"><Button x:Name="OverviewToggle" Content="查看原始报告"/><Button x:Name="OverviewExport" Content="导出报告"/><Button x:Name="OverviewRefresh" Content="刷新" Style="{StaticResource Primary}"/></WrapPanel><TextBlock Style="{StaticResource Heading}" Text="当前配置" VerticalAlignment="Center" Margin="0,0,10,0"/></DockPanel><StackPanel x:Name="OverviewDetails"><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="远程桌面开关" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvRdp" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="远程桌面服务" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvService" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="监听端口" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvPort" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="传输协议" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvTransport" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="GPU 硬件渲染" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvGpu" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="H.264 硬件编码" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvEncode" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="AVC444 优先" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvChroma" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="WDDM 图形驱动" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvWddm" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="帧率参数" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvFrame" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="控制端 UDP" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="OvClient" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><TextBlock x:Name="OverviewChecked" Foreground="#667386" FontSize="11" Margin="0,10,0,0"/></StackPanel><TextBox x:Name="OverviewSummary" Style="{StaticResource Report}" Height="290" Visibility="Collapsed"/></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="快速入口"/><WrapPanel Margin="0,12,0,0"><Button x:Name="OverviewHost" Content="被控端"/><Button x:Name="OverviewClient" Content="控制端"/><Button x:Name="OverviewNetwork" Content="网络诊断"/><Button x:Name="OverviewSession" Content="会话诊断"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE7F4;" Width="28" VerticalAlignment="Center"/><TextBlock Text="被控端设置" VerticalAlignment="Center"/></StackPanel></TabItem.Header><DockPanel Margin="22,19,22,10" MaxWidth="1100" LastChildFill="True"><Border DockPanel.Dock="Top" Background="#F5F6F8" Padding="0,0,0,3"><WrapPanel Margin="0,0,0,12"><Button x:Name="HostNavGraphics" Content="图形性能" Margin="0,0,6,6"/><Button x:Name="HostNavConnection" Content="连接网络" Margin="0,0,6,6"/><Button x:Name="HostNavSession" Content="会话管理" Margin="0,0,6,6"/><Button x:Name="HostNavResources" Content="资源重定向" Margin="0,0,6,6"/><Button x:Name="HostNavSecurity" Content="安全设置" Margin="0,0,6,6"/><Button x:Name="HostNavPower" Content="电源管理" Margin="0,0,6,6"/><Button x:Name="HostNavCheck" Content="本机检查" Margin="0,0,6,6"/></WrapPanel></Border><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel><StackPanel x:Name="HostSectionGraphics" Visibility="Visible"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="优化方案"/><TextBlock Style="{StaticResource Hint}" Text="选择方案后检查参数，再应用到本机被控端。"/><WrapPanel Margin="0,12,0,0"><Button x:Name="Preset60" Content="局域网高性能 · 60 FPS"/><Button x:Name="Preset120" Content="高帧率 · 实验"/><Button x:Name="PresetQuality" Content="高画质 · 30 FPS"/><Button x:Name="PresetLow" Content="低带宽 · 30 FPS"/><Button x:Name="PresetTail" Content="远程办公 · 60 FPS"/><Button x:Name="Defaults" Content="系统默认"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="图形与编码"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="GPU 硬件渲染" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Gpu"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="H.264 硬件编码" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Encode"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="AVC444 优先" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Chroma"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="WDDM 图形驱动" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Wddm"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="帧率参数" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="90 FPS 及以上为实验值"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Frame"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="基础设置"/><Grid Margin="0,15,0,8"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions><TextBlock Text="应用图形、帧率及传输协议；可能需要重连或重启" Style="{StaticResource Hint}" VerticalAlignment="Center" Margin="0,0,8,0"/><StackPanel Grid.Column="1" Orientation="Horizontal"><Button x:Name="ReloadHost" Content="重新读取" Margin="0,0,8,0"/><Button x:Name="ApplyHost" Content="应用基础设置" Style="{StaticResource Primary}" Margin="0"/></StackPanel></Grid></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="高级图形策略"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="数据压缩策略" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="部分图形数据仍可能压缩"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Compression"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自适应图形质量" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="RemoteFX 兼容策略，不保证 AVC444 生效"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ImageQuality"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="图形体验" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="传统 RemoteFX 策略"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="VisualExperience"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="最大色深" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="传统客户端策略，现代 RDP 可能忽略"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ColorLimit"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="最大显示器数量" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="MonitorLimit"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="最大显示分辨率" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="每台显示器的宽高限制"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ResolutionLimit"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultGraphics" Content="恢复未配置"/><Button x:Name="ReadGraphics" Content="重新读取"/><Button x:Name="ApplyGraphics" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionConnection" Visibility="Collapsed"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接与系统"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="传输协议" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Transport"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,6"><Button x:Name="ReadTransport" Content="重新读取"/><Button x:Name="ApplyTransport" Content="应用传输协议" Style="{StaticResource Primary}"/></WrapPanel><TextBlock Style="{StaticResource Heading}" Text="系统操作" Margin="0,3,0,4"/><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,5,12,5"><TextBlock Text="RDP 防火墙规则" FontWeight="Medium"/><TextBlock Text="启用 Windows 内置入站规则" Style="{StaticResource Hint}"/></StackPanel><Button Grid.Column="1" x:Name="EnableRules" Content="启用规则" Margin="0,5,0,5" VerticalAlignment="Center"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,5,12,5"><TextBlock Text="远程桌面" FontWeight="Medium"/><TextBlock Text="打开 Windows 系统设置" Style="{StaticResource Hint}"/></StackPanel><Button Grid.Column="1" x:Name="Settings" Content="打开设置" Margin="0,5,0,5" VerticalAlignment="Center"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="52"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,5,12,5"><TextBlock Text="重启系统" FontWeight="Medium"/><TextBlock Text="将断开当前远程会话" Style="{StaticResource Hint}"/></StackPanel><Button Grid.Column="1" x:Name="Restart" Content="重启电脑…" Margin="0,5,0,5" VerticalAlignment="Center"/></Grid><Border Height="1" Background="#EFF1F4"/></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接策略"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自动重连" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="AutoReconnect"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="连接保活" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="间隔单位：分钟"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="KeepAlive"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultConnection" Content="恢复未配置"/><Button x:Name="ReadConnection" Content="重新读取"/><Button x:Name="ApplyConnection" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="远程访问"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="远程桌面开关" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="仅在本地控制台修改"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="RemoteAccess"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="监听端口" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="修改前须确认新端口防火墙和路由"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="ListenPort" Text="3389"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="防火墙访问范围" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="专用规则范围；其他允许规则不受影响"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="FirewallScope" Text="LocalSubnet"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="ApplyRemoteAccess" Content="应用远程开关"/><Button x:Name="ApplyListenPort" Content="应用端口…"/><Button x:Name="ApplyFirewallScope" Content="设置入站范围…"/><Button x:Name="DisableFirewall" Content="禁用内置入站规则…"/></WrapPanel><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="远程桌面服务" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><Button x:Name="OpenServices" Content="打开服务管理"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionSession" Visibility="Collapsed"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="会话时限"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="空闲会话时限" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="IdleLimit"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="活动会话时限" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ActiveLimit"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="断开会话保留时间" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="超过时限可能注销并关闭程序"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="DisconnectedLimit"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="活动或空闲超时处理" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="EndOnLimit"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultSession" Content="恢复未配置"/><Button x:Name="ReadSession" Content="重新读取"/><Button x:Name="ApplySession" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="当前登录会话"/><TextBox x:Name="HostSessionList" Style="{StaticResource Report}" Height="190"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="目标会话 ID" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="禁止操作当前 MyRDP 会话"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="HostSessionId" Text=""/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="RefreshSessions" Content="读取会话"/><Button x:Name="DisconnectSession" Content="断开会话…"/><Button x:Name="LogoffSession" Content="注销会话…"/></WrapPanel></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionResources" Visibility="Collapsed"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="允许的客户端资源"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="剪贴板" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Clipboard"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="磁盘映射" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Drive"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="打印机" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Printer"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="音频播放" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Audio"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="麦克风" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Mic"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="摄像头" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Camera"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="COM 端口" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Com"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="智能卡" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="SmartCard"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="即插即用设备" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Pnp"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultResources" Content="恢复未配置"/><Button x:Name="ReadResources" Content="重新读取"/><Button x:Name="ApplyResources" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionSecurity" Visibility="Collapsed"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接安全"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="网络级别身份验证（NLA）" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="建议启用"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Nla"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="安全层" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="SecurityLayer"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="连接加密级别" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Encryption"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="始终要求密码" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="PromptPassword"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="DefaultSecurity" Content="恢复未配置"/><Button x:Name="ReadSecurity" Content="重新读取"/><Button x:Name="ApplySecurity" Content="应用本组" Style="{StaticResource Primary}"/></WrapPanel><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="远程用户授权" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="通过 Windows 管理实际授权"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><Button x:Name="OpenRemoteUsers" Content="系统远程桌面设置"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionPower" Visibility="Collapsed"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="当前电源计划"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="电源计划" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="PowerPlan"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="接电时关闭屏幕" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="MonitorTimeout"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="接电时睡眠" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="SleepTimeout"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="接电时休眠" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="HibernateTimeout"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><TextBlock x:Name="PowerStatus" Style="{StaticResource Hint}" Text="尚未读取"/><WrapPanel HorizontalAlignment="Right" Margin="0,12,0,0"><Button x:Name="ReadPower" Content="重新读取"/><Button x:Name="ApplyPower" Content="应用电源设置" Style="{StaticResource Primary}"/></WrapPanel><Grid MinHeight="48" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="220"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="网卡节能" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="网卡驱动不同，通过系统工具调整"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><Button x:Name="OpenDeviceManager" Content="打开设备管理器"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/></StackPanel></Border></StackPanel><StackPanel x:Name="HostSectionCheck" Visibility="Collapsed"><Border Style="{StaticResource Card}"><StackPanel><DockPanel LastChildFill="True" Margin="0,0,0,8"><WrapPanel DockPanel.Dock="Right" VerticalAlignment="Center"><Button x:Name="HostToggle" Content="查看原始报告"/><Button x:Name="HostExport" Content="导出报告"/><Button x:Name="RefreshHost" Content="检查" Style="{StaticResource Primary}"/></WrapPanel><TextBlock Style="{StaticResource Heading}" Text="本机检查" VerticalAlignment="Center" Margin="0,0,10,0"/></DockPanel><UniformGrid Columns="3" Margin="0,0,0,12"><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="TCP 监听"/><TextBlock x:Name="TcpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="UDP 绑定"/><TextBlock x:Name="UdpMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border><Border Background="#FFFFFF" BorderBrush="#E3E7ED" BorderThickness="1" CornerRadius="9" Padding="15" Margin="0,0,8,0"><StackPanel><TextBlock Style="{StaticResource Hint}" Text="已建立 TCP"/><TextBlock x:Name="ConnMetric" Text="—" FontSize="23" FontWeight="SemiBold" Margin="0,5,0,0"/></StackPanel></Border></UniformGrid><StackPanel x:Name="HostDetails"><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="远程桌面开关" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="HostRdp" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="远程桌面服务" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="HostService" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="监听端口" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="HostPort" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="内置 TCP 入站规则" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="HostTcpRule" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="内置 UDP 入站规则" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="HostUdpRule" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="显卡" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="HostGpu" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="39" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="1.3*"/></Grid.ColumnDefinitions><TextBlock Text="检查时间" Foreground="#667386" VerticalAlignment="Center" Margin="0,4,10,4"/><TextBlock Grid.Column="1" x:Name="HostChecked" Text="—" FontWeight="Medium" VerticalAlignment="Center" Margin="0,4,0,4"/></Grid><Border Height="1" Background="#EFF1F4"/><TextBlock x:Name="HostNotice" Text="监听和防火墙规则不等于端到端可达。" Foreground="#667386" FontSize="11" Margin="0,10,0,0"/></StackPanel><TextBox x:Name="HostReport" Style="{StaticResource Report}" Height="290" Visibility="Collapsed"/></StackPanel></Border></StackPanel></StackPanel></ScrollViewer></DockPanel></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE770;" Width="28" VerticalAlignment="Center"/><TextBlock Text="控制端设置" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10" MaxWidth="1100"><Border Style="{StaticResource Card}"><StackPanel>
<DockPanel Margin="0,0,0,10"><Button DockPanel.Dock="Right" x:Name="RdpRefresh" Content="刷新记录" Margin="0"/><TextBlock Text="远程连接记录" Style="{StaticResource Heading}" VerticalAlignment="Center" Margin="0"/></DockPanel>
<DataGrid x:Name="RdpGrid" Height="225" AutoGenerateColumns="False" IsReadOnly="True" CanUserAddRows="False" CanUserDeleteRows="False" SelectionMode="Extended" SelectionUnit="FullRow" HeadersVisibility="Column" GridLinesVisibility="Horizontal" HorizontalGridLinesBrush="#E8EBF0" BorderBrush="#E3E7ED" Background="White" RowBackground="White" AlternatingRowBackground="#F7F9FC" RowHeight="34" ColumnHeaderHeight="34" FontSize="12">
<DataGrid.Columns><DataGridTextColumn Header="远程地址" Binding="{Binding Address}" Width="1.4*" MinWidth="120"/><DataGridTextColumn Header="登录账号" Binding="{Binding UserName}" Width="1.4*" MinWidth="100"/><DataGridTextColumn Header="登录凭据" Binding="{Binding CredentialState}" Width="*" MinWidth="75"/><DataGridTextColumn Header="连接历史" Binding="{Binding HistoryState}" Width="*" MinWidth="65"/></DataGrid.Columns></DataGrid>
<TextBlock x:Name="RdpRecordsStatus" Text="正在读取连接记录…" Style="{StaticResource Hint}" Margin="0,8,0,0"/>
<DockPanel Margin="0,12,0,4" LastChildFill="True"><Button DockPanel.Dock="Right" x:Name="RdpConnectSelected" Content="连接选中电脑" Style="{StaticResource Primary}" IsEnabled="False" Margin="0"/><Button DockPanel.Dock="Right" x:Name="RdpUseAddress" Content="填入连接配置" IsEnabled="False" Margin="0,0,8,0"/><TextBlock x:Name="RdpSelection" Text="选择一条记录即可连接" VerticalAlignment="Center" Margin="0,0,8,0" Style="{StaticResource Hint}"/></DockPanel>
<Border Height="1" Background="#EFF1F4" Margin="0,8,0,12"/>
<TextBlock Text="清理选项" FontWeight="SemiBold" Margin="0,0,0,8"/>
<WrapPanel><CheckBox x:Name="RdpCleanCred" Content="已保存凭据" IsChecked="True" Margin="0,0,16,9"/><CheckBox x:Name="RdpCleanHistory" Content="历史地址和用户名" IsChecked="True" Margin="0,0,16,9"/><CheckBox x:Name="RdpCleanDefault" Content="匹配的默认连接文件（重置设置）" IsChecked="False" Margin="0,0,0,9"/></WrapPanel>
<WrapPanel><Button x:Name="RdpDeleteSelected" Content="清理选中记录…" IsEnabled="False" Foreground="#B42318" BorderBrush="#E6B9B4"/><Button x:Name="RdpDeleteAll" Content="清理全部记录…" IsEnabled="False" Foreground="#B42318" BorderBrush="#E6B9B4"/></WrapPanel>
<TextBlock Style="{StaticResource Hint}" Text="仅管理当前 Windows 用户的 RDP 客户端记录，不删除远程电脑账号。保存凭据有效且策略允许时，直接连接无需重复输入。"/>
</StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="本机客户端策略"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="UDP 传输" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ClientUdp"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="ApplyClient" Content="应用策略" Style="{StaticResource Primary}"/><Button x:Name="ReloadClient" Content="重新读取"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接文件 · 显示"/><TextBlock Style="{StaticResource Hint}" Text="连接此地址使用 Windows 原生默认连接设置；下方参数用于导出 .rdp 文件，不修改全局显示配置。"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="目标地址" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="ProfileAddress" Text=""/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="显示模式" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="DisplayMode"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="分辨率" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="Resolution"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自定义宽度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="CustomWidth" Text="2560"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="自定义高度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="CustomHeight" Text="1440"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="颜色深度" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ColorDepth"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="缩放方式" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><ComboBox x:Name="ScaleMode"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="使用全部显示器" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="MultiMonitor" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="连接文件 · 性能"/><Grid MinHeight="49" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="230"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="连接类型 / 预估带宽" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="手动选择连接质量，非硬性限速"/></StackPanel><ComboBox Grid.Column="1" x:Name="NetworkType" VerticalAlignment="Center"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid MinHeight="49" Margin="0,0,0,1"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="230"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="带宽检测" FontWeight="Medium"/><TextBlock Style="{StaticResource Hint}" Text="可独立启用或关闭自动测量"/></StackPanel><ComboBox Grid.Column="1" x:Name="BandwidthMode" VerticalAlignment="Center"/></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="持久位图缓存" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="BitmapCache" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="桌面背景" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="Wallpaper" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="字体平滑" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="FontSmooth" IsChecked="True" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="菜单动画" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><CheckBox x:Name="MenuAnim" IsChecked="False" HorizontalAlignment="Right" VerticalAlignment="Center"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="RdpConnectAddress" Content="连接此地址" Style="{StaticResource Primary}"/><Button x:Name="ExportRdp" Content="保存 .rdp 文件"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE968;" Width="28" VerticalAlignment="Center"/><TextBlock Text="网络诊断" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10" MaxWidth="1000"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="目标主机"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="IP / 主机名" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="Target" Text=""/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="RDP 端口" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="TargetPort" Text="3389"/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="TestTcp" Content="测试 TCP" Style="{StaticResource Primary}"/><Button x:Name="PingHost" Content="Ping 延迟"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="Tailscale"/><Grid Margin="0,0,0,1" MinHeight="49"><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="180"/></Grid.ColumnDefinitions><StackPanel VerticalAlignment="Center" Margin="0,0,12,0"><TextBlock Text="子网路由器 IP / 名称" FontWeight="Medium"/></StackPanel><Grid Grid.Column="1" VerticalAlignment="Center"><TextBox x:Name="Peer" Text=""/></Grid></Grid><Border Height="1" Background="#EFF1F4"/><WrapPanel Margin="0,12,0,0"><Button x:Name="TsPing" Content="直连 / 中继"/><Button x:Name="TsStatus" Content="节点状态"/><Button x:Name="TsNetcheck" Content="网络环境"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="检测结果"/><TextBox x:Name="ClientReport" Style="{StaticResource Report}" Height="245"/><WrapPanel Margin="0,12,0,0"><Button x:Name="ClientEvents" Content="客户端连接日志"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE9D9;" Width="28" VerticalAlignment="Center"/><TextBlock Text="会话诊断" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10" MaxWidth="1000"><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="会话检测"/><WrapPanel Margin="0,12,0,0"><Button x:Name="SessionEvents" Content="UDP / 编码事件" Style="{StaticResource Primary}"/><Button x:Name="Perf" Content="帧率采样"/><Button x:Name="Nvidia" Content="NVIDIA 状态"/><Button x:Name="Perfmon" Content="性能监视器"/></WrapPanel><TextBlock Style="{StaticResource Hint}" Text="历史日志并非当前会话；帧率取决于可用计数器。"/></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="检测结果"/><TextBox x:Name="SessionReport" Style="{StaticResource Report}" Height="360"/><WrapPanel Margin="0,12,0,0"><Button x:Name="SaveReport" Content="导出诊断报告"/></WrapPanel></StackPanel></Border></StackPanel></ScrollViewer></TabItem><TabItem><TabItem.Header><StackPanel Orientation="Horizontal"><TextBlock FontFamily="Segoe MDL2 Assets" FontSize="16" Text="&#xE895;" Width="28" VerticalAlignment="Center"/><TextBlock Text="版本更新" VerticalAlignment="Center"/></StackPanel></TabItem.Header><ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled"><StackPanel Margin="22,19,22,10" MaxWidth="1000"><Border Style="{StaticResource Card}"><StackPanel><TextBlock x:Name="VersionInfo" FontSize="21" FontWeight="SemiBold" Margin="0,0,0,8"/><TextBlock Style="{StaticResource Hint}" Text="GitHub · 源码更新"/><WrapPanel Margin="0,12,0,0"><Button x:Name="CheckUpdate" Content="检查更新" Style="{StaticResource Primary}"/><Button x:Name="InstallUpdate" Content="安装更新" IsEnabled="False"/><Button x:Name="Rollback" Content="回退上一版…"/><Button x:Name="OpenRepo" Content="GitHub"/></WrapPanel></StackPanel></Border><Border Style="{StaticResource Card}"><StackPanel><TextBlock Style="{StaticResource Heading}" Text="更新状态"/><TextBox x:Name="UpdateReport" Style="{StaticResource Report}" Height="250"/></StackPanel></Border></StackPanel></ScrollViewer></TabItem>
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
$frameChoices = @(, @('系统默认',$null); , @('30 FPS',33); , @('60 FPS',15); , @('90 FPS（实验）',11); , @('120 FPS（实验）',8); , @('144 FPS（实验）',7); , @('240 FPS（实验）',4))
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
function Get-ServiceLabel($svc) {
    if (-not $svc) { return '未找到 / 无法读取' }
    switch ([string]$svc.Status) { 'Running' { '运行中' }; 'Stopped' { '已停止' }; 'Paused' { '已暂停' }; 'StartPending' { '启动中' }; 'StopPending' { '停止中' }; default { '状态：' + $svc.Status } }
}
function Get-PolicyLabel($key,$value) {
    if ($null -eq $value) { return '系统默认 / 未配置' }
    $choices = $boolChoices
    if ($key -eq 'Transport') { $choices = $transportChoices }
    if ($key -eq 'Frame') { $choices = $frameChoices }
    if ($key -eq 'Client') { $choices = $clientChoices }
    foreach ($choice in $choices) { if ($null -ne $choice[1] -and [string]$choice[1] -eq [string]$value) { return [string]$choice[0] } }
    return "自定义值：$value"
}
function Get-RuleLabel($rules,$name) {
    $matches = @($rules | Where-Object { $_.Name -eq $name })
    if (-not $matches.Count) { return '未找到' }
    $allowed = @($matches | Where-Object { [string]$_.Enabled -eq 'True' -and [string]$_.Action -eq 'Allow' -and [string]$_.Direction -eq 'Inbound' })
    if ($allowed.Count) { return '已启用允许规则' }
    return '未启用允许规则'
}
function Switch-Report($details,$raw,$button) {
    if ($raw.Visibility -eq [Windows.Visibility]::Visible) { $raw.Visibility = 'Collapsed'; $details.Visibility = 'Visible'; $button.Content = '查看原始报告' }
    else { $raw.Visibility = 'Visible'; $details.Visibility = 'Collapsed'; $button.Content = '返回简明结果' }
}
function Export-TextReport($raw,$prefix) {
    if ([string]::IsNullOrWhiteSpace($raw.Text)) { throw '请先执行检查。' }
    $dlg = New-Object Microsoft.Win32.SaveFileDialog
    $dlg.Filter = '文本文件 (*.txt)|*.txt'; $dlg.FileName = $prefix + '-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.txt'
    if ($dlg.ShowDialog($window)) { [IO.File]::WriteAllText($dlg.FileName,$raw.Text,[Text.Encoding]::UTF8) }
}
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
    $gpus = @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue)
    $rows += To-Report ($gpus | Select-Object Name,DriverVersion | Format-Table -AutoSize)
    $rows += '监听和 Allow 规则不等于端到端可达。'
    $ui.TcpMetric.Text = [string]$tcp.Count
    $ui.UdpMetric.Text = [string]$udp.Count
    $ui.ConnMetric.Text = [string]$est.Count
    $ui.HostRdp.Text = if ($deny -eq 0) { '已开启' } elseif ($deny -eq 1) { '已关闭' } else { '未确认' }
    $ui.HostService.Text = Get-ServiceLabel $svc
    $ui.HostPort.Text = [string]$port
    $ui.HostTcpRule.Text = Get-RuleLabel $fw 'RemoteDesktop-UserMode-In-TCP'
    $ui.HostUdpRule.Text = Get-RuleLabel $fw 'RemoteDesktop-UserMode-In-UDP'
    $ui.HostGpu.Text = if ($gpus.Count) { ($gpus | Select-Object -ExpandProperty Name) -join ' / ' } else { '未读取到显卡信息' }
    $ui.HostChecked.Text = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    $ui.HostNotice.Text = '监听和防火墙规则不等于端到端可达。'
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
    $serviceText = Get-ServiceLabel $svc
    $ui.OverviewRdpMetric.Text = if ($deny -eq 0 -and $svc -and $svc.Status -eq 'Running') { '运行中' } elseif ($deny -eq 0) { '服务未运行' } else { $rdpText }
    $ui.OvRdp.Text = $rdpText
    $ui.OvService.Text = $serviceText
    $ui.OvPort.Text = [string]$port
    $ui.OvClient.Text = Get-PolicyLabel 'Client' $clientValue
    $ui.OverviewChecked.Text = '更新时间：' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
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
        $ui[('Ov' + $key)].Text = Get-PolicyLabel $key $value
        $rows += "$($label) [$($hostFields[$key])]：$display"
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
# RDP client records. Read current user only; never read credential secrets.
$script:RdpHistoryRoot = 'HKCU:\Software\Microsoft\Terminal Server Client'
$script:RdpRecords = @()
$script:RdpRecordsReady = $false
$script:RdpDefaultFile = Join-Path ([Environment]::GetFolderPath([Environment+SpecialFolder]::MyDocuments)) 'Default.rdp'
function Assert-RdpUserContext {
    $sid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $session = [Diagnostics.Process]::GetCurrentProcess().SessionId
    $shells = @(Get-CimInstance Win32_Process -Filter ("Name='explorer.exe' AND SessionId=" + $session) -ErrorAction Stop)
    $owners = @($shells | ForEach-Object { $owner = Invoke-CimMethod -InputObject $_ -MethodName GetOwnerSid -ErrorAction Stop; if ($owner.ReturnValue -eq 0) { $owner.Sid } })
    if ($owners -notcontains $sid -or @($owners | Where-Object { $_ -ne $sid }).Count) { throw '无法确认当前进程与桌面用户一致。请使用保存凭据的 Windows 账号运行 MyRDP，不要使用其他管理员账号提权。' }
}
function Initialize-RdpMetadata {
    if (-not ('MyRdpCredentialMetadata' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;

public static class MyRdpCredentialMetadata {
    [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)]
    private struct NativeCredential {
        public UInt32 Flags, Type;
        public IntPtr TargetName, Comment;
        public System.Runtime.InteropServices.ComTypes.FILETIME LastWritten;
        public UInt32 CredentialBlobSize;
        public IntPtr CredentialBlob;
        public UInt32 Persist, AttributeCount;
        public IntPtr Attributes, TargetAlias, UserName;
    }
    public sealed class Entry {
        public string Target { get; set; }
        public string UserName { get; set; }
        public UInt32 Type { get; set; }
    }
    [DllImport("advapi32.dll", EntryPoint="CredEnumerateW", CharSet=CharSet.Unicode, SetLastError=true)]
    private static extern bool CredEnumerate(string filter, UInt32 flags, out UInt32 count, out IntPtr credentials);
    [DllImport("advapi32.dll", EntryPoint="CredDeleteW", CharSet=CharSet.Unicode, SetLastError=true)]
    private static extern bool CredDelete(string target, UInt32 type, UInt32 flags);
    [DllImport("advapi32.dll")]
    private static extern void CredFree(IntPtr buffer);
    public static Entry[] List() {
        UInt32 count; IntPtr buffer;
        if (!CredEnumerate("TERMSRV/*", 0, out count, out buffer)) {
            int error=Marshal.GetLastWin32Error();
            if (error==1168) return new Entry[0];
            throw new Win32Exception(error);
        }
        try {
            var result=new List<Entry>();
            for (int i=0; i<count; i++) {
                IntPtr p=Marshal.ReadIntPtr(buffer,i*IntPtr.Size);
                var c=(NativeCredential)Marshal.PtrToStructure(p,typeof(NativeCredential));
                string target=Marshal.PtrToStringUni(c.TargetName);
                if (String.IsNullOrEmpty(target) || !target.StartsWith("TERMSRV/",StringComparison.OrdinalIgnoreCase) || target.Length<=8) continue;
                // Metadata only. Never dereference, copy, display or persist CredentialBlob.
                result.Add(new Entry { Target=target, Type=c.Type, UserName=Marshal.PtrToStringUni(c.UserName) });
            }
            return result.ToArray();
        } finally { CredFree(buffer); }
    }
    public static void Delete(string target, UInt32 type) {
        if (String.IsNullOrEmpty(target) || !target.StartsWith("TERMSRV/",StringComparison.OrdinalIgnoreCase) || target.Length<=8)
            throw new ArgumentException("Only TERMSRV credentials may be deleted.");
        if (!CredDelete(target,type,0)) {
            int error=Marshal.GetLastWin32Error();
            if (error!=1168) throw new Win32Exception(error);
        }
    }
}
'@ -Language CSharp
    }
}
function Test-RdpAddress([string]$address) {
    if ([string]::IsNullOrWhiteSpace($address) -or $address.Length -gt 255) { return $false }
    if ($address -match '^\[([0-9A-Fa-f:.%a-zA-Z_\-]+)\](?::([0-9]{1,5}))?$') {
        $ip = $null
        if (-not [Net.IPAddress]::TryParse($Matches[1],[ref]$ip) -or $ip.AddressFamily -ne [Net.Sockets.AddressFamily]::InterNetworkV6) { return $false }
        if ($Matches[2] -and ([int]$Matches[2] -lt 1 -or [int]$Matches[2] -gt 65535)) { return $false }
        return $true
    }
    $ip = $null
    if ([Net.IPAddress]::TryParse($address,[ref]$ip) -and $ip.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) { return $true }
    if ($address -notmatch '^[a-zA-Z0-9][a-zA-Z0-9_.\-]*(?::([0-9]{1,5}))?$') { return $false }
    return (-not $Matches[1] -or ([int]$Matches[1] -ge 1 -and [int]$Matches[1] -le 65535))
}
function Get-DefaultRdpMetadata {
    if (-not (Test-Path -LiteralPath $script:RdpDefaultFile -PathType Leaf)) { return $null }
    $item = Get-Item -LiteralPath $script:RdpDefaultFile -Force
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $null }
    if ($item.Length -gt 1048576) { return $null }
    $address = ''; $user = ''
    $reader = New-Object IO.StreamReader($script:RdpDefaultFile,$true)
    try {
        while (-not $reader.EndOfStream) {
            $line = $reader.ReadLine()
            if ($line -match '^full address:s:(.*)$') { $address = $Matches[1].Trim() }
            elseif ($line -match '^username:s:(.*)$') { $user = $Matches[1] }
        }
    } finally { $reader.Dispose() }
    if ($address) { [pscustomobject]@{Address=$address;UserName=$user} }
}
function New-RdpRecord($address) {
    [pscustomobject]@{Address=$address; UserName=''; CredentialState='未保存'; HistoryState='无'; Credentials=@(); MruNames=@(); ServerNames=@(); HasDefault=$false; Hint=''; CanConnect=(Test-RdpAddress $address)}
}
function Get-RdpRecordSnapshot {
    Assert-RdpUserContext
    Initialize-RdpMetadata
    $map = @{}
    foreach ($credential in [MyRdpCredentialMetadata]::List()) {
        $address = $credential.Target.Substring(8)
        if (-not $map.ContainsKey($address)) { $map[$address] = New-RdpRecord $address }
        $map[$address].Credentials += $credential
    }
    $mru = Join-Path $script:RdpHistoryRoot 'Default'
    if (Test-Path -LiteralPath $mru) {
        $key = Get-Item -LiteralPath $mru
        foreach ($name in $key.GetValueNames()) {
            if ($name -notmatch '^MRU[0-9]+$') { continue }
            $address = [string]$key.GetValue($name)
            if (-not $address) { continue }
            if (-not $map.ContainsKey($address)) { $map[$address] = New-RdpRecord $address }
            $map[$address].MruNames += $name
        }
    }
    $servers = Join-Path $script:RdpHistoryRoot 'Servers'
    if (Test-Path -LiteralPath $servers) {
        foreach ($key in Get-ChildItem -LiteralPath $servers) {
            $address = [string]$key.PSChildName
            if (-not $address) { continue }
            if (-not $map.ContainsKey($address)) { $map[$address] = New-RdpRecord $address }
            $map[$address].ServerNames += $address
            $map[$address].Hint = [string]$key.GetValue('UsernameHint','')
        }
    }
    $default = Get-DefaultRdpMetadata
    if ($default -and $default.Address) {
        if (-not $map.ContainsKey($default.Address)) { $map[$default.Address] = New-RdpRecord $default.Address }
        $map[$default.Address].HasDefault = $true
        if (-not $map[$default.Address].Hint) { $map[$default.Address].Hint = $default.UserName }
    }
    foreach ($row in $map.Values) {
        $names = @($row.Credentials | ForEach-Object { $_.UserName } | Where-Object { $_ } | Select-Object -Unique)
        $row.UserName = if ($names.Count) { $names -join ' / ' } elseif ($row.Hint) { $row.Hint } else { '未记录' }
        $row.CredentialState = if ($row.Credentials.Count) { '已保存' } else { '未保存' }
        $row.HistoryState = if ($row.MruNames.Count -or $row.ServerNames.Count -or $row.HasDefault) { '有记录' } else { '无' }
    }
    @($map.Values | Sort-Object @{Expression={if ($_.Credentials.Count) {0} else {1}}},Address)
}
function Update-RdpRecordButtons {
    $rows = @($ui.RdpGrid.SelectedItems)
    $one = $script:RdpRecordsReady -and $rows.Count -eq 1 -and $rows[0].CanConnect
    $ui.RdpConnectSelected.IsEnabled = $one; $ui.RdpUseAddress.IsEnabled = $one
    $ui.RdpDeleteSelected.IsEnabled = $script:RdpRecordsReady -and $rows.Count -gt 0
    $ui.RdpDeleteAll.IsEnabled = $script:RdpRecordsReady -and $script:RdpRecords.Count -gt 0
    $ui.RdpSelection.Text = if ($rows.Count -eq 1) { $rows[0].Address } elseif ($rows.Count -gt 1) { "已选 $($rows.Count) 条" } else { '选择一条记录即可连接' }
}
function Refresh-RdpRecords {
    $script:RdpRecordsReady = $false
    try {
        $script:RdpRecords = @(Get-RdpRecordSnapshot)
        $script:RdpRecordsReady = $true
        $ui.RdpGrid.ItemsSource = $script:RdpRecords
        $ui.RdpRecordsStatus.Text = "共 $($script:RdpRecords.Count) 条记录，$(@($script:RdpRecords | Where-Object { $_.Credentials.Count }).Count) 条已保存凭据。"
    } catch {
        $script:RdpRecords = @(); $ui.RdpGrid.ItemsSource = @()
        $ui.RdpRecordsStatus.Text = '读取失败：' + $_.Exception.Message
        throw
    } finally { Update-RdpRecordButtons }
}
function Connect-RdpAddress([string]$address) {
    Assert-RdpUserContext
    $address = $address.Trim()
    if (-not (Test-RdpAddress $address)) { throw '请输入有效的主机名、IP 或地址:端口。IPv6 带端口时需使用方括号。' }
    $ip = $null
    if ([Net.IPAddress]::TryParse($address,[ref]$ip) -and $ip.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) { $address = '[' + $address + ']' }
    # Use Windows' credential handling and existing default connection preferences.
    Start-Process -FilePath (Join-Path ([Environment]::SystemDirectory) 'mstsc.exe') -ArgumentList ('/v:' + $address)
}
function Remove-RdpRecords([bool]$all) {
    Assert-RdpUserContext
    if (-not $script:RdpRecordsReady) { throw '请先成功读取连接记录。' }
    $selected = if ($all) { @($script:RdpRecords) } else { @($ui.RdpGrid.SelectedItems) }
    $addresses = @($selected | ForEach-Object { $_.Address })
    if (-not $addresses.Count) { throw '请选择记录。' }
    $cred = [bool]$ui.RdpCleanCred.IsChecked; $history = [bool]$ui.RdpCleanHistory.IsChecked; $default = [bool]$ui.RdpCleanDefault.IsChecked
    if (-not ($cred -or $history -or $default)) { throw '请至少选择一种清理内容。' }
    $options = @()
    if ($cred) { $options += '已保存的 RDP 登录凭据（下次可能需重新登录）' }
    if ($history) { $options += '历史地址和用户名' }
    if ($default) { $options += '匹配的 Default.rdp 文件（将重置默认连接设置）' }
    $preview = ($addresses | Select-Object -First 10) -join $nl
    if ($addresses.Count -gt 10) { $preview += $nl + '…' }
    if (-not (Confirm-Action ("清理 $($addresses.Count) 个远程地址的以下记录？"+$nl+$preview+$nl+$nl+($options -join $nl)+$nl+$nl+'不会删除远程电脑的 Windows 账号或审计日志。'))) { return }
    $fresh = @(Get-RdpRecordSnapshot | Where-Object { $addresses -contains $_.Address })
    $failures = New-Object 'System.Collections.Generic.List[string]'
    $mru = Join-Path $script:RdpHistoryRoot 'Default'
    $servers = Join-Path $script:RdpHistoryRoot 'Servers'
    foreach ($row in $fresh) {
        if ($cred) {
            foreach ($entry in $row.Credentials) {
                try { [MyRdpCredentialMetadata]::Delete($entry.Target,[uint32]$entry.Type) }
                catch { $failures.Add($row.Address + '：凭据清理失败：' + $_.Exception.Message) }
            }
        }
        if ($history) {
            foreach ($name in $row.MruNames) {
                try {
                    $key = Get-Item -LiteralPath $mru -ErrorAction Stop
                    if ([string]$key.GetValue($name) -eq $row.Address) { Remove-ItemProperty -LiteralPath $mru -Name $name -ErrorAction Stop }
                } catch { $failures.Add($row.Address + '：历史地址清理失败：' + $_.Exception.Message) }
            }
            foreach ($name in $row.ServerNames) {
                try {
                    # Exact child key, not wildcard; never remove unrelated registry trees.
                    if ($name -match '[\\/]') { throw '异常的历史键名。' }
                    $path = Join-Path $servers $name
                    if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Recurse -Force -ErrorAction Stop }
                } catch { $failures.Add($row.Address + '：历史用户名清理失败：' + $_.Exception.Message) }
            }
        }
        if ($default -and $row.HasDefault) {
            try {
                $meta = Get-DefaultRdpMetadata
                if ($meta -and $meta.Address -eq $row.Address) { Remove-Item -LiteralPath $script:RdpDefaultFile -Force -ErrorAction Stop }
            } catch { $failures.Add($row.Address + '：默认连接文件清理失败：' + $_.Exception.Message) }
        }
    }
    Refresh-RdpRecords
    if ($failures.Count) { throw ("部分清理失败："+$nl+($failures -join $nl)) }
}
$ui.RdpRefresh.Add_Click({ Invoke-Ui '刷新连接记录' { Refresh-RdpRecords } })
$ui.RdpGrid.Add_SelectionChanged({ Update-RdpRecordButtons })
$ui.RdpConnectSelected.Add_Click({ Invoke-Ui '启动远程桌面' { $row = $ui.RdpGrid.SelectedItem; if (-not $row) { throw '请选择连接。' }; Connect-RdpAddress $row.Address } })
$ui.RdpGrid.Add_MouseDoubleClick({ if ($ui.RdpConnectSelected.IsEnabled -and $_.OriginalSource -is [Windows.DependencyObject]) { $node = $_.OriginalSource; while ($node -and $node -isnot [Windows.Controls.DataGridRow]) { $node = [Windows.Media.VisualTreeHelper]::GetParent($node) }; if ($node -and $node.Item -eq $ui.RdpGrid.SelectedItem) { Invoke-Ui '启动远程桌面' { Connect-RdpAddress $node.Item.Address } } } })
$ui.RdpUseAddress.Add_Click({ if ($ui.RdpGrid.SelectedItem) { $ui.ProfileAddress.Text = $ui.RdpGrid.SelectedItem.Address; [void]$ui.ProfileAddress.Focus(); $ui.ProfileAddress.BringIntoView() } })
$ui.RdpConnectAddress.Add_Click({ Invoke-Ui '启动远程桌面' { Connect-RdpAddress $ui.ProfileAddress.Text } })
$ui.RdpDeleteSelected.Add_Click({ Invoke-Ui '清理选中记录' { Remove-RdpRecords $false } })
$ui.RdpDeleteAll.Add_Click({ Invoke-Ui '清理全部记录' { Remove-RdpRecords $true } })

# Advanced host policies: only expose values present in the installed machine ADMX.
$script:Advanced = [ordered]@{
    Compression = @{ Group='Graphics'; Name='MaxCompressionLevel'; Label='数据压缩策略'; Choices=@(, @('系统默认 / 未配置',$null); , @('低内存',1); , @('平衡',2); , @('低带宽',3); , @('不使用 RDP 压缩算法',0)) }
    ImageQuality = @{ Group='Graphics'; Name='ImageQuality'; Label='自适应图形质量'; Choices=@(, @('系统默认 / 未配置',$null); , @('低',1); , @('中',2); , @('高',3); , @('无损（高带宽）',4)) }
    VisualExperience = @{ Group='Graphics'; Name='VisualExperiencePolicy'; Label='图形体验'; Choices=@(, @('系统默认 / 未配置',$null); , @('丰富多媒体',1); , @('文本',2)) }
    ColorLimit = @{ Group='Graphics'; Name='ColorDepth'; Label='最大色深'; Choices=@(, @('系统默认 / 未配置',$null); , @('客户端兼容',999); , @('8 位',2); , @('16 位',3); , @('24 位',4); , @('32 位',5)) }
    MonitorLimit = @{ Group='Graphics'; Name='MaxMonitors'; Label='最大显示器数量'; Choices=@(, @('系统默认 / 未配置',$null); , @('1',1); , @('2',2); , @('3',3); , @('4',4); , @('6',6); , @('8',8); , @('12',12); , @('16',16)) }
    AutoReconnect = @{ Group='Connection'; Name='fDisableAutoReconnect'; Label='自动重连'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    IdleLimit = @{ Group='Session'; Name='MaxIdleTime'; Label='空闲会话时限'; Choices=@(, @('系统默认 / 未配置',$null); , @('从不',0); , @('5 分钟',300000); , @('15 分钟',900000); , @('30 分钟',1800000); , @('1 小时',3600000); , @('2 小时',7200000); , @('8 小时',28800000); , @('24 小时',86400000)) }
    ActiveLimit = @{ Group='Session'; Name='MaxConnectionTime'; Label='活动会话时限'; Choices=@(, @('系统默认 / 未配置',$null); , @('从不',0); , @('30 分钟',1800000); , @('1 小时',3600000); , @('2 小时',7200000); , @('8 小时',28800000); , @('24 小时',86400000)) }
    DisconnectedLimit = @{ Group='Session'; Name='MaxDisconnectionTime'; Label='断开会话保留时间'; Choices=@(, @('系统默认 / 未配置',$null); , @('从不',0); , @('5 分钟',300000); , @('30 分钟',1800000); , @('1 小时',3600000); , @('8 小时',28800000); , @('24 小时',86400000)) }
    EndOnLimit = @{ Group='Session'; Name='fResetBroken'; Label='活动或空闲超时处理'; Choices=@(, @('系统默认 / 未配置',$null); , @('断开连接',0); , @('结束会话',1)) }
    Clipboard = @{ Group='Resources'; Name='fDisableClip'; Label='剪贴板'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    Drive = @{ Group='Resources'; Name='fDisableCdm'; Label='磁盘映射'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    Printer = @{ Group='Resources'; Name='fDisableCpm'; Label='打印机'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    Audio = @{ Group='Resources'; Name='fDisableCam'; Label='音频播放'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    Mic = @{ Group='Resources'; Name='fDisableAudioCapture'; Label='麦克风'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    Camera = @{ Group='Resources'; Name='fDisableCameraRedir'; Label='摄像头'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    Com = @{ Group='Resources'; Name='fDisableCcm'; Label='COM 端口'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    SmartCard = @{ Group='Resources'; Name='fEnableSmartCard'; Label='智能卡'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',1); , @('禁止',0)) }
    Pnp = @{ Group='Resources'; Name='fDisablePNPRedir'; Label='即插即用设备'; Choices=@(, @('系统默认 / 未配置',$null); , @('允许',0); , @('禁止',1)) }
    Nla = @{ Group='Security'; Name='UserAuthentication'; Label='网络级别身份验证（NLA）'; Choices=@(, @('系统默认 / 未配置',$null); , @('要求 NLA',1); , @('不要求 NLA',0)) }
    SecurityLayer = @{ Group='Security'; Name='SecurityLayer'; Label='安全层'; Choices=@(, @('系统默认 / 未配置',$null); , @('协商',1); , @('TLS',2); , @('RDP 安全层（不推荐）',0)) }
    Encryption = @{ Group='Security'; Name='MinEncryptionLevel'; Label='连接加密级别'; Choices=@(, @('系统默认 / 未配置',$null); , @('客户端兼容',2); , @('高',3)) }
    PromptPassword = @{ Group='Security'; Name='fPromptForPassword'; Label='始终要求密码'; Choices=@(, @('系统默认 / 未配置',$null); , @('要求',1); , @('不强制',0)) }
}
$script:AdmxValues = @{}
$script:HostGroups = @('Graphics','Connection','Session','Resources','Security','Power','Check')
function Initialize-Advanced {
    try {
        [xml]$admx = Get-Content -LiteralPath (Join-Path $env:windir 'PolicyDefinitions\TerminalServer.admx') -Raw
        foreach ($node in $admx.SelectNodes("//*[local-name()='policy' and (@class='Machine' or @class='Both')]")) {
            if ($node.GetAttribute('key') -ne 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services') { continue }
            if ($node.HasAttribute('valueName')) { $script:AdmxValues[$node.GetAttribute('valueName')] = $true }
            foreach ($child in $node.SelectNodes(".//*[@valueName]")) { $script:AdmxValues[$child.GetAttribute('valueName')] = $true }
        }
    } catch { $ui.Status.Text = '无法读取系统 ADMX，新增策略将禁用。' }
    foreach ($id in $script:Advanced.Keys) {
        $def = $script:Advanced[$id]; $ui[$id].IsEnabled = $script:AdmxValues.ContainsKey($def.Name)
    }
    $ui.ResolutionLimit.IsEnabled = $script:AdmxValues.ContainsKey('MaxXResolution') -and $script:AdmxValues.ContainsKey('MaxYResolution')
    $ui.KeepAlive.IsEnabled = $script:AdmxValues.ContainsKey('KeepAliveEnable') -and $script:AdmxValues.ContainsKey('KeepAliveInterval')
    foreach ($group in @('Graphics','Connection','Session','Resources','Security')) { Read-Advanced $group }
    Add-Options $ui.RemoteAccess @(, @('开启',0); , @('关闭',1))
    Read-AccessSettings
}
function Read-Advanced($group) {
    foreach ($id in $script:Advanced.Keys) {
        $d = $script:Advanced[$id]; if ($d.Group -ne $group) { continue }
        Add-Options $ui[$id] $d.Choices
        Select-Value $ui[$id] (Get-RegValue $policy $d.Name)
        if (-not $ui[$id].IsEnabled) { $ui[$id].ToolTip = '当前系统策略模板未发现该设置，不写入。' }
    }
    if ($group -eq 'Graphics') {
        Add-Options $ui.ResolutionLimit @(, @('系统默认',$null); , @('1920 × 1080','1920x1080'); , @('2560 × 1440','2560x1440'); , @('3840 × 2160','3840x2160'); , @('7680 × 4320','7680x4320'))
        $w = Get-RegValue $policy 'MaxXResolution'; $h = Get-RegValue $policy 'MaxYResolution'
        $v = if ($null -eq $w -and $null -eq $h) { $null } else { "$($w)x$($h)" }
        Select-Value $ui.ResolutionLimit $v
    }
    if ($group -eq 'Connection') {
        Add-Options $ui.KeepAlive @(, @('系统默认',$null); , @('禁用',0); , @('1 分钟',1); , @('5 分钟',5); , @('10 分钟',10); , @('15 分钟',15); , @('30 分钟',30); , @('60 分钟',60))
        $enabled = Get-RegValue $policy 'KeepAliveEnable'; $interval = Get-RegValue $policy 'KeepAliveInterval'
        $v = if ($null -eq $enabled) { $null } elseif ($enabled -eq 0) { 0 } elseif ($null -ne $interval) { $interval } else { 'enabled-default' }
        Select-Value $ui.KeepAlive $v
    }
}
function Reset-Advanced($group) {
    foreach ($id in $script:Advanced.Keys) { if ($script:Advanced[$id].Group -eq $group -and $ui[$id].IsEnabled) { Select-Value $ui[$id] $null } }
    if ($group -eq 'Graphics' -and $ui.ResolutionLimit.IsEnabled) { Select-Value $ui.ResolutionLimit $null }
    if ($group -eq 'Connection' -and $ui.KeepAlive.IsEnabled) { Select-Value $ui.KeepAlive $null }
    $ui.Status.Text = '已选择系统默认，尚未写入。'
}
function Apply-Advanced($group) {
    $changes = [ordered]@{}
    foreach ($id in $script:Advanced.Keys) {
        $d=$script:Advanced[$id]; if ($d.Group -ne $group -or -not $ui[$id].IsEnabled) { continue }
        $v=$ui[$id].SelectedItem.Tag
        if ((Get-RegValue $policy $d.Name) -ne $v) { $changes[$d.Name]=$v }
    }
    if ($group -eq 'Graphics' -and $ui.ResolutionLimit.IsEnabled) {
        $v=$ui.ResolutionLimit.SelectedItem.Tag
        if ($null -eq $v) { if ($null -ne (Get-RegValue $policy 'MaxXResolution') -or $null -ne (Get-RegValue $policy 'MaxYResolution')) { $changes.MaxXResolution=$null; $changes.MaxYResolution=$null } }
        elseif ($v -match '^([0-9]+)x([0-9]+)$') { $w=[int]$Matches[1]; $h=[int]$Matches[2]; if ($w -lt 640 -or $w -gt 8192 -or $h -lt 480 -or $h -gt 8192) { throw '分辨率限制超出系统范围。' }; if ((Get-RegValue $policy 'MaxXResolution') -ne $w -or (Get-RegValue $policy 'MaxYResolution') -ne $h) { $changes.MaxXResolution=$w; $changes.MaxYResolution=$h } }
    }
    if ($group -eq 'Connection' -and $ui.KeepAlive.IsEnabled) {
        $v=$ui.KeepAlive.SelectedItem.Tag
        if ($null -eq $v) { if ($null -ne (Get-RegValue $policy 'KeepAliveEnable') -or $null -ne (Get-RegValue $policy 'KeepAliveInterval')) { $changes.KeepAliveEnable=$null; $changes.KeepAliveInterval=$null } }
        elseif ($v -is [int] -or $v -is [long]) { $e=[int]($v -gt 0); if ((Get-RegValue $policy 'KeepAliveEnable') -ne $e) { $changes.KeepAliveEnable=$e }; if ($v -gt 0 -and (Get-RegValue $policy 'KeepAliveInterval') -ne $v) { $changes.KeepAliveInterval=$v }; if ($v -eq 0 -and $null -ne (Get-RegValue $policy 'KeepAliveInterval')) { $changes.KeepAliveInterval=$null } }
    }
    if (-not $changes.Count) { [void][Windows.MessageBox]::Show($window,'没有需要应用的修改。','MyRDP'); return }
    $lines=@($changes.Keys | ForEach-Object { "$_ = $(if ($null -eq $changes[$_]) {'系统默认'} else {$changes[$_]})" })
    $warn = '可能需要重新连接或重启；域策略可能覆盖。'
    if ($group -eq 'Security') { $warn += ' 安全策略修改可能影响登录；请确保有本地控制台访问。'; Assert-Console }
    if ($group -eq 'Session') { $warn += ' 超时可能导致会话注销及未保存工作丢失。' }
    if (-not (Confirm-Action ("应用以下本机策略？"+$nl+($lines -join $nl)+$nl+$warn))) { return }
    foreach ($key in $changes.Keys) { Set-RegValue $policy $key $changes[$key] }
    Read-Advanced $group
}
function Read-AccessSettings {
    Select-Value $ui.RemoteAccess (Get-RegValue $ts 'fDenyTSConnections')
    $port=Get-RdpPort
    $ui.ListenPort.Text=[string]$port
    try {
        $rule=Get-NetFirewallRule -Name "MyRDP-In-$port-TCP" -ErrorAction SilentlyContinue
        if ($rule) { $filter=Get-NetFirewallAddressFilter -AssociatedNetFirewallRule $rule -ErrorAction Stop; $ui.FirewallScope.Text=($filter.RemoteAddress -join ",") }
        else { $ui.FirewallScope.Text="LocalSubnet" }
    } catch { $ui.FirewallScope.Text="LocalSubnet" }
}
function Assert-Console {
    if ([Windows.SystemParameters]::IsRemoteSession -or $env:SESSIONNAME -like 'RDP-*') { throw '为防止远程连接中断，请在本地控制台执行此操作。' }
}
function Get-AccessScope {
    $values=@($ui.FirewallScope.Text.Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    if (-not $values.Count) { throw '请输入访问范围。' }
    foreach ($v in $values) {
        if ($v -eq 'LocalSubnet') { continue }
        $parts=$v.Split('/'); $ip=$null
        if ($parts.Count -gt 2 -or -not [Net.IPAddress]::TryParse($parts[0],[ref]$ip)) { throw '仅支持 LocalSubnet、IP 或 CIDR 网段（逗号分隔）。' }
        if ($parts.Count -eq 2) { $n=0; $max=if ($ip.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) {128} else {32}; if (-not [int]::TryParse($parts[1],[ref]$n) -or $n -lt 1 -or $n -gt $max) { throw 'CIDR 范围无效或过宽。' } }
    }
    return $values
}
function Set-ScopedRules([int]$port,[string[]]$scope) {
    foreach ($proto in @('TCP','UDP')) {
        $name="MyRDP-In-$port-$proto"
        $rule=Get-NetFirewallRule -Name $name -ErrorAction SilentlyContinue
        if ($rule) { Set-NetFirewallRule -Name $name -Enabled True -Direction Inbound -Action Allow -Profile Any -Protocol $proto -LocalPort $port -RemoteAddress $scope -ErrorAction Stop }
        else { New-NetFirewallRule -Name $name -DisplayName "MyRDP $proto $port" -Direction Inbound -Action Allow -Enabled True -Profile Any -Protocol $proto -LocalPort $port -RemoteAddress $scope -Service TermService -ErrorAction Stop | Out-Null }
    }
}
function Apply-RemoteAccess {
    Assert-Console
    if ($null -ne (Get-RegValue $policy 'fDenyTSConnections')) { throw '远程桌面开关由策略控制，请通过组策略修改。' }
    $v=$ui.RemoteAccess.SelectedItem.Tag
    if ($null -eq $v -or $v -notin @(0,1)) { throw '请选择开关状态。' }
    if ((Get-RegValue $ts 'fDenyTSConnections') -eq $v) { return }
    if (Confirm-Action "更改远程桌面开关？此操作不自动开放防火墙。关闭后将无法远程登录。") {
        $setting=Get-CimInstance -Namespace root/cimv2/TerminalServices -ClassName Win32_TerminalServiceSetting -ErrorAction Stop
        $result=Invoke-CimMethod -InputObject $setting -MethodName SetAllowTSConnections -Arguments @{AllowTSConnections=[uint32](1-$v);ModifyFirewallException=[uint32]0} -ErrorAction Stop
        if ($result.ReturnValue -ne 0) { throw "系统返回错误 $($result.ReturnValue)" }
        Read-AccessSettings; Check-Host; Update-Overview
    }
}
function Apply-ListenPort {
    Assert-Console
    $port=0
    if (-not [int]::TryParse($ui.ListenPort.Text,[ref]$port) -or $port -lt 1 -or $port -gt 65535) { throw '端口须为 1–65535。' }
    if ($port -eq (Get-RdpPort)) { return }
    if (@(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue).Count -or @(Get-NetUDPEndpoint -LocalPort $port -ErrorAction SilentlyContinue).Count) { throw '新端口已被占用。' }
    $scope=@(Get-AccessScope)
    if (Confirm-Action ("将 RDP 端口改为 $port，并为新端口创建 TCP/UDP 入站规则？"+$nl+"访问范围：$($scope -join ', ')"+$nl+'旧规则保留，不自动重启。重启后请使用新端口连接。')) {
        Set-ScopedRules $port $scope
        Set-RegValue "$stations\RDP-Tcp" 'PortNumber' $port
        Read-AccessSettings; $ui.Status.Text='新端口已配置，需重启后生效。'
    }
}
function Apply-FirewallScope {
    Assert-Console
    $scope=@(Get-AccessScope); $port=Get-RdpPort
    if (Confirm-Action ("为 RDP $port 设置 MyRDP 专用入站规则？范围：$($scope -join ', ')。其他已有允许规则不会被修改，实际范围可能更宽。")) { Set-ScopedRules $port $scope; Read-AccessSettings; Check-Host }
}
function Disable-BuiltinRules {
    Assert-Console
    if (Confirm-Action '禁用 Windows 内置 RDP TCP/UDP 入站规则？其他规则仍可能允许访问。') { Disable-NetFirewallRule -Name 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP' -ErrorAction Stop; Check-Host }
}
function Read-HostSessions {
    $out=& (Join-Path ([Environment]::SystemDirectory) 'quser.exe') 2>&1
    $ui.HostSessionList.Text=To-Report $out
}
function Change-HostSession([bool]$logoff) {
    $id=0
    if (-not [int]::TryParse($ui.HostSessionId.Text,[ref]$id) -or $id -le 0 -or $id -eq [Diagnostics.Process]::GetCurrentProcess().SessionId) { throw '请输入其他有效会话 ID，不能操作当前会话。' }
    $command=if ($logoff) {'logoff.exe'} else {'tsdiscon.exe'}
    $description=if ($logoff) {'注销（可能丢失未保存工作）'} else {'断开（保留会话）'}
    if (Confirm-Action "$description 会话 $id？请确认会话 ID 对应正确用户。") {
        & (Join-Path ([Environment]::SystemDirectory) $command) $id
        if ($LASTEXITCODE -ne 0) { throw "会话操作失败：$LASTEXITCODE" }; Read-HostSessions
    }
}
$script:PowerFields=[ordered]@{
    MonitorTimeout=@{Guid='3c0bc021-c8a8-4e07-a973-6b14cbcb2b7e';Argument='monitor-timeout-ac'}
    SleepTimeout=@{Guid='29f6c1db-86da-48c5-9fdb-f2b67b1f44da';Argument='standby-timeout-ac'}
    HibernateTimeout=@{Guid='9d7815a6-7ee4-497e-8888-515a05f02364';Argument='hibernate-timeout-ac'}
}
$script:PowerReadGuid=$null
function Run-PowerCfg([string[]]$arguments) {
    $output=& (Join-Path ([Environment]::SystemDirectory) 'powercfg.exe') @arguments 2>&1
    if ($LASTEXITCODE -ne 0) { throw ('电源设置失败：'+(To-Report $output)) }
    return $output
}
function Read-PowerSettings {
    $script:PowerReadGuid=$null
    $ui.ApplyPower.IsEnabled=$false
    $active=To-Report (Run-PowerCfg @('/getactivescheme'))
    if ($active -notmatch '([0-9a-fA-F-]{36})') { throw '无法读取当前电源计划。' }
    $guid=$Matches[1]
    $plans=@(, @('当前计划',$guid))
    foreach ($line in (Run-PowerCfg @('/list'))) {
        if ([string]$line -match '([0-9a-fA-F-]{36})\s+\((.*?)\)') { if ($Matches[1] -ne $guid) { $plans+=,@($Matches[2],$Matches[1]) } else { $plans[0][0]=$Matches[2] } }
    }
    Add-Options $ui.PowerPlan $plans; Select-Value $ui.PowerPlan $guid
    $data=@(Get-CimInstance -Namespace root/cimv2/power -ClassName Win32_PowerSettingDataIndex -ErrorAction Stop)
    foreach ($id in $script:PowerFields.Keys) {
        $field=$script:PowerFields[$id]
        $matches=@($data | Where-Object { $_.InstanceID -like "*$guid*AC*$($field.Guid)*" })
        Add-Options $ui[$id] @(, @('从不',0); , @('5 分钟',5); , @('10 分钟',10); , @('15 分钟',15); , @('30 分钟',30); , @('60 分钟',60); , @('120 分钟',120))
        $ui[$id].IsEnabled=($matches.Count -eq 1)
        if ($matches.Count -eq 1) { $minutes=[double]$matches[0].SettingIndex/60; Select-Value $ui[$id] $minutes }
        else { $ui[$id].Items.Clear(); $ui[$id].ToolTip='系统未提供该电源设置。' }
    }
    $script:PowerReadGuid=$guid; $ui.ApplyPower.IsEnabled=$true; $ui.PowerStatus.Text='已读取当前计划的接电设置。切换计划后请重新读取。'
}
function Apply-PowerSettings {
    if (-not $script:PowerReadGuid) { throw '请先读取电源计划。' }
    $active=To-Report (Run-PowerCfg @('/getactivescheme'))
    if ($active -notmatch [regex]::Escape($script:PowerReadGuid)) { throw '活动计划已变化，请重新读取。' }
    $selected=[string]$ui.PowerPlan.SelectedItem.Tag
    if ($selected -ne $script:PowerReadGuid) {
        if (Confirm-Action '切换电源计划？本次只切换计划，切换后重新读取接电参数。') { Run-PowerCfg @('/setactive',$selected) | Out-Null; Read-PowerSettings }; return
    }
    if (-not (Confirm-Action '应用当前电源计划的接电超时参数？不会修改电池设置。')) { return }
    foreach ($id in $script:PowerFields.Keys) {
        if (-not $ui[$id].IsEnabled -or -not $ui[$id].SelectedItem) { continue }
        $value=$ui[$id].SelectedItem.Tag
        if ($value -eq [math]::Floor($value)) { Run-PowerCfg @('/change',$script:PowerFields[$id].Argument,[string][int]$value) | Out-Null }
    }
    Read-PowerSettings
}
function Show-HostSection($section) {
    foreach ($g in $script:HostGroups) {
        $ui[('HostSection'+$g)].Visibility=if ($g -eq $section) {'Visible'} else {'Collapsed'}
        $button=$ui[('HostNav'+$g)]
        $button.Background=if ($g -eq $section) {'#1766D8'} else {'White'}
        $button.Foreground=if ($g -eq $section) {'White'} else {'#26364B'}
    }
    if ($section -eq 'Power' -and -not $script:PowerReadGuid) { try { Read-PowerSettings } catch { $ui.PowerStatus.Text='读取失败：'+$_.Exception.Message } }
}

$ui.HostNavGraphics.Add_Click({ Show-HostSection 'Graphics' })
$ui.HostNavConnection.Add_Click({ Show-HostSection 'Connection' })
$ui.HostNavSession.Add_Click({ Show-HostSection 'Session' })
$ui.HostNavResources.Add_Click({ Show-HostSection 'Resources' })
$ui.HostNavSecurity.Add_Click({ Show-HostSection 'Security' })
$ui.HostNavPower.Add_Click({ Show-HostSection 'Power' })
$ui.HostNavCheck.Add_Click({ Show-HostSection 'Check' })
$ui.DefaultGraphics.Add_Click({ Reset-Advanced 'Graphics' })
$ui.ReadGraphics.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Graphics' } })
$ui.ApplyGraphics.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Graphics' } })
$ui.DefaultConnection.Add_Click({ Reset-Advanced 'Connection' })
$ui.ReadConnection.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Connection' } })
$ui.ApplyConnection.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Connection' } })
$ui.DefaultSession.Add_Click({ Reset-Advanced 'Session' })
$ui.ReadSession.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Session' } })
$ui.ApplySession.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Session' } })
$ui.DefaultResources.Add_Click({ Reset-Advanced 'Resources' })
$ui.ReadResources.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Resources' } })
$ui.ApplyResources.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Resources' } })
$ui.DefaultSecurity.Add_Click({ Reset-Advanced 'Security' })
$ui.ReadSecurity.Add_Click({ Invoke-Ui '读取设置' { Read-Advanced 'Security' } })
$ui.ApplySecurity.Add_Click({ Invoke-Ui '应用设置' { Apply-Advanced 'Security' } })
$ui.ReadTransport.Add_Click({ Invoke-Ui '读取传输协议' { Select-Value $ui.Transport (Get-RegValue $policy 'SelectTransport') } })
$ui.ApplyTransport.Add_Click({ Invoke-Ui '应用传输协议' {
    $v=$ui.Transport.SelectedItem.Tag
    if ((Get-RegValue $policy 'SelectTransport') -ne $v -and (Confirm-Action '应用传输协议？重新连接或重启后生效。')) {
        Set-RegValue $policy 'SelectTransport' $v
        Select-Value $ui.Transport (Get-RegValue $policy 'SelectTransport')
        Update-Overview
    }
} })
$ui.ApplyRemoteAccess.Add_Click({ Invoke-Ui '远程桌面开关' { Apply-RemoteAccess } })
$ui.ApplyListenPort.Add_Click({ Invoke-Ui '修改端口' { Apply-ListenPort } })
$ui.ApplyFirewallScope.Add_Click({ Invoke-Ui '防火墙范围' { Apply-FirewallScope } })
$ui.DisableFirewall.Add_Click({ Invoke-Ui '禁用规则' { Disable-BuiltinRules } })
$ui.OpenServices.Add_Click({ Start-Process services.msc })
$ui.OpenRemoteUsers.Add_Click({ Start-Process 'ms-settings:remotedesktop' })
$ui.OpenDeviceManager.Add_Click({ Start-Process devmgmt.msc })
$ui.RefreshSessions.Add_Click({ Invoke-Ui '读取会话' { Read-HostSessions } })
$ui.DisconnectSession.Add_Click({ Invoke-Ui '断开会话' { Change-HostSession $false } })
$ui.LogoffSession.Add_Click({ Invoke-Ui '注销会话' { Change-HostSession $true } })
$ui.ReadPower.Add_Click({ Invoke-Ui '读取电源设置' { Read-PowerSettings } })
$ui.ApplyPower.Add_Click({ Invoke-Ui '应用电源设置' { Apply-PowerSettings } })

$ui.OverviewRefresh.Add_Click({ Invoke-Ui '刷新总览' { Update-Overview; Check-Host } })
$ui.OverviewToggle.Add_Click({ Switch-Report $ui.OverviewDetails $ui.OverviewSummary $ui.OverviewToggle })
$ui.HostToggle.Add_Click({ Switch-Report $ui.HostDetails $ui.HostReport $ui.HostToggle })
$ui.OverviewExport.Add_Click({ Invoke-Ui '导出配置报告' { Export-TextReport $ui.OverviewSummary 'RDP-Configuration' } })
$ui.HostExport.Add_Click({ Invoke-Ui '导出本机报告' { Export-TextReport $ui.HostReport 'RDP-Host' } })
$window.Add_SizeChanged({
    $height = $window.ActualHeight
    $ui.ClientReport.Height = [Math]::Max(245,[Math]::Min(800,$height - 500))
    $ui.SessionReport.Height = [Math]::Max(300,[Math]::Min(800,$height - 270))
    $ui.UpdateReport.Height = [Math]::Max(240,[Math]::Min(800,$height - 250))
})
$ui.OverviewHost.Add_Click({ $ui.MainTabs.SelectedIndex = 1 })
$ui.OverviewClient.Add_Click({ $ui.MainTabs.SelectedIndex = 2 })
$ui.OverviewNetwork.Add_Click({ $ui.MainTabs.SelectedIndex = 3 })
$ui.OverviewSession.Add_Click({ $ui.MainTabs.SelectedIndex = 4 })
function Initialize-Profile {
    Add-Options $ui.NetworkType @(, @('自动检测',7); , @('局域网 LAN（10 Mbps+）',6); , @('广域网 WAN（10 Mbps+，高延迟）',5); , @('高速宽带（2–10 Mbps）',4); , @('移动 / 卫星（2–16 Mbps，高延迟）',3); , @('低速宽带（256 Kbps–2 Mbps）',2); , @('拨号（56 Kbps）',1))
    Add-Options $ui.BandwidthMode @(, @('自动检测',1); , @('关闭自动检测',0))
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
    if ($address -notmatch '^[a-zA-Z0-9_.:\-\[\]]+$' -or $address.StartsWith('-')) { throw '请输入目标主机名或 IP，可附带端口。' }
    $multi = [int][bool]$ui.MultiMonitor.IsChecked
    $mode = [int]$ui.DisplayMode.SelectedItem.Tag
    $res = $ui.Resolution.SelectedItem.Tag
    $scale = $ui.ScaleMode.SelectedItem.Tag
    $connectionType = [int]$ui.NetworkType.SelectedItem.Tag
    $networkAuto = [int]($connectionType -eq 7)
    $bandwidthAuto = [int]$ui.BandwidthMode.SelectedItem.Tag
    $lines = @("full address:s:$address","screen mode id:i:$mode","use multimon:i:$multi","session bpp:i:$($ui.ColorDepth.SelectedItem.Tag)","smart sizing:i:$([int]($scale -eq 'smart'))","dynamic resolution:i:$([int]($scale -eq 'dynamic'))","connection type:i:$connectionType","networkautodetect:i:$networkAuto","bandwidthautodetect:i:$bandwidthAuto","bitmapcachepersistenable:i:$([int][bool]$ui.BitmapCache.IsChecked)","disable wallpaper:i:$([int](-not $ui.Wallpaper.IsChecked))","allow font smoothing:i:$([int][bool]$ui.FontSmooth.IsChecked)","disable menu anims:i:$([int](-not $ui.MenuAnim.IsChecked))")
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
$ui.PresetQuality.Add_Click({ Set-Preset 33; Select-Value $ui.Chroma 1 })
$ui.PresetLow.Add_Click({ Set-Preset 33; Select-Value $ui.Chroma 0 })
$ui.PresetTail.Add_Click({ Set-Preset 15; Select-Value $ui.Chroma $null })
$ui.Preset60.Add_Click({ Set-Preset 15 })
$ui.Preset120.Add_Click({ Set-Preset 8 })
$ui.Defaults.Add_Click({ foreach ($key in $hostFields.Keys) { Select-Value $ui[$key] $null }; $ui.Status.Text = '已选中系统默认，尚未写入。' })
$ui.ReloadHost.Add_Click({ Invoke-Ui '读取被控端设置' { Read-HostSettings; Read-AccessSettings; Check-Host } })
$ui.RefreshHost.Add_Click({ Invoke-Ui '本机检测' { Check-Host; Update-Overview } })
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
try { Initialize-Advanced; Show-HostSection 'Graphics' } catch { $ui.Status.Text='高级设置读取失败：'+$_.Exception.Message }
try { Refresh-RdpRecords } catch { }
try { Update-Overview } catch { $ui.OverviewChecked.Text = '读取失败，请刷新。'; $ui.OverviewSummary.Text = $_.Exception.Message }
try { Check-Host } catch { $ui.HostNotice.Text = '检查失败，请重新检查。'; $ui.HostReport.Text = $_.Exception.Message }
if (-not $ui.HostReport.Text) { $ui.HostReport.Text = '点击检查本机。' }
$ui.ClientReport.Text = '请选择测试 TCP、Tailscale 或读取客户端日志。请输入实际目标地址。'
$ui.SessionReport.Text = '请选择会话检测项目；导出会保存当前三个页面的诊断结果。'
[void]$window.ShowDialog()
