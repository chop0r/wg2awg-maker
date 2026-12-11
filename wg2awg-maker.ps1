[System.Console]::SetOut([System.IO.TextWriter]::Null)
[System.Console]::SetError([System.IO.TextWriter]::Null)

$ErrorActionPreference = "SilentlyContinue"
$ProgressPreference = "SilentlyContinue"

trap { continue }

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()

$form = New-Object System.Windows.Forms.Form
$form.Text = "WG → AmneziaWG Converter"
$form.Size = New-Object System.Drawing.Size(1000,650)
$form.StartPosition = "CenterScreen"

$base = Get-Location
$srcDir = Join-Path $base "STOCK-CFGs"
$userRoot = Join-Path $base "USER-CFGs"

if (!(Test-Path $srcDir)) { New-Item -ItemType Directory -Path $srcDir | Out-Null }
if (!(Test-Path $userRoot)) { New-Item -ItemType Directory -Path $userRoot | Out-Null }

# ===== MAIN =====
$main = New-Object System.Windows.Forms.TableLayoutPanel
$main.Dock = "Fill"
$main.RowCount = 7
$form.Controls.Add($main) | Out-Null

# ===== TOP =====
$top = New-Object System.Windows.Forms.TableLayoutPanel
$top.ColumnCount = 2
$top.Dock = "Top"
$top.AutoSize = $true

$top.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Absolute,120))) | Out-Null
$top.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,100))) | Out-Null

$lblKey = New-Object System.Windows.Forms.Label
$lblKey.Text = "PrivateKey"
$top.Controls.Add($lblKey,0,0) | Out-Null

$textKey = New-Object System.Windows.Forms.TextBox
$textKey.Dock = "Fill"
$top.Controls.Add($textKey,1,0) | Out-Null

$lblFolder = New-Object System.Windows.Forms.Label
$lblFolder.Text = "Output folder"
$top.Controls.Add($lblFolder,0,1) | Out-Null

$textFolder = New-Object System.Windows.Forms.TextBox
$textFolder.Dock = "Fill"
$top.Controls.Add($textFolder,1,1) | Out-Null

$main.Controls.Add($top) | Out-Null

# ===== GRID J H S =====
$grid = New-Object System.Windows.Forms.TableLayoutPanel
$grid.ColumnCount = 3
$grid.RowCount = 4
$grid.Dock = "Top"
$grid.AutoSize = $true
$grid.Padding = New-Object System.Windows.Forms.Padding(10)

$grid.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,33))) | Out-Null
$grid.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,33))) | Out-Null
$grid.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,34))) | Out-Null

function AddField($label,$default,$col,$row) {

    $panel = New-Object System.Windows.Forms.FlowLayoutPanel
    $panel.AutoSize = $true

    $lbl = New-Object System.Windows.Forms.Label
    $lbl.Text = $label
    $lbl.Width = 45

    $tb = New-Object System.Windows.Forms.TextBox
    $tb.Text = $default
    $tb.Width = 140

    $panel.Controls.Add($lbl) | Out-Null
    $panel.Controls.Add($tb) | Out-Null

    $grid.Controls.Add($panel,$col,$row) | Out-Null

    return $tb
}

# J
$jcBox   = AddField "Jc"   "8"   0 0
$jminBox = AddField "Jmin" "129" 0 1
$jmaxBox = AddField "Jmax" "179" 0 2

# Generate only client-local J values. H/S/I must not be changed here:
# these may depend on the protocol version and/or the matching server profile.
function New-JSettings {
    [pscustomobject]@{
        Jc   = Get-Random -Minimum 4 -Maximum 13
        Jmin = Get-Random -Minimum 8 -Maximum 25
        Jmax = Get-Random -Minimum 64 -Maximum 97
    }
}

$randomJ = New-Object System.Windows.Forms.Button
$randomJ.Text = "Randomize J values"
$randomJ.AccessibleDescription = "Fills Jc, Jmin and Jmax only. Does not change server-matched settings or write files."
$randomJ.AutoSize = $true
$randomJTip = New-Object System.Windows.Forms.ToolTip
$randomJTip.SetToolTip($randomJ, $randomJ.AccessibleDescription)
$grid.Controls.Add($randomJ, 0, 3) | Out-Null
$randomJ.Add_Click({
    $j = New-JSettings
    $jcBox.Text = [string]$j.Jc
    $jminBox.Text = [string]$j.Jmin
    $jmaxBox.Text = [string]$j.Jmax
})
$form.Add_Disposed({ $randomJTip.Dispose() })
# H
$h1Box = AddField "H1" "1" 1 0
$h2Box = AddField "H2" "2" 1 1
$h3Box = AddField "H3" "3" 1 2
$h4Box = AddField "H4" "4" 1 3

