Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$background = [System.Drawing.Color]::FromArgb(24, 31, 45)
$sidebarColor = [System.Drawing.Color]::FromArgb(18, 24, 36)
$cardColor = [System.Drawing.Color]::FromArgb(34, 44, 62)
$textColor = [System.Drawing.Color]::FromArgb(239, 243, 250)
$mutedColor = [System.Drawing.Color]::FromArgb(157, 170, 190)
$form = New-Object System.Windows.Forms.Form
$form.Text = 'SimpleOS'
$form.StartPosition = 'CenterScreen'
$form.ClientSize = [System.Drawing.Size]::new(1050, 720)
$form.FormBorderStyle = 'FixedSingle'
$form.MaximizeBox = $false
$form.BackColor = $background
$form.ForeColor = $textColor
$form.Font = [System.Drawing.Font]::new('Segoe UI', 10)

$sidebar = New-Object System.Windows.Forms.Panel
$sidebar.Location = [System.Drawing.Point]::new(0, 0)
$sidebar.Size = [System.Drawing.Size]::new(215, 720)
$sidebar.BackColor = $sidebarColor
$form.Controls.Add($sidebar)

$brand = New-Object System.Windows.Forms.Label
$brand.Text = 'SimpleOS'
$brand.Location = [System.Drawing.Point]::new(25, 34)
$brand.Size = [System.Drawing.Size]::new(165, 42)
$brand.ForeColor = $textColor
$brand.Font = [System.Drawing.Font]::new('Segoe UI Semibold', 22)
$sidebar.Controls.Add($brand)

$tagline = New-Object System.Windows.Forms.Label
$tagline.Text = 'YOUR EVERYDAY DESKTOP'
$tagline.Location = [System.Drawing.Point]::new(27, 78)
$tagline.Size = [System.Drawing.Size]::new(175, 24)
$tagline.ForeColor = $mutedColor
$tagline.Font = [System.Drawing.Font]::new('Segoe UI', 8)
$sidebar.Controls.Add($tagline)

$online = New-Object System.Windows.Forms.Label
$online.Text = '[OK] SYSTEM READY'
$online.Location = [System.Drawing.Point]::new(27, 610)
$online.Size = [System.Drawing.Size]::new(165, 28)
$online.ForeColor = [System.Drawing.Color]::FromArgb(110, 220, 160)
$online.Font = [System.Drawing.Font]::new('Segoe UI Semibold', 9)
$sidebar.Controls.Add($online)

$sidebarNote = New-Object System.Windows.Forms.Label
$sidebarNote.Text = 'A simple, friendly desktop built with Windows tools.'
$sidebarNote.Location = [System.Drawing.Point]::new(27, 645)
$sidebarNote.Size = [System.Drawing.Size]::new(160, 45)
$sidebarNote.ForeColor = $mutedColor
$sidebarNote.Font = [System.Drawing.Font]::new('Segoe UI', 8)
$sidebar.Controls.Add($sidebarNote)

$main = New-Object System.Windows.Forms.Panel
$main.Location = [System.Drawing.Point]::new(215, 0)
$main.Size = [System.Drawing.Size]::new(835, 720)
$main.BackColor = $background
$form.Controls.Add($main)

$heading = New-Object System.Windows.Forms.Label
$heading.Text = 'Welcome to your desktop'
$heading.Location = [System.Drawing.Point]::new(30, 30)
$heading.Size = [System.Drawing.Size]::new(500, 42)
$heading.ForeColor = $textColor
$heading.Font = [System.Drawing.Font]::new('Segoe UI Semibold', 21)
$main.Controls.Add($heading)

$clock = New-Object System.Windows.Forms.Label
$clock.Location = [System.Drawing.Point]::new(530, 39)
$clock.Size = [System.Drawing.Size]::new(275, 28)
$clock.TextAlign = 'MiddleRight'
$clock.ForeColor = $mutedColor
$clock.Font = [System.Drawing.Font]::new('Segoe UI', 9)
$main.Controls.Add($clock)

$intro = New-Object System.Windows.Forms.Label
$intro.Text = 'Pick an app to get started. Your regular Windows apps open in their own windows.'
$intro.Location = [System.Drawing.Point]::new(32, 82)
$intro.Size = [System.Drawing.Size]::new(760, 28)
$intro.ForeColor = $mutedColor
$main.Controls.Add($intro)

