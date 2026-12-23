Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Yonetici kontrolu
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

# Renk Paletleri
$script:themes = @{
  "Turkuaz" = @{
    Bg        = [System.Drawing.Color]::FromArgb(15, 23, 42)
    Header    = [System.Drawing.Color]::FromArgb(20, 30, 52)
    Card      = [System.Drawing.Color]::FromArgb(30, 41, 59)
    BtnBg     = [System.Drawing.Color]::FromArgb(38, 51, 72)
    BtnHover  = [System.Drawing.Color]::FromArgb(51, 68, 94)
    Accent    = [System.Drawing.Color]::FromArgb(45, 212, 191)
    Text      = [System.Drawing.Color]::FromArgb(241, 245, 249)
    SubText   = [System.Drawing.Color]::FromArgb(148, 163, 184)
    Border    = [System.Drawing.Color]::FromArgb(51, 65, 85)
    DangerBg  = [System.Drawing.Color]::FromArgb(127, 29, 29)
    DangerHov = [System.Drawing.Color]::FromArgb(153, 27, 27)
    LogBg     = [System.Drawing.Color]::FromArgb(10, 15, 28)
  }
  "Amber" = @{
    Bg        = [System.Drawing.Color]::FromArgb(24, 22, 20)
    Header    = [System.Drawing.Color]::FromArgb(34, 30, 27)
    Card      = [System.Drawing.Color]::FromArgb(44, 39, 35)
    BtnBg     = [System.Drawing.Color]::FromArgb(56, 49, 44)
    BtnHover  = [System.Drawing.Color]::FromArgb(72, 62, 55)
    Accent    = [System.Drawing.Color]::FromArgb(245, 176, 65)
    Text      = [System.Drawing.Color]::FromArgb(245, 240, 230)
    SubText   = [System.Drawing.Color]::FromArgb(168, 162, 158)
    Border    = [System.Drawing.Color]::FromArgb(75, 66, 58)
    DangerBg  = [System.Drawing.Color]::FromArgb(127, 29, 29)
    DangerHov = [System.Drawing.Color]::FromArgb(153, 27, 27)
    LogBg     = [System.Drawing.Color]::FromArgb(18, 16, 15)
  }
}
$script:currentThemeName = "Turkuaz"
$script:t = $script:themes[$script:currentThemeName]

