#requires -Version 5.1
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase,System.Windows.Forms

$markup = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Title="WG2AWG Maker · Studio" Width="870" Height="577" MinWidth="690" MinHeight="480" WindowStartupLocation="CenterScreen" FontFamily="Segoe UI" FontSize="14" Background="{DynamicResource Canvas}" Foreground="{DynamicResource Ink}" UseLayoutRounding="True">
 <Window.Resources>
  <SolidColorBrush x:Key="Canvas" Color="#17181D"/><SolidColorBrush x:Key="Panel" Color="#212229"/><SolidColorBrush x:Key="Field" Color="#181A20"/><SolidColorBrush x:Key="Line" Color="#3E414A"/><SolidColorBrush x:Key="Ink" Color="#F3F0ED"/><SolidColorBrush x:Key="Muted" Color="#B5AFAD"/><SolidColorBrush x:Key="Accent" Color="#F0A587"/><SolidColorBrush x:Key="AccentInk" Color="#27150D"/><SolidColorBrush x:Key="Hover" Color="#333640"/>
  <Style TargetType="TextBlock"><Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="TextWrapping" Value="Wrap"/></Style>
  <Style x:Key="Label" TargetType="TextBlock" BasedOn="{StaticResource {x:Type TextBlock}}"><Setter Property="Foreground" Value="{DynamicResource Muted}"/><Setter Property="FontSize" Value="12"/><Setter Property="Margin" Value="0,0,0,5"/></Style>
  <Style x:Key="Input" TargetType="Control"><Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="Background" Value="{DynamicResource Field}"/><Setter Property="BorderBrush" Value="{DynamicResource Line}"/><Setter Property="BorderThickness" Value="1"/><Setter Property="Padding" Value="10,6"/><Setter Property="MinHeight" Value="35"/><Setter Property="FontFamily" Value="Segoe UI"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Control"><Border Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="7" Padding="{TemplateBinding Padding}"><ScrollViewer Name="PART_ContentHost" Focusable="False" VerticalAlignment="Center"/></Border></ControlTemplate></Setter.Value></Setter><Style.Triggers><Trigger Property="IsKeyboardFocused" Value="True"><Setter Property="BorderBrush" Value="{DynamicResource Accent}"/></Trigger></Style.Triggers></Style>
  <Style TargetType="TextBox" BasedOn="{StaticResource Input}"/><Style TargetType="PasswordBox" BasedOn="{StaticResource Input}"/>
  <Style TargetType="Button"><Setter Property="FontWeight" Value="SemiBold"/><Setter Property="Padding" Value="14,8"/><Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="Background" Value="{DynamicResource Field}"/><Setter Property="BorderBrush" Value="{DynamicResource Line}"/><Setter Property="BorderThickness" Value="1"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button"><Border Name="Shell" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="7" Padding="{TemplateBinding Padding}"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Shell" Property="Opacity" Value=".83"/></Trigger><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Shell" Property="BorderBrush" Value="{DynamicResource Accent}"/><Setter TargetName="Shell" Property="BorderThickness" Value="2"/></Trigger><Trigger Property="IsEnabled" Value="False"><Setter TargetName="Shell" Property="Opacity" Value=".48"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
  <Style x:Key="Card" TargetType="Border"><Setter Property="Padding" Value="20"/><Setter Property="CornerRadius" Value="12"/><Setter Property="Background" Value="{DynamicResource Panel}"/><Setter Property="BorderBrush" Value="{DynamicResource Line}"/><Setter Property="BorderThickness" Value="1"/></Style>
    <Style TargetType="Expander">
   <Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="FontSize" Value="13"/>
   <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Expander">
    <StackPanel>
     <ToggleButton IsChecked="{Binding IsExpanded,RelativeSource={RelativeSource TemplatedParent},Mode=TwoWay}" Foreground="{TemplateBinding Foreground}" HorizontalContentAlignment="Stretch">
      <ToggleButton.Template><ControlTemplate TargetType="ToggleButton"><Border Name="Area" CornerRadius="6" Padding="5,4" Background="Transparent" BorderBrush="Transparent" BorderThickness="1"><ContentPresenter/></Border><ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Area" Property="Background" Value="{DynamicResource Hover}"/></Trigger><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Area" Property="BorderBrush" Value="{DynamicResource Accent}"/></Trigger></ControlTemplate.Triggers></ControlTemplate></ToggleButton.Template>
      <StackPanel Orientation="Horizontal"><TextBlock Text="›" Foreground="{DynamicResource Accent}" FontWeight="SemiBold" FontSize="17" VerticalAlignment="Center" RenderTransformOrigin=".5,.5"><TextBlock.Style><Style TargetType="TextBlock" BasedOn="{StaticResource {x:Type TextBlock}}"><Style.Triggers><DataTrigger Binding="{Binding IsChecked, RelativeSource={RelativeSource AncestorType=ToggleButton}}" Value="True"><Setter Property="RenderTransform"><Setter.Value><RotateTransform Angle="90"/></Setter.Value></Setter></DataTrigger></Style.Triggers></Style></TextBlock.Style></TextBlock><ContentPresenter ContentSource="Header" VerticalAlignment="Center"/></StackPanel>
     </ToggleButton>
     <ContentPresenter Name="Drawer" Visibility="Collapsed"/>
    </StackPanel>
    <ControlTemplate.Triggers><Trigger Property="IsExpanded" Value="True"><Setter TargetName="Drawer" Property="Visibility" Value="Visible"/></Trigger></ControlTemplate.Triggers>
   </ControlTemplate></Setter.Value></Setter>
  </Style>
 </Window.Resources>
 <Grid Margin="28,22,28,18"><Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="*"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
  <DockPanel Margin="0,0,0,18">
   <Button Name="LanguageButton" DockPanel.Dock="Right" Content="EN" Margin="8,0,0,0" VerticalAlignment="Top" AutomationProperties.Name="{DynamicResource UiSwitchLanguage}"/><Button Name="AppearanceButton" DockPanel.Dock="Right" Content="{DynamicResource UiDark}" VerticalAlignment="Top" AutomationProperties.Name="{DynamicResource UiSwitchTheme}"/>
   <StackPanel><TextBlock Text="WG2AWG MAKER  /  STUDIO" FontSize="11" FontWeight="SemiBold" Foreground="{DynamicResource Accent}"/><TextBlock Text="{DynamicResource UiTitle}" FontSize="29" FontWeight="SemiBold" Margin="0,4,0,2"/><TextBlock Text="WireGuard → AmneziaWG" Foreground="{DynamicResource Muted}"/></StackPanel>
  </DockPanel>
  <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled" Padding="0,0,2,6">
   <ScrollViewer.Resources>
    <Style TargetType="ScrollBar">
     <Setter Property="Width" Value="10"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ScrollBar">
      <Track Name="PART_Track" IsDirectionReversed="True" Margin="2,0,1,0">
       <Track.DecreaseRepeatButton><RepeatButton Command="ScrollBar.PageUpCommand" Background="Transparent" BorderThickness="0" Opacity="0" Focusable="False"/></Track.DecreaseRepeatButton>
       <Track.Thumb><Thumb MinHeight="14" Background="{DynamicResource Line}"><Thumb.Template><ControlTemplate TargetType="Thumb"><Border Background="{TemplateBinding Background}" CornerRadius="3"/></ControlTemplate></Thumb.Template></Thumb></Track.Thumb>
       <Track.IncreaseRepeatButton><RepeatButton Command="ScrollBar.PageDownCommand" Background="Transparent" BorderThickness="0" Opacity="0" Focusable="False"/></Track.IncreaseRepeatButton>
      </Track>
     </ControlTemplate></Setter.Value></Setter>
    </Style>
   </ScrollViewer.Resources>
   <StackPanel>
    <Grid><Grid.ColumnDefinitions><ColumnDefinition Width="3*"/><ColumnDefinition Width="16"/><ColumnDefinition Width="2*"/></Grid.ColumnDefinitions>
    <Border Style="{StaticResource Card}"><StackPanel>
      <TextBlock Text="{DynamicResource UiFiles}" FontSize="11" FontWeight="SemiBold" Foreground="{DynamicResource Accent}"/>
      <TextBlock Text="{DynamicResource UiPickFiles}" FontSize="19" FontWeight="SemiBold" Margin="0,5,0,13"/>
      <TextBlock Text="{DynamicResource UiSource}" Style="{StaticResource Label}"/>
      <DockPanel><Button Name="SourceBrowse" Content="{DynamicResource UiChoose}" AutomationProperties.Name="{DynamicResource UiChooseSource}" DockPanel.Dock="Right" Margin="7,0,0,0"/><TextBox Name="SourcePath" ToolTip="{Binding Text, RelativeSource={RelativeSource Self}}" IsReadOnly="True" AutomationProperties.Name="{DynamicResource UiSource}"/></DockPanel>
      <TextBlock Text="{DynamicResource UiOutput}" Style="{StaticResource Label}" Margin="0,12,0,5"/>
      <DockPanel><Button Name="OutputBrowse" Content="{DynamicResource UiChoose}" AutomationProperties.Name="{DynamicResource UiChooseOutput}" DockPanel.Dock="Right" Margin="7,0,0,0"/><TextBox Name="OutputPath" ToolTip="{Binding Text, RelativeSource={RelativeSource Self}}" IsReadOnly="True" AutomationProperties.Name="Папка результата"/></DockPanel>
    </StackPanel></Border>
    <Border Grid.Column="2" Style="{StaticResource Card}"><StackPanel>
      <TextBlock Text="{DynamicResource UiKey}" FontSize="11" FontWeight="SemiBold" Foreground="{DynamicResource Accent}"/>
      <TextBlock Text="{DynamicResource UiPrivateKey}" FontSize="19" FontWeight="SemiBold" Margin="0,5,0,13"/>
      <TextBlock Text="{DynamicResource UiOneKey}" Style="{StaticResource Label}"/>
      <DockPanel>
       <Button Name="RevealKey" DockPanel.Dock="Right" Margin="7,0,0,0" Width="43" Padding="9,5" ToolTip="{DynamicResource UiReveal}" AutomationProperties.Name="{DynamicResource UiReveal}">
        <Grid Width="20" Height="20">
         <Path Data="M 1,10 Q 10,-1 19,10 Q 10,21 1,10 Z M 13,10 A 3,3 0 1 1 7,10 A 3,3 0 1 1 13,10" Stroke="{DynamicResource Ink}" StrokeThickness="1.5" StrokeLineJoin="Round"/>
         <Path Name="RevealSlash" Data="M 3,3 L 17,17" Stroke="{DynamicResource Accent}" StrokeThickness="2" StrokeStartLineCap="Round" StrokeEndLineCap="Round" Visibility="Collapsed"/>
        </Grid>
       </Button>
       <Grid>
        <PasswordBox Name="KeyField" AutomationProperties.Name="{DynamicResource UiPrivateKey}" PasswordChar="●"/>
        <TextBox Name="RevealedKey" AutomationProperties.Name="{DynamicResource UiRevealed}" IsReadOnly="True" Visibility="Collapsed"/>
       </Grid>
      </DockPanel>
      <TextBlock Text="{DynamicResource UiKeyHint}" Foreground="{DynamicResource Muted}" FontSize="12" Margin="0,10,0,0"/>
    </StackPanel></Border></Grid>
    <Border Style="{StaticResource Card}" Padding="15" Margin="0,14,0,0">
      <Expander Name="Advanced" Header="{DynamicResource UiAdvanced}">
       <StackPanel Margin="0,12,0,0">
        <DockPanel Margin="0,0,0,8"><Button Name="Randomize" Content="{DynamicResource UiRandomize}" DockPanel.Dock="Right" Margin="8,0,0,0"/><TextBlock Text="{DynamicResource UiAdvancedHint}" Foreground="{DynamicResource Muted}" VerticalAlignment="Center" FontSize="12"/></DockPanel>
        <UniformGrid Columns="4"><StackPanel Margin="0,0,10,8"><TextBlock Text="Jc" Style="{StaticResource Label}"/><TextBox Name="JcField" AutomationProperties.Name="Jc"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="Jmin" Style="{StaticResource Label}"/><TextBox Name="JminField" AutomationProperties.Name="Jmin"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="Jmax" Style="{StaticResource Label}"/><TextBox Name="JmaxField" AutomationProperties.Name="Jmax"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="MTU" Style="{StaticResource Label}"/><TextBox Name="MTUField" AutomationProperties.Name="MTU"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="H1" Style="{StaticResource Label}"/><TextBox Name="H1Field" AutomationProperties.Name="H1"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="H2" Style="{StaticResource Label}"/><TextBox Name="H2Field" AutomationProperties.Name="H2"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="H3" Style="{StaticResource Label}"/><TextBox Name="H3Field" AutomationProperties.Name="H3"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="H4" Style="{StaticResource Label}"/><TextBox Name="H4Field" AutomationProperties.Name="H4"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="S1" Style="{StaticResource Label}"/><TextBox Name="S1Field" AutomationProperties.Name="S1"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="S2" Style="{StaticResource Label}"/><TextBox Name="S2Field" AutomationProperties.Name="S2"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="S3" Style="{StaticResource Label}"/><TextBox Name="S3Field" AutomationProperties.Name="S3"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="S4" Style="{StaticResource Label}"/><TextBox Name="S4Field" AutomationProperties.Name="S4"/></StackPanel></UniformGrid>
        <UniformGrid Columns="2"><StackPanel Margin="0,0,10,8"><TextBlock Text="I1" Style="{StaticResource Label}"/><TextBox Name="I1Field" AutomationProperties.Name="I1"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="I2" Style="{StaticResource Label}"/><TextBox Name="I2Field" AutomationProperties.Name="I2"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="I3" Style="{StaticResource Label}"/><TextBox Name="I3Field" AutomationProperties.Name="I3"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="I4" Style="{StaticResource Label}"/><TextBox Name="I4Field" AutomationProperties.Name="I4"/></StackPanel><StackPanel Margin="0,0,10,8"><TextBlock Text="I5" Style="{StaticResource Label}"/><TextBox Name="I5Field" AutomationProperties.Name="I5"/></StackPanel></UniformGrid>
       </StackPanel>
      </Expander>
    </Border>
    <Border Name="ReportCard" Style="{StaticResource Card}" Padding="15" Margin="0,10,0,0" Visibility="Collapsed">
      <Expander Name="Details" Header="{DynamicResource UiJournal}"><TextBox Name="Journal" Margin="0,10,0,0" IsReadOnly="True" TextWrapping="Wrap" AcceptsReturn="True" MaxHeight="145" VerticalScrollBarVisibility="Auto"/></Expander>
    </Border>
   </StackPanel>
  </ScrollViewer>
  <Border Grid.Row="2" BorderBrush="{DynamicResource Line}" BorderThickness="0,1,0,0" Margin="0,10,0,0" Padding="0,12,0,0">
   <DockPanel><StackPanel DockPanel.Dock="Right" Orientation="Horizontal"><Button Name="OpenResult" Content="{DynamicResource UiOpen}" Margin="0,0,9,0"/><Button Name="ConvertButton" Content="{DynamicResource UiConvert}" Background="{DynamicResource Accent}" Foreground="{DynamicResource AccentInk}" BorderBrush="{DynamicResource Accent}" Padding="18,9"/></StackPanel><StackPanel VerticalAlignment="Center"><TextBlock Name="Status" Text="{DynamicResource UiInitial}" FontWeight="SemiBold" Margin="0,0,8,2"/><TextBlock Name="FileCount" Foreground="{DynamicResource Muted}" FontSize="12" Margin="0,0,8,0"/></StackPanel></DockPanel>
  </Border>
 </Grid>
