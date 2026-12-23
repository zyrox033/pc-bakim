Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$form = New-Object System.Windows.Forms.Form
$form.Text = "PC Bakim - Sakir"
$form.Size = New-Object System.Drawing.Size(980,760)
$form.StartPosition = "CenterScreen"
$form.BackColor = [System.Drawing.Color]::FromArgb(18,24,32)
$form.ForeColor = [System.Drawing.Color]::FromArgb(245,240,230)
$form.Font = New-Object System.Drawing.Font("Segoe UI",10)


$menu = New-Object System.Windows.Forms.MenuStrip
$menu.BackColor = [System.Drawing.Color]::FromArgb(18,24,32)
$menu.ForeColor = [System.Drawing.Color]::FromArgb(245,240,230)
$dosyaMenu = New-Object System.Windows.Forms.ToolStripMenuItem("Dosya")
$ayarMenu = New-Object System.Windows.Forms.ToolStripMenuItem("Ayarlar")
$dilMenu = New-Object System.Windows.Forms.ToolStripMenuItem("Dil")
$yardimMenu = New-Object System.Windows.Forms.ToolStripMenuItem("Yardim")
$menu.Items.AddRange(@($dosyaMenu,$ayarMenu,$dilMenu,$yardimMenu))
$form.MainMenuStrip = $menu
$form.Controls.Add($menu)

$diller = @{
  "Turkce" = @("PC Durumu","Uygulama Guncellemeleri","Hepsini Guncelle","Windows Update Ac","Surucu Durumu","Baslangic Programlari","Gecici Dosyalari Temizle","Disk Temizligi Ac","Geri Yukleme Noktasi","BIOS Bilgisi ve Guncelleme","Virus Tara","Arka Plan Uygulamalarini Kapat","Tam Virus Taramasi","Windows Guvenligi Ac","Gorev Yoneticisi","Uygulamayi Guncelle","Arka Plan Uygulamalarini Ac","PC'yi Yeniden Baslat")
  "English" = @("PC Status","App Updates","Update All","Open Windows Update","Driver Status","Startup Programs","Clean Temp Files","Open Disk Cleanup","Restore Point","BIOS Info and Update","Scan for Viruses","Disable Background Apps","Full Virus Scan","Open Windows Security","Task Manager","Update This App","Enable Background Apps","Restart PC")
  "Deutsch" = @("PC-Status","App-Updates","Alle aktualisieren","Windows Update offnen","Treiberstatus","Autostart-Programme","Temp-Dateien loschen","Datentragerbereinigung","Wiederherstellungspunkt","BIOS-Info und Update","Viren scannen","Hintergrund-Apps deaktivieren","Vollstandiger Virenscan","Windows-Sicherheit offnen","Task-Manager","App aktualisieren","Hintergrund-Apps aktivieren","PC neu starten")
  "Francais" = @("Etat du PC","Mises a jour","Tout mettre a jour","Windows Update","Pilotes","Demarrage","Nettoyer les fichiers temporaires","Nettoyage de disque","Point de restauration","BIOS","Analyse antivirus","Desactiver les applications en arriere-plan","Analyse complete","Securite Windows","Gestionnaire des taches","Mettre a jour l'application","Activer les applications en arriere-plan","Redemarrer le PC")
  "Espanol" = @("Estado del PC","Actualizaciones","Actualizar todo","Windows Update","Controladores","Programas de inicio","Limpiar temporales","Liberador de espacio","Punto de restauracion","BIOS","Buscar virus","Desactivar aplicaciones en segundo plano","Analisis completo","Seguridad de Windows","Administrador de tareas","Actualizar la aplicacion","Activar aplicaciones en segundo plano","Reiniciar PC")
}

$title = New-Object System.Windows.Forms.Label
$title.Text = "PC BAKIM"
$title.Font = New-Object System.Drawing.Font("Segoe UI",22,[System.Drawing.FontStyle]::Bold)
$title.ForeColor = [System.Drawing.Color]::FromArgb(64,224,208)
$title.Location = New-Object System.Drawing.Point(24,18)
$title.AutoSize = $true
$form.Controls.Add($title)