# S
$s1Box = AddField "S1" "" 2 0
$s2Box = AddField "S2" "" 2 1
$s3Box = AddField "S3" "" 2 2
$s4Box = AddField "S4" "" 2 3

$main.Controls.Add($grid) | Out-Null

# ===== I =====
$iPanel = New-Object System.Windows.Forms.TableLayoutPanel
$iPanel.ColumnCount = 2
$iPanel.Dock = "Top"
$iPanel.AutoSize = $true

$iPanel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Absolute,40))) | Out-Null
$iPanel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,100))) | Out-Null

$iBoxes = @()

for ($i=1; $i -le 5; $i++) {

    $lbl = New-Object System.Windows.Forms.Label
    $lbl.Text = "I$i"

    $tb = New-Object System.Windows.Forms.TextBox
    $tb.Dock = "Fill"

    if ($i -eq 1) { $tb.Text = "<b 0xce000000010897a297ecc34cd6dd000044d0ec2e2e1ea2991f467ace4222129b5a098823784694b4897b9986ae0b7280135fa85e196d9ad980b150122129ce2a9379531b0fd3e871ca5fdb883c369832f730e272d7b8b74f393f9f0fa43f11e510ecb2219a52984410c204cf875585340c62238e14ad04dff382f2c200e0ee22fe743b9c6b8b043121c5710ec289f471c91ee414fca8b8be8419ae8ce7ffc53837f6ade262891895f3f4cecd31bc93ac5599e18e4f01b472362b8056c3172b513051f8322d1062997ef4a383b01706598d08d48c221d30e74c7ce000cdad36b706b1bf9b0607c32ec4b3203a4ee21ab64df336212b9758280803fcab14933b0e7ee1e04a7becce3e2633f4852585c567894a5f9efe9706a151b615856647e8b7dba69ab357b3982f554549bef9256111b2d67afde0b496f16962d4957ff654232aa9e845b61463908309cfd9de0a6abf5f425f577d7e5f6440652aa8da5f73588e82e9470f3b21b27b28c649506ae1a7f5f15b876f56abc4615f49911549b9bb39dd804fde182bd2dcec0c33bad9b138ca07d4a4a1650a2c2686acea05727e2a78962a840ae428f55627516e73c83dd8893b02358e81b524b4d99fda6df52b3a8d7a5291326e7ac9d773c5b43b8444554ef5aea104a738ed650aa979674bbed38da58ac29d87c29d387d80b526065baeb073ce65f075ccb56e47533aef357dceaa8293a523c5f6f790be90e4731123d3c6152a70576e90b4ab5bc5ead01576c68ab633ff7d36dcde2a0b2c68897e1acfc4d6483aaaeb635dd63c96b2b6a7a2bfe042f6aed82e5363aa850aace12ee3b1a93f30d8ab9537df483152a5527faca21efc9981b304f11fc95336f5b9637b174c5a0659e2b22e159a9fed4b8e93047371175b1d6d9cc8ab745f3b2281537d1c75fb9451871864efa5d184c38c185fd203de206751b92620f7c369e031d2041e152040920ac2c5ab5340bfc9d0561176abf10a147287ea90758575ac6a9f5ac9f390d0d5b23ee12af583383d994e22c0cf42383834bcd3ada1b3825a0664d8f3fb678261d57601ddf94a8a68a7c273a18c08aa99c7ad8c6c42eab67718843597ec9930457359dfdfbce024afc2dcf9348579a57d8d3490b2fa99f278f1c37d87dad9b221acd575192ffae1784f8e60ec7cee4068b6b988f0433d96d6a1b1865f4e155e9fe020279f434f3bf1bd117b717b92f6cd1cc9bea7d45978bcc3f24bda631a36910110a6ec06da35f8966c9279d130347594f13e9e07514fa370754d1424c0a1545c5070ef9fb2acd14233e8a50bfc5978b5bdf8bc1714731f798d21e2004117c61f2989dd44f0cf027b27d4019e81ed4b5c31db347c4a3a4d85048d7093cf16753d7b0d15e078f5c7a5205dc2f87e330a1f716738dce1c6180e9d02869b5546f1c4d2748f8c90d9693cba4e0079297d22fd61402dea32ff0eb69ebd65a5d0b687d87e3a8b2c42b648aa723c7c7daf37abcc4bb85caea2ee8f55bec20e913b3324ab8f5c3304f820d42ad1b9f2ffc1a3af9927136b4419e1e579ab4c2ae3c776d293d397d575df181e6cae0a4ada5d67ecea171cca3288d57c7bbdaee3befe745fb7d634f70386d873b90c4d6c6596bb65af68f9e5121e67ebf0d89d3c909ceedfb32ce9575a7758ff080724e1ab5d5f43074ecb53a479af21ed03d7b6899c36631c0166f9d47e5e1d4528a5d3d3f744029c4b1c190cbfbad06f5f83f7ad0429fa9a2719c56ffe3783460e166de2d8>" }

    $iPanel.Controls.Add($lbl,0,$i-1) | Out-Null
    $iPanel.Controls.Add($tb,1,$i-1) | Out-Null

    $iBoxes += $tb
}