</Window>
'@
$reader = [Xml.XmlNodeReader]::new([xml]$markup)
$window = [Windows.Markup.XamlReader]::Load($reader)
$reader.Close()
$parts = @{}
foreach ($name in 'LanguageButton','AppearanceButton','SourceBrowse','OutputBrowse','SourcePath','OutputPath','KeyField','RevealKey','RevealedKey','RevealSlash','Advanced','Randomize','ReportCard','Details','Journal','OpenResult','ConvertButton','Status','FileCount','JcField','JminField','JmaxField','MTUField','H1Field','H2Field','H3Field','H4Field','S1Field','S2Field','S3Field','S4Field','I1Field','I2Field','I3Field','I4Field','I5Field') {
    $parts[$name] = $window.FindName($name)
    if (!$parts[$name]) { throw "Missing UI element: $name" }
}
$parts.JcField.Text = '8'; $parts.JminField.Text = '129'; $parts.JmaxField.Text = '179'
$parts.MTUField.Text = '1420'
for ($i=1; $i -le 4; $i++) { $parts["H${i}Field"].Text = [string]$i }
$parts.I1Field.Text = '<b 0xce000000010897a297ecc34cd6dd000044d0ec2e2e1ea2991f467ace4222129b5a098823784694b4897b9986ae0b7280135fa85e196d9ad980b150122129ce2a9379531b0fd3e871ca5fdb883c369832f730e272d7b8b74f393f9f0fa43f11e510ecb2219a52984410c204cf875585340c62238e14ad04dff382f2c200e0ee22fe743b9c6b8b043121c5710ec289f471c91ee414fca8b8be8419ae8ce7ffc53837f6ade262891895f3f4cecd31bc93ac5599e18e4f01b472362b8056c3172b513051f8322d1062997ef4a383b01706598d08d48c221d30e74c7ce000cdad36b706b1bf9b0607c32ec4b3203a4ee21ab64df336212b9758280803fcab14933b0e7ee1e04a7becce3e2633f4852585c567894a5f9efe9706a151b615856647e8b7dba69ab357b3982f554549bef9256111b2d67afde0b496f16962d4957ff654232aa9e845b61463908309cfd9de0a6abf5f425f577d7e5f6440652aa8da5f73588e82e9470f3b21b27b28c649506ae1a7f5f15b876f56abc4615f49911549b9bb39dd804fde182bd2dcec0c33bad9b138ca07d4a4a1650a2c2686acea05727e2a78962a840ae428f55627516e73c83dd8893b02358e81b524b4d99fda6df52b3a8d7a5291326e7ac9d773c5b43b8444554ef5aea104a738ed650aa979674bbed38da58ac29d87c29d387d80b526065baeb073ce65f075ccb56e47533aef357dceaa8293a523c5f6f790be90e4731123d3c6152a70576e90b4ab5bc5ead01576c68ab633ff7d36dcde2a0b2c68897e1acfc4d6483aaaeb635dd63c96b2b6a7a2bfe042f6aed82e5363aa850aace12ee3b1a93f30d8ab9537df483152a5527faca21efc9981b304f11fc95336f5b9637b174c5a0659e2b22e159a9fed4b8e93047371175b1d6d9cc8ab745f3b2281537d1c75fb9451871864efa5d184c38c185fd203de206751b92620f7c369e031d2041e152040920ac2c5ab5340bfc9d0561176abf10a147287ea90758575ac6a9f5ac9f390d0d5b23ee12af583383d994e22c0cf42383834bcd3ada1b3825a0664d8f3fb678261d57601ddf94a8a68a7c273a18c08aa99c7ad8c6c42eab67718843597ec9930457359dfdfbce024afc2dcf9348579a57d8d3490b2fa99f278f1c37d87dad9b221acd575192ffae1784f8e60ec7cee4068b6b988f0433d96d6a1b1865f4e155e9fe020279f434f3bf1bd117b717b92f6cd1cc9bea7d45978bcc3f24bda631a36910110a6ec06da35f8966c9279d130347594f13e9e07514fa370754d1424c0a1545c5070ef9fb2acd14233e8a50bfc5978b5bdf8bc1714731f798d21e2004117c61f2989dd44f0cf027b27d4019e81ed4b5c31db347c4a3a4d85048d7093cf16753d7b0d15e078f5c7a5205dc2f87e330a1f716738dce1c6180e9d02869b5546f1c4d2748f8c90d9693cba4e0079297d22fd61402dea32ff0eb69ebd65a5d0b687d87e3a8b2c42b648aa723c7c7daf37abcc4bb85caea2ee8f55bec20e913b3324ab8f5c3304f820d42ad1b9f2ffc1a3af9927136b4419e1e579ab4c2ae3c776d293d397d575df181e6cae0a4ada5d67ecea171cca3288d57c7bbdaee3befe745fb7d634f70386d873b90c4d6c6596bb65af68f9e5121e67ebf0d89d3c909ceedfb32ce9575a7758ff080724e1ab5d5f43074ecb53a479af21ed03d7b6899c36631c0166f9d47e5e1d4528a5d3d3f744029c4b1c190cbfbad06f5f83f7ad0429fa9a2719c56ffe3783460e166de2d8>'