$sub = New-Object System.Windows.Forms.Label
$sub.Text = "Guncellemeler, disk, baslangic programlari ve PC sagligi tek yerde."
$sub.Location = New-Object System.Drawing.Point(26,58)
$sub.AutoSize = $true
$form.Controls.Add($sub)

$log = New-Object System.Windows.Forms.TextBox
$log.Multiline = $true
$log.ScrollBars = "Vertical"
$log.ReadOnly = $true
$log.Location = New-Object System.Drawing.Point(24,500)
$log.Size = New-Object System.Drawing.Size(916,200)
$log.BackColor = [System.Drawing.Color]::FromArgb(36,33,30)
$log.ForeColor = [System.Drawing.Color]::FromArgb(245,240,230)
$form.Controls.Add($log)

function Yaz($metin) {
  $log.AppendText("[$([DateTime]::Now.ToString('HH:mm:ss'))] $metin`r`n")
  $log.SelectionStart = $log.Text.Length
  $log.ScrollToCaret()
  [System.Windows.Forms.Application]::DoEvents()
}
function Onay($mesaj) {
  return [System.Windows.Forms.MessageBox]::Show($mesaj,"Onay",[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question) -eq "Yes"
}
function Calistir($baslik,$komut) {
  Yaz "$baslik basladi..."
  try {
    $cikti = & powershell -NoProfile -ExecutionPolicy Bypass -Command $komut 2>&1 | Out-String
    if ($cikti.Trim()) { Yaz $cikti.Trim() }
    Yaz "$baslik bitti."
  } catch { Yaz "Hata: $($_.Exception.Message)" }
}

$buttons = @(
  @{Text="PC Durumu"; X=24; Y=96; Action={
    Calistir "PC durumu" "Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,@{n='Bos RAM GB';e={[math]::Round(`$_.FreePhysicalMemory/1MB,1)}},@{n='Toplam RAM GB';e={[math]::Round(`$_.TotalVisibleMemorySize/1MB,1)}} | Format-List; Get-PSDrive -PSProvider FileSystem | Select-Object Name,@{n='Bos GB';e={[math]::Round(`$_.Free/1GB,1)}},@{n='Kullanilan GB';e={[math]::Round(`$_.Used/1GB,1)}} | Format-Table -AutoSize"
  }},
  @{Text="Uygulama Guncellemeleri"; X=340; Y=96; Action={
    if (Get-Command winget -ErrorAction SilentlyContinue) { Calistir "Uygulama guncelleme kontrolu" "winget upgrade --include-unknown" }
    else { Yaz "winget bulunamadi. Microsoft Store'dan App Installer kurulmali." }
  }},
  @{Text="Hepsini Guncelle"; X=656; Y=96; Action={
    if (Onay "Bulunan tum uygulama guncellemeleri kurulsun mu?") {
      Calistir "Tum uygulamalar guncelleniyor" "winget upgrade --all --include-unknown --accept-package-agreements --accept-source-agreements"
    }
  }},
  @{Text="Windows Update Ac"; X=24; Y=156; Action={ Start-Process "ms-settings:windowsupdate"; Yaz "Windows Update ekrani acildi." }},
  @{Text="Surucu Durumu"; X=340; Y=156; Action={
    Calistir "Surucu kontrolu" "Get-CimInstance Win32_PnPEntity | Where-Object {`$_.ConfigManagerErrorCode -ne 0} | Select-Object Name,ConfigManagerErrorCode | Format-Table -AutoSize; if (-not (Get-CimInstance Win32_PnPEntity | Where-Object {`$_.ConfigManagerErrorCode -ne 0})) {'Sorunlu surucu gorunmuyor.'}"
  }},
  @{Text="Baslangic Programlari"; X=656; Y=156; Action={
    Calistir "Baslangic programlari" "Get-CimInstance Win32_StartupCommand | Select-Object Name,Command,Location | Format-Table -AutoSize"
  }},
  @{Text="Gecici Dosyalari Temizle"; X=24; Y=216; Action={
    if (Onay "Gecici dosyalar silinsin mi? Acik programlar etkilenebilir.") {
      Calistir "Gecici dosya temizligi" "Remove-Item -Path `$env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue; Clear-RecycleBin -Force -ErrorAction SilentlyContinue; 'Temizlik tamamlandi.'"
    }
  }},
  @{Text="Disk Temizligi Ac"; X=340; Y=216; Action={ Start-Process cleanmgr; Yaz "Disk Temizligi acildi." }},
  @{Text="Geri Yukleme Noktasi"; X=656; Y=216; Action={
    if (Onay "Geri yukleme noktasi olusturulsun mu? Yonetici izni gerekebilir.") {
      Calistir "Geri yukleme noktasi" "Checkpoint-Computer -Description 'PC Bakim' -RestorePointType MODIFY_SETTINGS; 'Olusturuldu.'"
    }
  }},
  @{Text="BIOS Bilgisi ve Guncelleme"; X=24; Y=286; Action={
    Calistir "BIOS bilgisi" "Get-CimInstance Win32_BIOS | Select-Object Manufacturer,SMBIOSBIOSVersion,ReleaseDate | Format-List; Get-CimInstance Win32_BaseBoard | Select-Object Manufacturer,Product | Format-List"
    $board = Get-CimInstance Win32_BaseBoard
    $uretici = $board.Manufacturer
    $model = $board.Product
    Yaz "Anakart: $uretici $model"
    $url = $null
    if ($uretici -match "ASUS") { $url = "https://www.asus.com/support/download-center/" }
    elseif ($uretici -match "MSI|Micro-Star") { $url = "https://www.msi.com/support/download" }
    elseif ($uretici -match "Gigabyte") { $url = "https://www.gigabyte.com/Support" }
    elseif ($uretici -match "ASRock") { $url = "https://www.asrock.com/support/index.asp" }
    elseif ($uretici -match "Dell") { $url = "https://www.dell.com/support/home" }
    elseif ($uretici -match "HP|Hewlett") { $url = "https://support.hp.com/drivers" }
    elseif ($uretici -match "Lenovo") { $url = "https://pcsupport.lenovo.com" }
    if ($url -and (Onay "$uretici $model icin resmi destek sayfasi acilsin mi? Model adini orada aratip BIOS bolumunden indireceksin.")) {
      Start-Process $url
      Yaz "Resmi destek sayfasi acildi. Model: $model"
    } elseif (-not $url) {
      Yaz "Uretici taninamadi: $uretici. Modeli bana yaz, dogru sayfayi bulayim."
    }
  }},
  @{Text="Virus Tara"; X=340; Y=286; Action={
    if (Onay "Windows Defender hizli tarama baslasin mi?") {
      Calistir "Virus taramasi" "Start-MpScan -ScanType QuickScan; Get-MpComputerStatus | Select-Object AntivirusEnabled,RealTimeProtectionEnabled,QuickScanEndTime | Format-List"
    }
  }},
  @{Text="Arka Plan Uygulamalarini Kapat"; X=656; Y=286; Action={
    if (Onay "Arka planda calisan uygulamalar kapatilsin mi? Mesajlasma ve oyun uygulamalarinin bildirimleri gecikebilir.") {
      Calistir "Arka plan uygulamalari kapatiliyor" "New-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' -Force | Out-Null; Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' -Name GlobalUserDisabled -Value 1; New-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' -Force | Out-Null; Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' -Name BackgroundAppGlobalToggle -Value 0; 'Arka plan uygulamalari kapatildi. Degisiklik icin oturumu kapatip acman gerekebilir.'"
    }
  }},
  @{Text="Arka Plan Uygulamalarini Ac"; X=340; Y=426; Action={
    if (Onay "Arka plan uygulamalari tekrar acilsin mi?") {
      Calistir "Arka plan uygulamalari aciliyor" "Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications' -Name GlobalUserDisabled -Value 0 -ErrorAction SilentlyContinue; Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' -Name BackgroundAppGlobalToggle -Value 1 -ErrorAction SilentlyContinue; 'Arka plan uygulamalari acildi.'"
    }
  }},
  @{Text="Tam Virus Taramasi"; X=24; Y=356; Action={
    if (Onay "Tam tarama uzun surebilir. Baslasin mi?") {
      Calistir "Tam virus taramasi" "Start-MpScan -ScanType FullScan; 'Tam tarama bitti.'"
    }
  }},
  @{Text="Windows Guvenligi Ac"; X=340; Y=356; Action={ Start-Process "windowsdefender:"; Yaz "Windows Guvenligi acildi." }},
  @{Text="Gorev Yoneticisi"; X=656; Y=356; Action={ Start-Process taskmgr; Yaz "Gorev Yoneticisi acildi." }},
  @{Text="Uygulamayi Guncelle"; X=24; Y=426; Action={
    if (Onay "Uygulama GitHub'dan guncellensin mi?") {
      try {
        $url = "https://raw.githubusercontent.com/zyrox033/pc-bakim/main/PC-Bakim.ps1"
        $klasor = $PSScriptRoot
        if (-not $klasor) { $klasor = Split-Path -Parent $MyInvocation.MyCommand.Path }
        if (-not $klasor) { $klasor = (Get-Location).Path }
        $hedef = Join-Path $klasor "PC-Bakim-yeni.ps1"
        Invoke-WebRequest -Uri $url -OutFile $hedef -UseBasicParsing -Headers @{"Cache-Control"="no-cache"}
        Copy-Item $hedef (Join-Path $klasor "PC-Bakim.ps1") -Force
        Remove-Item $hedef -Force
        Yaz "Guncelleme tamam. Uygulamayi kapatip tekrar ac."
      } catch { Yaz "Guncelleme hatasi: $($_.Exception.Message)" }
    }
  }},
  @{Text="PC'yi Yeniden Baslat"; X=656; Y=426; Action={
    if (Onay "PC simdi yeniden baslatilsin mi? Acik islerini kaydet.") { Restart-Computer -Force }
  }}
)

foreach ($b in $buttons) {
  $btn = New-Object System.Windows.Forms.Button
  $btn.Text = $b.Text
  $btn.Location = New-Object System.Drawing.Point($b.X,$b.Y)
  $btn.Size = New-Object System.Drawing.Size(292,52)
  $btn.BackColor = [System.Drawing.Color]::FromArgb(64,224,208)
  $btn.ForeColor = [System.Drawing.Color]::FromArgb(18,24,32)
  $btn.FlatStyle = "Flat"
  $btn.Font = New-Object System.Drawing.Font("Segoe UI",10,[System.Drawing.FontStyle]::Bold)
  $btn.Add_Click($b.Action)
  $form.Controls.Add($btn)
}


foreach ($dilAdi in @("Turkce","English","Deutsch","Francais","Espanol")) {
  $item = New-Object System.Windows.Forms.ToolStripMenuItem($dilAdi)
  $item.Tag = $dilAdi
  $item.Add_Click({
    $secilen = $this.Tag
    $metinler = $diller[$secilen]
    for ($i=0; $i -lt $form.Controls.Count; $i++) {}
    $dugmeler = @($form.Controls | Where-Object { $_ -is [System.Windows.Forms.Button] })
    for ($i=0; $i -lt [Math]::Min($dugmeler.Count,$metinler.Count); $i++) { $dugmeler[$i].Text = $metinler[$i] }
    Yaz "Dil degisti: $secilen"
  })
  [void]$dilMenu.DropDownItems.Add($item)
}
$renkItem = New-Object System.Windows.Forms.ToolStripMenuItem("Renk: Turkuaz / Amber")
$renkItem.Add_Click({
  foreach ($c in $form.Controls) { if ($c -is [System.Windows.Forms.Button]) { $c.BackColor = [System.Drawing.Color]::FromArgb(245,176,65) } }
  Yaz "Renk degisti."
})
[void]$ayarMenu.DropDownItems.Add($renkItem)
$hakkindaItem = New-Object System.Windows.Forms.ToolStripMenuItem("Hakkinda")
$hakkindaItem.Add_Click({ [System.Windows.Forms.MessageBox]::Show("PC Bakim - Sakir`nGitHub: zyrox033/pc-bakim","Hakkinda") | Out-Null })
[void]$yardimMenu.DropDownItems.Add($hakkindaItem)
$cikisItem = New-Object System.Windows.Forms.ToolStripMenuItem("Cikis")
$cikisItem.Add_Click({ $form.Close() })
[void]$dosyaMenu.DropDownItems.Add($cikisItem)

Yaz "Hazir. Once PC Durumu ve Uygulama Guncellemeleri ile basla."
[void]$form.ShowDialog()