# Dil Sozlugu (Anahtar tabanli - kayma yapmaz)
$diller = @{
  "Turkce" = @{
    Sub="Guncellemeler, disk, baslangic programlari ve PC sagligi tek yerde."
    Cat1="SISTEM & GUNCELLEME"; Cat2="TEMIZLIK & PERFORMANS"; Cat3="GUVENLIK & ARACLAR"
    ClearLog="Logu Temizle"; ThemeBtn="Tema: Turkuaz"
    pc_status="PC Durumu"; app_updates="Uygulama Guncellemeleri"; update_all="Hepsini Guncelle"
    win_update="Windows Update Ac"; drivers="Surucu Durumu"; bios="BIOS Bilgisi ve Guncelleme"
    clean_temp="Gecici Dosyalari Temizle"; disk_clean="Disk Temizligi Ac"; startup="Baslangic Programlari"
    bg_off="Arka Plan Uygulamalarini Kapat"; bg_on="Arka Plan Uygulamalarini Ac"; restore="Geri Yukleme Noktasi"
    quick_scan="Virus Tara (Hizli)"; full_scan="Tam Virus Taramasi"; win_sec="Windows Guvenligi Ac"
    taskmgr="Gorev Yoneticisi"; self_update="Uygulamayi Guncelle"; restart="PC'yi Yeniden Baslat"
  }
  "English" = @{
    Sub="Updates, disk, startup programs, and PC health in one place."
    Cat1="SYSTEM & UPDATES"; Cat2="CLEANUP & PERFORMANCE"; Cat3="SECURITY & TOOLS"
    ClearLog="Clear Log"; ThemeBtn="Theme: Turquoise"
    pc_status="PC Status"; app_updates="App Updates"; update_all="Update All"
    win_update="Open Windows Update"; drivers="Driver Status"; bios="BIOS Info and Update"
    clean_temp="Clean Temp Files"; disk_clean="Open Disk Cleanup"; startup="Startup Programs"
    bg_off="Disable Background Apps"; bg_on="Enable Background Apps"; restore="Restore Point"
    quick_scan="Quick Virus Scan"; full_scan="Full Virus Scan"; win_sec="Open Windows Security"
    taskmgr="Task Manager"; self_update="Update This App"; restart="Restart PC"
  }
  "Deutsch" = @{
    Sub="Updates, Datentrager, Autostart und PC-Zustand an einem Ort."
    Cat1="SYSTEM & UPDATES"; Cat2="BEREINIGUNG & LEISTUNG"; Cat3="SICHERHEIT & TOOLS"
    ClearLog="Log leeren"; ThemeBtn="Thema: Turkis"
    pc_status="PC-Status"; app_updates="App-Updates"; update_all="Alle aktualisieren"
    win_update="Windows Update offnen"; drivers="Treiberstatus"; bios="BIOS-Info und Update"
    clean_temp="Temp-Dateien loschen"; disk_clean="Datentragerbereinigung"; startup="Autostart-Programme"
    bg_off="Hintergrund-Apps aus"; bg_on="Hintergrund-Apps ein"; restore="Wiederherstellungspunkt"
    quick_scan="Viren schnell scannen"; full_scan="Vollstandiger Virenscan"; win_sec="Windows-Sicherheit"
    taskmgr="Task-Manager"; self_update="App aktualisieren"; restart="PC neu starten"
  }
  "Francais" = @{
    Sub="Mises a jour, disque, demarrage et sante du PC au meme endroit."
    Cat1="SYSTEME & MISES A JOUR"; Cat2="NETTOYAGE & PERFORMANCE"; Cat3="SECURITE & OUTILS"
    ClearLog="Effacer le journal"; ThemeBtn="Theme: Turquoise"
    pc_status="Etat du PC"; app_updates="Mises a jour"; update_all="Tout mettre a jour"
    win_update="Windows Update"; drivers="Pilotes"; bios="BIOS et Mise a jour"
    clean_temp="Nettoyer temporaires"; disk_clean="Nettoyage de disque"; startup="Programmes au demarrage"
    bg_off="Desactiver apps arriere-plan"; bg_on="Activer apps arriere-plan"; restore="Point de restauration"
    quick_scan="Analyse rapide"; full_scan="Analyse complete"; win_sec="Securite Windows"
    taskmgr="Gestionnaire des taches"; self_update="Mettre a jour l'app"; restart="Redemarrer le PC"
  }
  "Espanol" = @{
    Sub="Actualizaciones, disco, inicio y salud del PC en un solo lugar."
    Cat1="SISTEMA Y ACTUALIZACIONES"; Cat2="LIMPIEZA Y RENDIMIENTO"; Cat3="SEGURIDAD Y HERRAMIENTAS"
    ClearLog="Limpiar registro"; ThemeBtn="Tema: Turquesa"
    pc_status="Estado del PC"; app_updates="Actualizaciones"; update_all="Actualizar todo"
    win_update="Windows Update"; drivers="Controladores"; bios="BIOS y Actualizacion"
    clean_temp="Limpiar temporales"; disk_clean="Liberador de espacio"; startup="Programas de inicio"
    bg_off="Desactivar apps segundo plano"; bg_on="Activar apps segundo plano"; restore="Punto de restauracion"
    quick_scan="Analisis rapido"; full_scan="Analisis completo"; win_sec="Seguridad de Windows"
    taskmgr="Administrador de tareas"; self_update="Actualizar la app"; restart="Reiniciar PC"
  }
}

# Ana Pencere
$form = New-Object System.Windows.Forms.Form
$form.Text = "PC Bakim - Sakir"
$form.Size = New-Object System.Drawing.Size(1040, 790)
$form.MinimumSize = New-Object System.Drawing.Size(1040, 790)
$form.MaximumSize = New-Object System.Drawing.Size(1040, 790)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedSingle"
$form.MaximizeBox = $false
$form.BackColor = $script:t.Bg
$form.ForeColor = $script:t.Text
$form.Font = New-Object System.Drawing.Font("Segoe UI", 9.5)