$base = (Get-Location).Path
$parts.SourcePath.Text = Join-Path $base 'STOCK-CFGs'
$parts.OutputPath.Text = Join-Path $base 'USER-CFGs\converted'
$themeFile = Join-Path (Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'wg2awg-maker') 'studio-theme.txt'
$langFile = Join-Path (Split-Path -Parent $themeFile) 'studio-language.txt'
$script:locale = if ([Globalization.CultureInfo]::CurrentUICulture.TwoLetterISOLanguageName -eq 'ru') { 'ru' } else { 'en' }
try {
    if ([IO.File]::Exists($langFile)) {
        $choice = [IO.File]::ReadAllText($langFile).Trim()
        if ($choice -in 'ru','en') { $script:locale = $choice }
    }
} catch {}
$words = @{
    ru = @{
        Title = 'Конвертер конфигураций'
        Files = '01  /  ФАЙЛЫ'
        PickFiles = 'Что конвертируем'
        Source = 'Исходная папка'
        Choose = 'Выбрать'
        ChooseSource = 'Выбрать исходную папку'
        Output = 'Папка для результата'
        ChooseOutput = 'Выбрать папку результата'
        Key = '02  /  КЛЮЧ'
        PrivateKey = 'Приватный ключ'
        OneKey = 'Один ключ на весь пакет'
        Reveal = 'Показать ключ'
        Hide = 'Скрыть ключ'
        Revealed = 'Приватный ключ (показан)'
        KeyHint = 'Ключ попадёт только в готовые конфиги. В настройках и журнале его нет.'
        Advanced = '  Дополнительные параметры'
        Randomize = 'Подобрать J'
        AdvancedHint = 'Автоподбор меняет только J. Остальные параметры оставляйте совместимыми с сервером.'
        Journal = '  Журнал последней операции'
        Open = 'Открыть папку'
        Convert = 'Конвертировать'
        Initial = 'Выберите исходную папку'
        SwitchTheme = 'Переключить оформление'
        Dark = 'Тема: тёмная'
        Warm = 'Тема: терракота'
        SwitchLanguage = 'Переключить на английский'
        NeedFiles = 'Выберите папку с файлами .conf'
        NeedOutput = 'Выберите отдельную папку для результата'
        NeedKey = 'Введите приватный ключ'
        Ready = 'Всё готово к конвертации'
        Count = 'Файлов .conf: {0}'
        FolderFailed = 'Не удалось создать папку результата'
        FolderHint = 'Проверьте выбранную папку и права записи.'
        Skipped = 'Пропущен (уже существует): {0}'
        Saved = 'Сохранён: {0}'
        Failed = 'Не удалось обработать: {0}'
        Done = 'Готово: {0} из {1}'
        Counts = 'Пропущено: {0}  ·  Ошибок: {1}'
    }
    en = @{
        Title = 'Config converter'
        Files = '01  /  FILES'
        PickFiles = 'Files to convert'
        Source = 'Source folder'
        Choose = 'Browse'
        ChooseSource = 'Browse source folder'
        Output = 'Output folder'
        ChooseOutput = 'Browse output folder'
        Key = '02  /  KEY'
        PrivateKey = 'Private key'
        OneKey = 'One key for the whole batch'
        Reveal = 'Show private key'
        Hide = 'Hide private key'
        Revealed = 'Private key (visible)'
        KeyHint = 'The key is written only to output configs, never to settings or logs.'
        Advanced = '  Advanced settings'
        Randomize = 'Randomize J'
        AdvancedHint = 'Randomizing changes only the J settings. Keep the others compatible with your server.'
        Journal = '  Last conversion log'
        Open = 'Open folder'
        Convert = 'Convert'
        Initial = 'Choose a source folder'
        SwitchTheme = 'Switch appearance'
        Dark = 'Theme: dark'
        Warm = 'Theme: terracotta'
        SwitchLanguage = 'Switch to Russian'
        NeedFiles = 'Choose a folder containing .conf files'
        NeedOutput = 'Choose a separate output folder'
        NeedKey = 'Enter the private key'
        Ready = 'Ready to convert'
        Count = '.conf files: {0}'
        FolderFailed = 'Could not create the output folder'
        FolderHint = 'Check the selected folder and write permissions.'
        Skipped = 'Skipped (already exists): {0}'
        Saved = 'Saved: {0}'
        Failed = 'Could not convert: {0}'
        Done = 'Converted: {0} of {1}'
        Counts = 'Skipped: {0}  ·  Errors: {1}'
    }
}
function T([string]$key) { $words[$script:locale][$key] }
$script:summary = $null
$journalEntries = [Collections.Generic.List[object]]::new()
function Draw-Report {
    if (!$script:summary) { return }
    if ($script:summary.FolderFailed) {
        $parts.Status.Text = T 'FolderFailed'
    } else {
        $parts.Status.Text = (T 'Done') -f $script:summary.Saved,$script:summary.Total
        if ($script:summary.Skipped -or $script:summary.Failed) {
            $parts.FileCount.Text = (T 'Counts') -f $script:summary.Skipped,$script:summary.Failed
        }
    }
    foreach ($entry in $journalEntries) {
        $line = T $entry.Kind
        if ($entry.Name) { $line = $line -f $entry.Name }
        $parts.Journal.AppendText($line + [Environment]::NewLine)
    }
}
function Update-RevealLabel {
    $label = if ($parts.RevealedKey.Visibility -eq 'Visible') { T 'Hide' } else { T 'Reveal' }
    $parts.RevealKey.ToolTip = $label
    [Windows.Automation.AutomationProperties]::SetName($parts.RevealKey, $label)
}
function Apply-Language {
    foreach ($id in $words[$script:locale].Keys) { $window.Resources["Ui$id"] = T $id }
    $window.Language = [Windows.Markup.XmlLanguage]::GetLanguage($(if ($script:locale -eq 'ru') { 'ru-RU' } else { 'en-US' }))
    $parts.LanguageButton.Content = if ($script:locale -eq 'ru') { 'EN' } else { 'RU' }
    $parts.LanguageButton.ToolTip = T 'SwitchLanguage'
    Update-RevealLabel
    Apply-Palette $script:activeTheme
    Update-Ready ($null -ne $script:summary)
    if ($script:summary) { $parts.Journal.Clear(); Draw-Report }
}
$dark = @{'Canvas'='#17181D';'Panel'='#212229';'Field'='#181A20';'Line'='#3E414A';'Ink'='#F3F0ED';'Muted'='#B5AFAD';'Accent'='#F0A587';'AccentInk'='#27150D';'Hover'='#333640'}
$warm = @{'Canvas'='#F7F2E9';'Panel'='#FFFCF6';'Field'='#FFFAF1';'Line'='#B6A498';'Ink'='#302822';'Muted'='#625247';'Accent'='#A64E32';'AccentInk'='#FFFDF9';'Hover'='#F2E8DA'}
$script:activeTheme = 'dark'
try { if ([IO.File]::Exists($themeFile) -and [IO.File]::ReadAllText($themeFile).Trim() -eq 'terracotta') { $script:activeTheme = 'terracotta' } } catch {}
function Apply-Palette([string]$name) {
    $palette = if ($name -eq 'terracotta') { $warm } else { $dark }
    foreach ($token in $palette.Keys) {
        $brush = [Windows.Media.SolidColorBrush]::new([Windows.Media.ColorConverter]::ConvertFromString($palette[$token]))
        $brush.Freeze()
        $window.Resources[$token] = $brush
    }
    $parts.AppearanceButton.Content = if ($name -eq 'terracotta') { T 'Warm' } else { T 'Dark' }
}
Apply-Palette $script:activeTheme
$parts.AppearanceButton.Add_Click({
    $next = if ($script:activeTheme -eq 'dark') { 'terracotta' } else { 'dark' }; $script:activeTheme = $next
    Apply-Palette $next
    try {
        [void][IO.Directory]::CreateDirectory((Split-Path -Parent $themeFile))
        [IO.File]::WriteAllText($themeFile,$next)
    } catch {}
})