$main.Controls.Add($iPanel) | Out-Null

# ===== MTU =====
$mtuPanel = New-Object System.Windows.Forms.FlowLayoutPanel
$mtuPanel.Dock = "Top"

$lblMTU = New-Object System.Windows.Forms.Label
$lblMTU.Text = "MTU"
$mtuPanel.Controls.Add($lblMTU) | Out-Null

$mtuBox = New-Object System.Windows.Forms.TextBox
$mtuBox.Text = "1420"
$mtuBox.Width = 100
$mtuPanel.Controls.Add($mtuBox) | Out-Null

$main.Controls.Add($mtuPanel) | Out-Null

# ===== BUTTONS =====
$btnPanel = New-Object System.Windows.Forms.FlowLayoutPanel
$btnPanel.Dock = "Top"
$btnPanel.AutoSize = $true

$startBtn = New-Object System.Windows.Forms.Button
$startBtn.Text = "Start"
$startBtn.Width = 100
$btnPanel.Controls.Add($startBtn) | Out-Null

$openStock = New-Object System.Windows.Forms.Button
$openStock.Text = "Open STOCK"
$openStock.Width = 120
$btnPanel.Controls.Add($openStock) | Out-Null

$openUser = New-Object System.Windows.Forms.Button
$openUser.Text = "Open USER"
$openUser.Width = 120
$btnPanel.Controls.Add($openUser) | Out-Null

$status = New-Object System.Windows.Forms.Label
$status.AutoSize = $true
$btnPanel.Controls.Add($status) | Out-Null

$main.Controls.Add($btnPanel) | Out-Null

# ===== LOG =====
$logBox = New-Object System.Windows.Forms.TextBox
$logBox.Dock = "Fill"
$logBox.Multiline = $true
$logBox.ScrollBars = "Vertical"
$main.Controls.Add($logBox) | Out-Null

# The option changes only this window; conversion settings remain untouched.
$themeFile = Join-Path (Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'wg2awg-maker') 'theme.txt'
$themePicker = New-Object System.Windows.Forms.ComboBox
$themePicker.DropDownStyle = 'DropDownList'
$themePicker.AccessibleName = 'Appearance'
$themePicker.Width = 132
[void]$themePicker.Items.Add('System theme')
[void]$themePicker.Items.Add('Terracotta')
$btnPanel.Controls.Add($themePicker) | Out-Null

$themeDefaults = @{}
$themeUiFont = New-Object System.Drawing.Font('Segoe UI', 9)
$warmBg = [Drawing.ColorTranslator]::FromHtml('#F7F2E9')
$warmSurface = [Drawing.ColorTranslator]::FromHtml('#FFFCF6')
$warmText = [Drawing.ColorTranslator]::FromHtml('#302822')
$warmAccent = [Drawing.ColorTranslator]::FromHtml('#A64E32')