# Ust Header Paneli
$header = New-Object System.Windows.Forms.Panel
$header.Location = New-Object System.Drawing.Point(0, 0)
$header.Size = New-Object System.Drawing.Size(1040, 86)
$header.BackColor = $script:t.Header
$form.Controls.Add($header)

$accentLine = New-Object System.Windows.Forms.Panel
$accentLine.Location = New-Object System.Drawing.Point(0, 84)
$accentLine.Size = New-Object System.Drawing.Size(1040, 2)
$accentLine.BackColor = $script:t.Accent
$header.Controls.Add($accentLine)

$title = New-Object System.Windows.Forms.Label
$title.Text = "PC BAKIM"
$title.Font = New-Object System.Drawing.Font("Segoe UI", 20, [System.Drawing.FontStyle]::Bold)
$title.ForeColor = $script:t.Accent
$title.Location = New-Object System.Drawing.Point(24, 14)
$title.AutoSize = $true
$header.Controls.Add($title)

$sub = New-Object System.Windows.Forms.Label
$sub.Text = $diller["Turkce"].Sub
$sub.Font = New-Object System.Drawing.Font("Segoe UI", 9.5)
$sub.ForeColor = $script:t.SubText
$sub.Location = New-Object System.Drawing.Point(26, 52)
$sub.AutoSize = $true
$header.Controls.Add($sub)

# Admin Rozeti
$adminBadge = New-Object System.Windows.Forms.Label
$adminBadge.Text = if ($isAdmin) { "  ADMIN  " } else { "  STANDART  " }
$adminBadge.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
$adminBadge.ForeColor = if ($isAdmin) { [System.Drawing.Color]::FromArgb(15, 23, 42) } else { [System.Drawing.Color]::White }
$adminBadge.BackColor = if ($isAdmin) { [System.Drawing.Color]::FromArgb(34, 197, 94) } else { [System.Drawing.Color]::FromArgb(180, 83, 9) }
$adminBadge.Location = New-Object System.Drawing.Point(180, 24)
$adminBadge.AutoSize = $true
$adminBadge.Padding = New-Object System.Windows.Forms.Padding(4, 2, 4, 2)
$header.Controls.Add($adminBadge)

# Dil Secici (ComboBox)
$langBox = New-Object System.Windows.Forms.ComboBox
$langBox.Location = New-Object System.Drawing.Point(730, 28)
$langBox.Size = New-Object System.Drawing.Size(120, 28)
$langBox.DropDownStyle = "DropDownList"
$langBox.FlatStyle = "Flat"
$langBox.BackColor = $script:t.Card
$langBox.ForeColor = $script:t.Text
[void]$langBox.Items.AddRange(@("Turkce", "English", "Deutsch", "Francais", "Espanol"))
$langBox.SelectedIndex = 0
$header.Controls.Add($langBox)

# Tema Degistir Butonu
$themeBtn = New-Object System.Windows.Forms.Button
$themeBtn.Text = "Tema: Turkuaz"
$themeBtn.Location = New-Object System.Drawing.Point(862, 26)
$themeBtn.Size = New-Object System.Drawing.Size(140, 30)
$themeBtn.FlatStyle = "Flat"
$themeBtn.FlatAppearance.BorderSize = 1
$themeBtn.FlatAppearance.BorderColor = $script:t.Accent
$themeBtn.BackColor = $script:t.Card
$themeBtn.ForeColor = $script:t.Accent
$themeBtn.Cursor = [System.Windows.Forms.Cursors]::Hand
$header.Controls.Add($themeBtn)

# Log Alani
$logHeader = New-Object System.Windows.Forms.Label
$logHeader.Text = "ISLEM GUNLUGU"
$logHeader.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
$logHeader.ForeColor = $script:t.SubText
$logHeader.Location = New-Object System.Drawing.Point(24, 526)
$logHeader.AutoSize = $true
$form.Controls.Add($logHeader)