function Pick-Folder([string]$current) {
    $dialog = [Windows.Forms.FolderBrowserDialog]::new()
    try {
        if ([IO.Directory]::Exists($current)) { $dialog.SelectedPath = $current }
        if ($dialog.ShowDialog() -eq [Windows.Forms.DialogResult]::OK) { return $dialog.SelectedPath }
    } finally { $dialog.Dispose() }
}
function Input-Files {
    if ([IO.Directory]::Exists($parts.SourcePath.Text)) {
        Get-ChildItem -LiteralPath $parts.SourcePath.Text -File -Filter '*.conf' -ErrorAction SilentlyContinue
    }
}
function Update-Ready([bool]$preserveStatus = $false) {
    $count = @(Input-Files).Count
    $hasKey = ![string]::IsNullOrWhiteSpace($parts.KeyField.Password)
    $hasOutput = ![string]::IsNullOrWhiteSpace($parts.OutputPath.Text)
    $same = $hasOutput -and ($parts.SourcePath.Text.TrimEnd('\') -ieq $parts.OutputPath.Text.TrimEnd('\'))
    $parts.ConvertButton.IsEnabled = $count -gt 0 -and $hasKey -and $hasOutput -and !$same
    $parts.OpenResult.IsEnabled = [IO.Directory]::Exists($parts.OutputPath.Text)
    $parts.FileCount.Text = (T 'Count') -f $count
    if (!$preserveStatus) {
        $script:summary = $null
        $parts.Status.Text = if ($count -eq 0) { T 'NeedFiles' } elseif (!$hasOutput -or $same) { T 'NeedOutput' } elseif (!$hasKey) { T 'NeedKey' } else { T 'Ready' }
    }
}
$parts.SourceBrowse.Add_Click({ $p = Pick-Folder $parts.SourcePath.Text; if ($p) { $parts.SourcePath.Text = $p; Update-Ready } })
$parts.OutputBrowse.Add_Click({ $p = Pick-Folder $parts.OutputPath.Text; if ($p) { $parts.OutputPath.Text = $p; Update-Ready } })
$parts.KeyField.Add_PasswordChanged({ Update-Ready })
$parts.RevealKey.Add_Click({
    $show = $parts.RevealedKey.Visibility -ne 'Visible'
    if ($show) {
        $parts.RevealedKey.Text = $parts.KeyField.Password
        $parts.KeyField.Visibility = 'Collapsed'
        $parts.RevealedKey.Visibility = 'Visible'
        $parts.RevealSlash.Visibility = 'Visible'
    } else {
        $parts.RevealedKey.Visibility = 'Collapsed'
        $parts.RevealedKey.Clear()
        $parts.KeyField.Visibility = 'Visible'
        $parts.RevealSlash.Visibility = 'Collapsed'
    }
    Update-RevealLabel
})
$window.Add_Activated({ Update-Ready ($null -ne $script:summary) })
$parts.OpenResult.Add_Click({ if ([IO.Directory]::Exists($parts.OutputPath.Text)) { Invoke-Item -LiteralPath $parts.OutputPath.Text } })
$parts.Randomize.Add_Click({
    $parts.JcField.Text = [string](Get-Random -Minimum 4 -Maximum 13)
    $parts.JminField.Text = [string](Get-Random -Minimum 8 -Maximum 25)
    $parts.JmaxField.Text = [string](Get-Random -Minimum 64 -Maximum 97)
})
$parts.ConvertButton.Add_Click({
    $files = @(Input-Files)
    if (!$parts.ConvertButton.IsEnabled -or !$files.Count) { Update-Ready; return }
    $outDir = $parts.OutputPath.Text
    $parts.ReportCard.Visibility = 'Visible'
    $parts.Journal.Clear()
    $journalEntries.Clear()
    $saved=0; $skipped=0; $failed=0
    try { [void][IO.Directory]::CreateDirectory($outDir) }
    catch {
        $script:summary = @{ FolderFailed = $true }
        $parts.Details.IsExpanded = $true
        $journalEntries.Add(@{Kind='FolderHint'})
        Draw-Report
        return
    }
    foreach ($file in $files) {
        $outPath = Join-Path $outDir $file.Name
        if ([IO.File]::Exists($outPath)) {
            $skipped++
            $journalEntries.Add(@{Kind='Skipped';Name=$file.Name})
            continue
        }
        try {
            $address = ''; $dns = ''; $peer = @()
            foreach ($line in (Get-Content -LiteralPath $file.FullName -ErrorAction Stop)) {
                $line = $line.Trim()
                if ($line -match '^Address') { $address = $line }
                elseif ($line -match '^DNS') { $dns = $line }
                elseif ($line -match '^\[Peer\]') { $peer += $line }
                elseif ($peer.Count -gt 0) { $peer += $line }
            }
            $new = @('[Interface]', ('PrivateKey = '+$parts.KeyField.Password))
            foreach ($k in 'Jc','Jmin','Jmax','H1','H2','H3','H4','S1','S2','S3','S4','I1','I2','I3','I4','I5','MTU') {
                $value = $parts["${k}Field"].Text
                if ($k -in 'Jc','Jmin','Jmax','H1','H2','H3','H4' -or $value) { $new += "$k = $value" }
            }
            if ($address) { $new += $address }
            if ($dns) { $new += $dns }
            $new += ''; $new += $peer
            $stream = [IO.File]::Open($outPath,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
            try {
                $writer = [IO.StreamWriter]::new($stream,[Text.UTF8Encoding]::new($false))
                try { foreach ($line in $new) { $writer.WriteLine($line) } } finally { $writer.Dispose() }
            } finally { $stream.Dispose() }
            $saved++
            $journalEntries.Add(@{Kind='Saved';Name=$file.Name})
        } catch {
            $failed++
            $journalEntries.Add(@{Kind='Failed';Name=$file.Name})
        }
    }
    $script:summary = @{Saved=$saved;Total=$files.Count;Skipped=$skipped;Failed=$failed}
    $parts.Details.IsExpanded = $failed -gt 0
    Update-Ready $true
    Draw-Report
})
$parts.LanguageButton.Add_Click({
    $script:locale = if ($script:locale -eq 'ru') { 'en' } else { 'ru' }
    Apply-Language
    try {
        [void][IO.Directory]::CreateDirectory((Split-Path -Parent $langFile))
        [IO.File]::WriteAllText($langFile,$script:locale)
    } catch {}
})
Apply-Language
[void]$window.ShowDialog()