function Set-WindowTheme([System.Windows.Forms.Control]$control, [bool]$warm) {
    if (!$themeDefaults.ContainsKey($control)) {
        $state = @{ Back = $control.BackColor; Fore = $control.ForeColor; Font = $control.Font }
        if ($control -is [System.Windows.Forms.Button]) {
            $state.Visual = $control.UseVisualStyleBackColor
            $state.Flat = $control.FlatStyle
        }
        $themeDefaults[$control] = $state
    }
    $original = $themeDefaults[$control]
    if ($warm) {
        $control.Font = $themeUiFont
        $control.ForeColor = $warmText
        if ($control -is [System.Windows.Forms.TextBoxBase] -or $control -is [System.Windows.Forms.ComboBox]) {
            $control.BackColor = $warmSurface
        } elseif ($control -is [System.Windows.Forms.Button]) {
            $control.UseVisualStyleBackColor = $false
            $control.FlatStyle = 'Flat'
            if ($control -eq $startBtn) {
                $control.BackColor = $warmAccent
                $control.ForeColor = [Drawing.Color]::White
            } else {
                $control.BackColor = $warmSurface
            }
        } else {
            $control.BackColor = $warmBg
        }
    } else {
        $control.Font = $original.Font
        $control.ForeColor = $original.Fore
        $control.BackColor = $original.Back
        if ($control -is [System.Windows.Forms.Button]) {
            $control.FlatStyle = $original.Flat
            $control.UseVisualStyleBackColor = $original.Visual
        }
    }
    foreach ($child in $control.Controls) { Set-WindowTheme $child $warm }
}

$initialTheme = 0
try {
    if ([IO.File]::Exists($themeFile) -and [IO.File]::ReadAllText($themeFile).Trim() -eq 'terracotta') { $initialTheme = 1 }
} catch { }
$themePicker.SelectedIndex = $initialTheme
if ($initialTheme -eq 1) { Set-WindowTheme $form $true }

$themePicker.Add_SelectedIndexChanged({
    $warm = $themePicker.SelectedIndex -eq 1
    Set-WindowTheme $form $warm
    try {
        [void][IO.Directory]::CreateDirectory((Split-Path -Parent $themeFile))
        $tag = if ($warm) { 'terracotta' } else { 'system' }
        [IO.File]::WriteAllText($themeFile, $tag)
    } catch { }
})
$form.Add_Disposed({ $themeUiFont.Dispose() })
function Log($msg) {
    $logBox.AppendText("$msg`r`n") | Out-Null
}

# ===== ACTIONS =====
$openStock.Add_Click({ Invoke-Item $srcDir | Out-Null })
$openUser.Add_Click({ Invoke-Item $userRoot | Out-Null })

$startBtn.Add_Click({

    try {
        $outDir = Join-Path $userRoot $textFolder.Text
        if (!(Test-Path $outDir)) {
            New-Item -ItemType Directory -Path $outDir | Out-Null
        }

        $files = @(Get-ChildItem $srcDir -Filter *.conf)

        foreach ($file in $files) {

            Log "Processing: $($file.Name)"

            $content = Get-Content $file.FullName
            $address = ""
            $dns = ""
            $peer = @()

            foreach ($line in $content) {
                $line = $line.Trim()
                if ($line -match '^Address') { $address = $line }
                elseif ($line -match '^DNS') { $dns = $line }
                elseif ($line -match '^\[Peer\]') { $peer += $line }
                elseif ($peer.Count -gt 0) { $peer += $line }
            }

            $new = @()
            $new += "[Interface]"
            $new += "PrivateKey = $($textKey.Text)"

            $new += "Jc = $($jcBox.Text)"
            $new += "Jmin = $($jminBox.Text)"
            $new += "Jmax = $($jmaxBox.Text)"

            $new += "H1 = $($h1Box.Text)"
            $new += "H2 = $($h2Box.Text)"
            $new += "H3 = $($h3Box.Text)"
            $new += "H4 = $($h4Box.Text)"

            if ($s1Box.Text) { $new += "S1 = $($s1Box.Text)" }
            if ($s2Box.Text) { $new += "S2 = $($s2Box.Text)" }
            if ($s3Box.Text) { $new += "S3 = $($s3Box.Text)" }
            if ($s4Box.Text) { $new += "S4 = $($s4Box.Text)" }

            for ($i=0; $i -lt $iBoxes.Count; $i++) {
                if ($iBoxes[$i].Text) {
                    $new += "I$($i+1) = $($iBoxes[$i].Text)"
                }
            }

            if ($mtuBox.Text) { $new += "MTU = $($mtuBox.Text)" }

            if ($address) { $new += $address }
            if ($dns) { $new += $dns }

            $new += ""
            $new += $peer

            $outPath = Join-Path $outDir $file.Name
            [System.IO.File]::WriteAllLines($outPath, $new)

            Log "Saved: $($file.Name)"
        }

        $status.Text = "Done"
        Log "Finished"

    } catch {
        $status.Text = "Error"
        Log $_.Exception.Message
    }
})

[System.Windows.Forms.Application]::Run($form)