$clearLogBtn = New-Object System.Windows.Forms.Button
$clearLogBtn.Text = "Logu Temizle"
$clearLogBtn.Location = New-Object System.Drawing.Point(900, 520)
$clearLogBtn.Size = New-Object System.Drawing.Size(102, 24)
$clearLogBtn.FlatStyle = "Flat"
$clearLogBtn.FlatAppearance.BorderSize = 1
$clearLogBtn.FlatAppearance.BorderColor = $script:t.Border
$clearLogBtn.BackColor = $script:t.Card
$clearLogBtn.ForeColor = $script:t.SubText
$clearLogBtn.Font = New-Object System.Drawing.Font("Segoe UI", 8.5)
$clearLogBtn.Cursor = [System.Windows.Forms.Cursors]::Hand
$clearLogBtn.Add_Click({ $log.Clear() })
$form.Controls.Add($clearLogBtn)

$log = New-Object System.Windows.Forms.TextBox
$log.Multiline = $true
$log.ScrollBars = "Vertical"
$log.ReadOnly = $true
$log.BorderStyle = "FixedSingle"
$log.Font = New-Object System.Drawing.Font("Consolas", 9.5)
$log.Location = New-Object System.Drawing.Point(24, 550)
$log.Size = New-Object System.Drawing.Size(978, 185)
$log.BackColor = $script:t.LogBg
$log.ForeColor = [System.Drawing.Color]::FromArgb(203, 213, 225)
$form.Controls.Add($log)

# Yardimci Fonksiyonlar
function Yaz($metin) {
  $log.AppendText("[$([DateTime]::Now.ToString('HH:mm:ss'))] $metin`r`n")
  $log.SelectionStart = $log.Text.Length
  $log.ScrollToCaret()
  [System.Windows.Forms.Application]::DoEvents()
}

function Onay($mesaj) {
  return [System.Windows.Forms.MessageBox]::Show($mesaj, "Onay", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question) -eq "Yes"
}

function Calistir($baslik, $komut) {
  Yaz ">>> $baslik basladi..."
  try {
    $cikti = & powershell -NoProfile -ExecutionPolicy Bypass -Command $komut 2>&1 | Out-String
    if ($cikti.Trim()) { Yaz $cikti.Trim() }
    Yaz "<<< $baslik tamamlandi."
  } catch { Yaz "Hata: $($_.Exception.Message)" }
}

# 3 Kategori Karti
$cardPanels = @()
$cardTitles = @()
$cardX = @(24, 356, 688)
$cardKeys = @("Cat1", "Cat2", "Cat3")

for ($i = 0; $i -lt 3; $i++) {
  $card = New-Object System.Windows.Forms.Panel
  $card.Location = New-Object System.Drawing.Point($cardX[$i], 106)
  $card.Size = New-Object System.Drawing.Size(314, 404)
  $card.BackColor = $script:t.Card
  $form.Controls.Add($card)
  $cardPanels += $card

  $cTitle = New-Object System.Windows.Forms.Label
  $cTitle.Text = $diller["Turkce"][$cardKeys[$i]]
  $cTitle.Tag = $cardKeys[$i]
  $cTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
  $cTitle.ForeColor = $script:t.Accent
  $cTitle.Location = New-Object System.Drawing.Point(16, 14)
  $cTitle.AutoSize = $true
  $card.Controls.Add($cTitle)
  $cardTitles += $cTitle
}