function Invoke-App {
    param(
        [Parameter(Mandatory = $true)][string]$FilePath,
        [string]$Arguments
    )

    try {
        if ($Arguments) {
            Start-Process -FilePath $FilePath -ArgumentList $Arguments -ErrorAction Stop
        } else {
            Start-Process -FilePath $FilePath -ErrorAction Stop
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show(
            "Could not open $FilePath.`r`n$($_.Exception.Message)",
            'SimpleOS',
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Warning
        ) | Out-Null
    }
}

function New-LaunchButton {
    param(
        [System.Windows.Forms.Control]$Parent,
        [string]$Text,
        [int]$X,
        [int]$Y,
        [int]$Width,
        [int]$Height,
        [System.Drawing.Color]$Color,
        [scriptblock]$Action
    )

    $button = New-Object System.Windows.Forms.Button
    $button.Text = $Text
    $button.Location = [System.Drawing.Point]::new($X, $Y)
    $button.Size = [System.Drawing.Size]::new($Width, $Height)
    $button.BackColor = $Color
    $button.ForeColor = $textColor
    $button.Font = [System.Drawing.Font]::new('Segoe UI Semibold', 11)
    $button.TextAlign = 'MiddleLeft'
    $button.Padding = [System.Windows.Forms.Padding]::new(18, 0, 8, 0)
    $button.FlatStyle = 'Flat'
    $button.FlatAppearance.BorderSize = 0
    $button.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(
        [Math]::Min(255, $Color.R + 15),
        [Math]::Min(255, $Color.G + 15),
        [Math]::Min(255, $Color.B + 15)
    )
    $button.Cursor = [System.Windows.Forms.Cursors]::Hand
    $button.Add_Click($Action.GetNewClosure())
    $Parent.Controls.Add($button)
    return $button
}

New-LaunchButton $main '  FILES   |   Browse your folders' 30 130 355 128 $cardColor {
    Invoke-App 'explorer.exe' ('"{0}"' -f $env:USERPROFILE)
} | Out-Null
New-LaunchButton $main '  WEB   |   Open your browser' 405 130 355 128 ([System.Drawing.Color]::FromArgb(38, 57, 83)) {
    Invoke-App 'https://www.google.com'
} | Out-Null
New-LaunchButton $main '  NOTES   |   Write something down' 30 278 355 128 ([System.Drawing.Color]::FromArgb(55, 48, 77)) {
    Invoke-App 'notepad.exe'
} | Out-Null
New-LaunchButton $main '  CALCULATOR   |   Quick math' 405 278 355 128 ([System.Drawing.Color]::FromArgb(39, 67, 68)) {
    Invoke-App 'calc.exe'
} | Out-Null

$quickHeading = New-Object System.Windows.Forms.Label
$quickHeading.Text = 'QUICK ACCESS'
$quickHeading.Location = [System.Drawing.Point]::new(32, 435)
$quickHeading.Size = [System.Drawing.Size]::new(250, 25)
$quickHeading.ForeColor = $mutedColor
$quickHeading.Font = [System.Drawing.Font]::new('Segoe UI Semibold', 9)
$main.Controls.Add($quickHeading)

New-LaunchButton $main 'Downloads' 30 475 140 52 ([System.Drawing.Color]::FromArgb(43, 52, 69)) {
    $downloads = Join-Path $env:USERPROFILE 'Downloads'
    if (Test-Path $downloads) {
        Invoke-App 'explorer.exe' ('"{0}"' -f $downloads)
    } else {
        [System.Windows.Forms.MessageBox]::Show('Your Downloads folder was not found.', 'SimpleOS') | Out-Null
    }
} | Out-Null
New-LaunchButton $main 'Task Manager' 185 475 140 52 ([System.Drawing.Color]::FromArgb(43, 52, 69)) {
    Invoke-App 'taskmgr.exe'
} | Out-Null
New-LaunchButton $main 'Control Panel' 340 475 140 52 ([System.Drawing.Color]::FromArgb(43, 52, 69)) {
    Invoke-App 'control.exe'
} | Out-Null
New-LaunchButton $main 'Terminal' 495 475 140 52 ([System.Drawing.Color]::FromArgb(43, 52, 69)) {
    Invoke-App 'cmd.exe'
} | Out-Null
New-LaunchButton $main 'System Info' 650 475 140 52 ([System.Drawing.Color]::FromArgb(43, 52, 69)) {
    $details = "User: $env:USERNAME`r`nComputer: $env:COMPUTERNAME`r`nWindows: $([Environment]::OSVersion.VersionString)"
    [System.Windows.Forms.MessageBox]::Show($details, 'System Information') | Out-Null
} | Out-Null

$footer = New-Object System.Windows.Forms.Label
$footer.Text = 'SimpleOS runs on top of Windows. Closing this window will not shut down your PC.'
$footer.Location = [System.Drawing.Point]::new(32, 585)
$footer.Size = [System.Drawing.Size]::new(560, 28)
$footer.ForeColor = $mutedColor
$footer.Font = [System.Drawing.Font]::new('Segoe UI', 8)
$main.Controls.Add($footer)

$closeButton = New-Object System.Windows.Forms.Button
$closeButton.Text = 'CLOSE SIMPLEOS'
$closeButton.Location = [System.Drawing.Point]::new(630, 575)
$closeButton.Size = [System.Drawing.Size]::new(160, 44)
$closeButton.BackColor = [System.Drawing.Color]::FromArgb(155, 61, 72)
$closeButton.ForeColor = $textColor
$closeButton.Font = [System.Drawing.Font]::new('Segoe UI Semibold', 9)
$closeButton.FlatStyle = 'Flat'
$closeButton.FlatAppearance.BorderSize = 0
$closeButton.Cursor = [System.Windows.Forms.Cursors]::Hand
$closeButton.Add_Click({ $form.Close() }.GetNewClosure())
$main.Controls.Add($closeButton)

$clockTimer = New-Object System.Windows.Forms.Timer
$clockTimer.Interval = 1000
$clockTimer.Add_Tick({
    $clock.Text = Get-Date -Format 'dddd, MMM d  |  h:mm tt'
}.GetNewClosure())
$clock.Text = Get-Date -Format 'dddd, MMM d  |  h:mm tt'
$clockTimer.Start()
$form.Add_FormClosed({ $clockTimer.Stop() }.GetNewClosure())

[System.Windows.Forms.Application]::Run($form)