# Buton Tanimlari (Kategorilere Gore)
$buttonDefs = @(
  # Kart 0: Sistem & Guncelleme
  @{Card=0; Key="pc_status"; Style="Normal"; Action={
    Calistir "PC durumu" "Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,@{n='Bos RAM GB';e={[math]::Round(`$_.FreePhysicalMemory/1MB,1)}},@{n='Toplam RAM GB';e={[math]::Round(`$_.TotalVisibleMemorySize/1MB,1)}} | Format-List; Get-PSDrive -PSProvider FileSystem | Select-Object Name,@{n='Bos GB';e={[math]::Round(`$_.Free/1GB,1)}},@{n='Kullanilan GB';e={[math]::Round(`$_.Used/1GB,1)}} | Format-Table -AutoSize"
  }},
  @{Card=0; Key="app_updates"; Style="Normal"; Action={
    if (Get-Command winget -ErrorAction SilentlyContinue) { Calistir "Uygulama guncelleme kontrolu" "winget upgrade --include-unknown" }
    else { Yaz "winget bulunamadi. Microsoft Store'dan App Installer kurulmali." }
  }},
  @{Card=0; Key="update_all"; Style="Accent"; Action={
    if (Onay "Bulunan tum uygulama guncellemeleri kurulsun mu?") {
      Calistir "Tum uygulamalar guncelleniyor" "winget upgrade --all --include-unknown --accept-package-agreements --accept-source-agreements"
    }
  }},
  @{Card=0; Key="win_update"; Style="Normal"; Action={ Start-Process "ms-settings:windowsupdate"; Yaz "Windows Update ekrani acildi." }},
  @{Card=0; Key="drivers"; Style="Normal"; Action={
    Calistir "Surucu kontrolu" "Get-CimInstance Win32_PnPEntity | Where-Object {`$_.ConfigManagerErrorCode -ne 0} | Select-Object Name,ConfigManagerErrorCode | Format-Table -AutoSize; if (-not (Get-CimInstance Win32_PnPEntity | Where-Object {`$_.ConfigManagerErrorCode -ne 0})) {'Sorunlu surucu gorunmuyor.'}"
  }},
  @{Card=0; Key="bios"; Style="Normal"; Action={
    Calistir "BIOS bilgisi" "Get-CimInstance Win32_BIOS | Select-Object Manufacturer,SMBIOSBIOSVersion,ReleaseDate | Format-List; Get-CimInstance Win32_BaseBoard | Select-Object Manufacturer,Product | Format-List"
    $board = Get-CimInstance Win32_BaseBoard
    $uretici = $board.Manufacturer; $model = $board.Product
    Yaz "Anakart: $uretici $model"
    $url = $null
    if ($uretici -match "ASUS") { $url = "https://www.asus.com/support/download-center/" }
    elseif ($uretici -match "MSI|Micro-Star") { $url = "https://www.msi.com/support/download" }
    elseif ($uretici -match "Gigabyte") { $url = "https://www.gigabyte.com/Support" }
    elseif ($uretici -match "ASRock") { $url = "https://www.asrock.com/support/index.asp" }
    elseif ($uretici -match "Dell") { $url = "https://www.dell.com/support/home" }
    elseif ($uretici -match "HP|Hewlett") { $url = "https://support.hp.com/drivers" }
    elseif ($uretici -match "Lenovo") { $url = "https://pcsupport.lenovo.com" }
    if ($url -and (Onay "$uretici $model icin resmi destek sayfasi acilsin mi?")) {
      Start-Process $url; Yaz "Resmi destek sayfasi acildi. Model: $model"
    } elseif (-not $url) { Yaz "Uretici taninamadi: $uretici." }
  }},

  # Kart 1: Temizlik & Performans
  @{Card=1; Key="clean_temp"; Style="Normal"; Action={
    if (Onay "Gecici dosyalar silinsin mi? Acik programlar etkilenebilir.") {
      Calistir "Gecici dosya temizligi" "Remove-Item -Path `$env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue; Clear-RecycleBin -Force -ErrorAction SilentlyContinue; 'Temizlik tamamlandi.'"
    }
  }},
  @{Card=1; Key="disk_clean"; Style="Normal"; Action={ Start-Process cleanmgr; Yaz "Disk Temizligi acildi." }},
  @{Card=1; Key="startup"; Style="Normal"; Action={
    Calistir "Baslangic programlari" "Get-CimInstance Win32_StartupCommand | Select-Object Name,Command,Location | Format-Table -AutoSize"
  }},
  @{Card=1; Key="bg_off"; Style="Normal"; Action={
    if (Onay "Arka planda calisan uygulamalar kapatilsin mi? Bildirimler gecikebilir.") {
      Calistir "Arka plan uygulamalari kapatiliyor" "New-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' -Force | Out-Null; Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' -Name GlobalUserDisabled -Value 1; New-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' -Force | Out-Null; Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' -Name BackgroundAppGlobalToggle -Value 0; 'Arka plan uygulamalari kapatildi.'"
    }
  }},
  @{Card=1; Key="bg_on"; Style="Normal"; Action={
    if (Onay "Arka plan uygulamalari tekrar acilsin mi?") {
      Calistir "Arka plan uygulamalari aciliyor" "Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' -Name GlobalUserDisabled -Value 0 -ErrorAction SilentlyContinue; Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' -Name BackgroundAppGlobalToggle -Value 1 -ErrorAction SilentlyContinue; 'Arka plan uygulamalari acildi.'"
    }
  }},
  @{Card=1; Key="restore"; Style="Normal"; Action={
    if (Onay "Geri yukleme noktasi olusturulsun mu? Yonetici izni gerekebilir.") {
      Calistir "Geri yukleme noktasi" "Checkpoint-Computer -Description 'PC Bakim' -RestorePointType MODIFY_SETTINGS; 'Olusturuldu.'"
    }
  }},

  # Kart 2: Guvenlik & Araclar
  @{Card=2; Key="quick_scan"; Style="Normal"; Action={
    if (Onay "Windows Defender hizli tarama baslasin mi?") {
      Calistir "Virus taramasi" "Start-MpScan -ScanType QuickScan; Get-MpComputerStatus | Select-Object AntivirusEnabled,RealTimeProtectionEnabled,QuickScanEndTime | Format-List"
    }
  }},
  @{Card=2; Key="full_scan"; Style="Normal"; Action={
    if (Onay "Tam tarama uzun surebilir. Baslasin mi?") {
      Calistir "Tam virus taramasi" "Start-MpScan -ScanType FullScan; 'Tam tarama bitti.'"
    }
  }},
  @{Card=2; Key="win_sec"; Style="Normal"; Action={ Start-Process "windowsdefender:"; Yaz "Windows Guvenligi acildi." }},
  @{Card=2; Key="taskmgr"; Style="Normal"; Action={ Start-Process taskmgr; Yaz "Gorev Yoneticisi acildi." }},
  @{Card=2; Key="self_update"; Style="Normal"; Action={
    if (Onay "Uygulama GitHub'dan guncellensin mi?") {
      try {
        $url = "https://raw.githubusercontent.com/zyrox033/pc-bakim/main/PC-Bakim.ps1"
        $klasor = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
        $hedef = Join-Path $klasor "PC-Bakim-yeni.ps1"
        Invoke-WebRequest -Uri $url -OutFile $hedef -UseBasicParsing -Headers @{"Cache-Control"="no-cache"}
        if ((Get-Item $hedef).Length -gt 500) {
          Copy-Item $hedef (Join-Path $klasor "PC-Bakim.ps1") -Force
          Remove-Item $hedef -Force
          Yaz "Guncelleme tamam. Uygulamayi kapatip tekrar ac."
        } else { Yaz "Indirilen dosya gecersiz gorunuyor, islem iptal edildi." }
      } catch { Yaz "Guncelleme hatasi: $($_.Exception.Message)" }
    }
  }},
  @{Card=2; Key="restart"; Style="Danger"; Action={
    if (Onay "PC simdi yeniden baslatilsin mi? Acik islerini kaydet.") { Restart-Computer -Force }
  }}
)

# Butonlari Kartlara Yerlestir
$allButtons = @()
$cardRow = @(0, 0, 0)

foreach ($def in $buttonDefs) {
  $cIdx = $def.Card
  $row = $cardRow[$cIdx]
  $cardRow[$cIdx]++

  $btn = New-Object System.Windows.Forms.Button
  $btn.Text = $diller["Turkce"][$def.Key]
  $btn.Tag = $def
  $btn.Location = New-Object System.Drawing.Point(16, (48 + ($row * 56)))
  $btn.Size = New-Object System.Drawing.Size(282, 46)
  $btn.FlatStyle = "Flat"
  $btn.FlatAppearance.BorderSize = 1
  $btn.TextAlign = "MiddleLeft"
  $btn.Padding = New-Object System.Windows.Forms.Padding(12, 0, 0, 0)
  $btn.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::SemiBold)
  $btn.Cursor = [System.Windows.Forms.Cursors]::Hand
  $btn.Add_Click($def.Action)

  $btn.Add_MouseEnter({
    $st = $this.Tag.Style
    if ($st -eq "Danger") { $this.BackColor = $script:t.DangerHov }
    elseif ($st -eq "Accent") { $this.FlatAppearance.BorderColor = [System.Drawing.Color]::White }
    else { $this.BackColor = $script:t.BtnHover; $this.FlatAppearance.BorderColor = $script:t.Accent }
  })
  $btn.Add_MouseLeave({
    $st = $this.Tag.Style
    if ($st -eq "Danger") { $this.BackColor = $script:t.DangerBg }
    elseif ($st -eq "Accent") { $this.FlatAppearance.BorderColor = $script:t.Accent }
    else { $this.BackColor = $script:t.BtnBg; $this.FlatAppearance.BorderColor = $script:t.Border }
  })

  $cardPanels[$cIdx].Controls.Add($btn)
  $allButtons += $btn
}

# Tema Uygulama Fonksiyonu
function Apply-Theme {
  $t = $script:t
  $form.BackColor = $t.Bg
  $header.BackColor = $t.Header
  $accentLine.BackColor = $t.Accent
  $title.ForeColor = $t.Accent
  $sub.ForeColor = $t.SubText
  $langBox.BackColor = $t.Card
  $langBox.ForeColor = $t.Text
  $themeBtn.BackColor = $t.Card
  $themeBtn.ForeColor = $t.Accent
  $themeBtn.FlatAppearance.BorderColor = $t.Accent
  $themeBtn.Text = "Tema: $($script:currentThemeName)"
  $log.BackColor = $t.LogBg
  $clearLogBtn.BackColor = $t.Card
  $clearLogBtn.ForeColor = $t.SubText
  $clearLogBtn.FlatAppearance.BorderColor = $t.Border

  foreach ($p in $cardPanels) { $p.BackColor = $t.Card }
  foreach ($ct in $cardTitles) { $ct.ForeColor = $t.Accent }

  foreach ($btn in $allButtons) {
    $st = $btn.Tag.Style
    if ($st -eq "Danger") {
      $btn.BackColor = $t.DangerBg
      $btn.ForeColor = [System.Drawing.Color]::White
      $btn.FlatAppearance.BorderColor = $t.DangerHov
    } elseif ($st -eq "Accent") {
      $btn.BackColor = $t.Accent
      $btn.ForeColor = [System.Drawing.Color]::FromArgb(15, 23, 42)
      $btn.FlatAppearance.BorderColor = $t.Accent
    } else {
      $btn.BackColor = $t.BtnBg
      $btn.ForeColor = $t.Text
      $btn.FlatAppearance.BorderColor = $t.Border
    }
  }
}

# Tema Degistirme Olayi
$themeBtn.Add_Click({
  $script:currentThemeName = if ($script:currentThemeName -eq "Turkuaz") { "Amber" } else { "Turkuaz" }
  $script:t = $script:themes[$script:currentThemeName]
  Apply-Theme
  Yaz "Tema degistirildi: $($script:currentThemeName)"
})

# Dil Degistirme Olayi
$langBox.Add_SelectedIndexChanged({
  $secilen = $langBox.SelectedItem.ToString()
  $dict = $diller[$secilen]
  $sub.Text = $dict.Sub
  $clearLogBtn.Text = $dict.ClearLog
  foreach ($ct in $cardTitles) { $ct.Text = $dict[$ct.Tag] }
  foreach ($btn in $allButtons) { $btn.Text = $dict[$btn.Tag.Key] }
  Yaz "Dil degistirildi: $secilen"
})

Apply-Theme
Yaz "Hazir. Once PC Durumu ve Uygulama Guncellemeleri ile baslayabilirsin."
[void]$form.ShowDialog()