<#
.SYNOPSIS
    Hue Sound Express - Tu dong cap nhat file Excel tong (hue-sound-express-master-catalog.xlsx)
    tu data\vinyl_lp_enriched.csv bang PowerShell thuan (khong can Microsoft Excel / Python).
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\xuat-excel-master.ps1
#>
param(
    [string]$VinylCsv = "data\vinyl_lp_enriched.csv",
    [string]$OutXlsx  = "hue-sound-express-master-catalog.xlsx"
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Escape-Xml {
    param([string]$Text)
    if ([string]::IsNullOrEmpty($Text)) { return "" }
    # Remove invalid XML 1.0 control chars
    $clean = [regex]::Replace($Text, '[\x00-\x08\x0B\x0C\x0E-\x1F]', '')
    return [System.Security.SecurityElement]::Escape($clean)
}

function Get-GenreVi {
    param([string]$Code)
    switch ($Code) {
        "love_songs_1954_1975"      { return "Tình khúc 1954–1975" }
        "bolero_golden_oldies"      { return "Nhạc Việt / Bolero" }
        "vietnamese_pop_modern"     { return "Nhạc Việt trẻ" }
        "vietnamese_folk_patriotic" { return "Dân ca & Cách mạng" }
        "instrumental"              { return "Instrument" }
        "jazz_vocal"                { return "Jazz & Vocal" }
        "audiophile_reference"      { return "Audiophile & Khác" }
        "rock_metal"                { return "Rock & Metal" }
        "pop_disco"                 { return "Pop & Disco" }
        "classic_soundtrack"        { return "Classic & Soundtrack" }
        default                     { return "Audiophile & Khác" }
    }
}

function Get-CondVi {
    param([string]$Code)
    switch ($Code) {
        "mint_sealed"    { return "M (New seal)" }
        "near_mint"      { return "NM" }
        "very_good_plus" { return "VG+" }
        "very_good"      { return "VG" }
        "good_plus"      { return "G+" }
        "good"           { return "G" }
        "fair"           { return "F" }
        "poor"           { return "P" }
        default          { return "M (New seal)" }
    }
}

function Get-StatusVi {
    param([string]$Code, [int]$Price)
    $v = ([string]$Code).Trim()
    if ($v -match '(?i)(pre[-_ ]?order|đặt trước)') { return "Pre-order" }
    if ($Price -le 0 -or $v -match '(?i)(out_of_stock|hết hàng|sắp có)') { return "Hết hàng" }
    return "Còn hàng"
}

function Get-ColLetter {
    param([int]$ColIndex)
    $dividend = $ColIndex
    $colName = ""
    while ($dividend -gt 0) {
        $mod = ($dividend - 1) % 26
        $colName = [char](65 + $mod) + $colName
        $dividend = [int](($dividend - $mod) / 26)
    }
    return $colName
}

$rows = @(Import-Csv -Path $VinylCsv -Encoding UTF8)
Write-Host "Dang doc $($rows.Count) tua dia than tu $VinylCsv..."

# Shared string table helper
$ssDict = New-Object 'System.Collections.Generic.Dictionary[string,int]'
$ssList = New-Object System.Collections.ArrayList
function Add-SharedStr([string]$s) {
    if ($null -eq $s) { $s = "" }
    if ($ssDict.ContainsKey($s)) { return $ssDict[$s] }
    $idx = $ssList.Count
    [void]$ssList.Add($s)
    $ssDict[$s] = $idx
    return $idx
}

# Pre-compute stats per genre group for Sheet 1 (Tong_Quan)
$genreOrder = @(
    "Tình khúc 1954–1975",
    "Nhạc Việt / Bolero",
    "Nhạc Việt trẻ",
    "Dân ca & Cách mạng",
    "Instrument",
    "Jazz & Vocal",
    "Audiophile & Khác",
    "Rock & Metal",
    "Pop & Disco",
    "Classic & Soundtrack"
)

$enriched = New-Object System.Collections.ArrayList
foreach ($r in $rows) {
    $price = 0
    [void][int]::TryParse(([string]$r.list_price -replace '[^0-9]', ''), [ref]$price)
    $grp = Get-GenreVi ([string]$r.genre)
    $stVi = Get-StatusVi ([string]$r.status) $price
    $condVi = Get-CondVi ([string]$r.edition)
    $qEnc = [Uri]::EscapeDataString("$($r.artist) $($r.title) vinyl")
    [void]$enriched.Add([PSCustomObject]@{
        sku         = [string]$r.sku
        group       = $grp
        genre_code  = [string]$r.genre
        artist      = [string]$r.artist
        title       = [string]$r.title
        label       = [string]$r.label
        format      = [string]$r.format
        vinyl_color = [string]$r.vinyl_color
        year        = [string]$r.year
        cond        = $condVi
        price       = $price
        status      = $stVi
        desc        = [string]$r.description
        img_file    = if ($r.slug) { "$($r.slug).jpg" } else { "$($r.sku).jpg" }
        aud_file    = if ($r.slug) { "$($r.slug).mp3" } else { "$($r.sku).mp3" }
        cover_url   = [string]$r.cover_url
        audio_url   = [string]$r.audio_url
        search_img  = "https://www.discogs.com/search/?q=$qEnc&type=release"
        search_aud  = "https://www.youtube.com/results?search_query=$qEnc"
    })
}

# Build Sheet 1 (Tong_Quan) XML
$sb1 = New-Object System.Text.StringBuilder
[void]$sb1.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
[void]$sb1.Append('<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">')
[void]$sb1.Append('<sheetViews><sheetView showGridLines="1" zoomScale="100" workbookViewId="0"><selection activeCell="A1" sqref="A1"/></sheetView></sheetViews>')
[void]$sb1.Append('<sheetFormatPr baseColWidth="8" defaultRowHeight="16"/>')
[void]$sb1.Append('<cols><col customWidth="1" min="2" max="2" width="28"/><col customWidth="1" min="3" max="6" width="18"/><col customWidth="1" min="7" max="7" width="22"/></cols>')
[void]$sb1.Append('<sheetData>')

$sTitle = Add-SharedStr "HUE SOUND EXPRESS – MASTER VINYL CATALOG & B2A DATA"
$nowStr = (Get-Date).ToString("dd/MM/yyyy HH:mm")
$sSub   = Add-SharedStr "Cập nhật: $nowStr | Hotline/Zalo: 09323.13918 | Website: huesoundexpress.github.io | Slogan: Where Sound Finds Its Color"
[void]$sb1.Append("<row r=`"2`" ht=`"22`"><c r=`"B2`" s=`"1`" t=`"s`"><v>$sTitle</v></c></row>")
[void]$sb1.Append("<row r=`"3`"><c r=`"B3`" s=`"2`" t=`"s`"><v>$sSub</v></c></row>")

$h1 = @(
    @{ col="B"; txt="Nhóm Lọc Thể Loại" },
    @{ col="C"; txt="Tổng Số Tựa Đĩa" },
    @{ col="D"; txt="Còn Hàng" },
    @{ col="E"; txt="Pre-order" },
    @{ col="F"; txt="Hết Hàng" },
    @{ col="G"; txt="Giá TB Niêm Yết (VNĐ)" }
)
[void]$sb1.Append('<row r="5" ht="20">')
foreach ($h in $h1) {
    $si = Add-SharedStr $h.txt
    [void]$sb1.Append("<c r=`"$($h.col)5`" s=`"3`" t=`"s`"><v>$si</v></c>")
}
[void]$sb1.Append('</row>')

$rowNum = 6
foreach ($gName in $genreOrder) {
    $gItems = @($enriched | Where-Object { $_.group -eq $gName })
    $cntAll = $gItems.Count
    $cntIn  = @($gItems | Where-Object { $_.status -eq "Còn hàng" }).Count
    $cntPre = @($gItems | Where-Object { $_.status -eq "Pre-order" }).Count
    $cntOut = @($gItems | Where-Object { $_.status -eq "Hết hàng" }).Count
    $priced = @($gItems | Where-Object { $_.price -gt 0 })
    $avgVal = if ($priced.Count -gt 0) { [Math]::Round(($priced | Measure-Object -Property price -Average).Average, 0) } else { 0 }

    $stTxt = if (($rowNum % 2) -eq 0) { "4" } else { "6" }
    $stCur = if (($rowNum % 2) -eq 0) { "5" } else { "7" }
    $siG = Add-SharedStr $gName
    [void]$sb1.Append("<row r=`"$rowNum`">")
    [void]$sb1.Append("<c r=`"B$rowNum`" s=`"$stTxt`" t=`"s`"><v>$siG</v></c>")
    [void]$sb1.Append("<c r=`"C$rowNum`" s=`"$stTxt`"><f>COUNTIF(Danh_Muc_Dia!C:C,B$rowNum)</f><v>$cntAll</v></c>")
    [void]$sb1.Append("<c r=`"D$rowNum`" s=`"$stTxt`"><f>COUNTIFS(Danh_Muc_Dia!C:C,B$rowNum,Danh_Muc_Dia!M:M,&quot;Còn hàng&quot;)</f><v>$cntIn</v></c>")
    [void]$sb1.Append("<c r=`"E$rowNum`" s=`"$stTxt`"><f>COUNTIFS(Danh_Muc_Dia!C:C,B$rowNum,Danh_Muc_Dia!M:M,&quot;Pre-order&quot;)</f><v>$cntPre</v></c>")
    [void]$sb1.Append("<c r=`"F$rowNum`" s=`"$stTxt`"><f>COUNTIFS(Danh_Muc_Dia!C:C,B$rowNum,Danh_Muc_Dia!M:M,&quot;Hết hàng&quot;)</f><v>$cntOut</v></c>")
    [void]$sb1.Append("<c r=`"G$rowNum`" s=`"$stCur`"><f>IFERROR(AVERAGEIFS(Danh_Muc_Dia!L:L,Danh_Muc_Dia!C:C,B$rowNum,Danh_Muc_Dia!L:L,&quot;&gt;0&quot;),0)</f><v>$avgVal</v></c>")
    [void]$sb1.Append("</row>")
    $rowNum++
}

$lastDataRow = $rowNum - 1
$totAll = $enriched.Count
$totIn  = @($enriched | Where-Object { $_.status -eq "Còn hàng" }).Count
$totPre = @($enriched | Where-Object { $_.status -eq "Pre-order" }).Count
$totOut = @($enriched | Where-Object { $_.status -eq "Hết hàng" }).Count
$allPriced = @($enriched | Where-Object { $_.price -gt 0 })
$totAvg = if ($allPriced.Count -gt 0) { [Math]::Round(($allPriced | Measure-Object -Property price -Average).Average, 0) } else { 0 }
$siTot = Add-SharedStr "TỔNG CỘNG"
[void]$sb1.Append("<row r=`"$rowNum`" ht=`"19`">")
[void]$sb1.Append("<c r=`"B$rowNum`" s=`"8`" t=`"s`"><v>$siTot</v></c>")
[void]$sb1.Append("<c r=`"C$rowNum`" s=`"8`"><f>SUM(C6:C$lastDataRow)</f><v>$totAll</v></c>")
[void]$sb1.Append("<c r=`"D$rowNum`" s=`"8`"><f>SUM(D6:D$lastDataRow)</f><v>$totIn</v></c>")
[void]$sb1.Append("<c r=`"E$rowNum`" s=`"8`"><f>SUM(E6:E$lastDataRow)</f><v>$totPre</v></c>")
[void]$sb1.Append("<c r=`"F$rowNum`" s=`"8`"><f>SUM(F6:F$lastDataRow)</f><v>$totOut</v></c>")
[void]$sb1.Append("<c r=`"G$rowNum`" s=`"9`"><f>IFERROR(AVERAGEIF(Danh_Muc_Dia!L:L,&quot;&gt;0&quot;),0)</f><v>$totAvg</v></c>")
[void]$sb1.Append("</row>")
[void]$sb1.Append('</sheetData></worksheet>')

# Build Sheet 2 (Danh_Muc_Dia) XML
$headers2 = @(
    "STT","Ma_SKU","Nhom_Loc","The_Loai_Chi_Tiet","Nghe_Si","Ten_Album",
    "Hang_Dia","Dinh_Dang","Phien_Ban_Mau","Nam_PH","Tinh_Trang","Gia_Ban",
    "Trang_Thai","Mo_Ta_Am_Thanh","Ten_File_Anh","Ten_File_Audio_15_30s",
    "URL_Anh_Bia","URL_Audio_Sample","Link_Tim_Anh_Goc","Link_Tim_Nhac_Sample"
)
$widths2 = @(6,34,22,22,28,34,20,12,18,10,15,15,14,50,28,28,36,36,28,28)

$sb2 = New-Object System.Text.StringBuilder
[void]$sb2.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
[void]$sb2.Append('<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">')
[void]$sb2.Append('<sheetViews><sheetView zoomScale="100" workbookViewId="0"><pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" state="frozen"/><selection activeCell="A2" sqref="A2"/></sheetView></sheetViews>')
[void]$sb2.Append('<sheetFormatPr baseColWidth="8" defaultRowHeight="16"/>')
[void]$sb2.Append('<cols>')
for ($ci = 0; $ci -lt $widths2.Count; $ci++) {
    $c1 = $ci + 1
    [void]$sb2.Append("<col customWidth=`"1`" min=`"$c1`" max=`"$c1`" width=`"$($widths2[$ci])`"/>")
}
[void]$sb2.Append('</cols><sheetData>')

# Header row 1
[void]$sb2.Append('<row r="1" ht="22">')
for ($ci = 0; $ci -lt $headers2.Count; $ci++) {
    $colL = Get-ColLetter ($ci + 1)
    $siH = Add-SharedStr $headers2[$ci]
    [void]$sb2.Append("<c r=`"$($colL)1`" s=`"10`" t=`"s`"><v>$siH</v></c>")
}
[void]$sb2.Append('</row>')

# Data rows 2..N+1
$rIdx = 2
$stt = 1
foreach ($it in $enriched) {
    $stBase = if (($rIdx % 2) -eq 0) { "4" } else { "6" }
    $stCur  = if (($rIdx % 2) -eq 0) { "5" } else { "7" }
    $stLink = if (($rIdx % 2) -eq 0) { "11" } else { "12" }

    $vals = @(
        @{ type="n"; s=$stBase; v="$stt" },
        @{ type="s"; s=$stBase; v=$it.sku },
        @{ type="s"; s=$stBase; v=$it.group },
        @{ type="s"; s=$stBase; v=$it.genre_code },
        @{ type="s"; s=$stBase; v=$it.artist },
        @{ type="s"; s=$stBase; v=$it.title },
        @{ type="s"; s=$stBase; v=$it.label },
        @{ type="s"; s=$stBase; v=$it.format },
        @{ type="s"; s=$stBase; v=$it.vinyl_color },
        @{ type="s"; s=$stBase; v=$it.year },
        @{ type="s"; s=$stBase; v=$it.cond },
        @{ type="n"; s=$stCur;  v="$($it.price)" },
        @{ type="s"; s=$stBase; v=$it.status },
        @{ type="s"; s=$stBase; v=$it.desc },
        @{ type="s"; s=$stBase; v=$it.img_file },
        @{ type="s"; s=$stBase; v=$it.aud_file },
        @{ type="s"; s=$stBase; v=$it.cover_url },
        @{ type="s"; s=$stBase; v=$it.audio_url },
        @{ type="s"; s=$stLink; v=$it.search_img },
        @{ type="s"; s=$stLink; v=$it.search_aud }
    )

    [void]$sb2.Append("<row r=`"$rIdx`">")
    for ($ci = 0; $ci -lt $vals.Count; $ci++) {
        $colL = Get-ColLetter ($ci + 1)
        $cell = $vals[$ci]
        if ($cell.type -eq "n") {
            [void]$sb2.Append("<c r=`"$colL$rIdx`" s=`"$($cell.s)`"><v>$($cell.v)</v></c>")
        } else {
            if ([string]::IsNullOrEmpty($cell.v)) {
                [void]$sb2.Append("<c r=`"$colL$rIdx`" s=`"$($cell.s)`"/>")
            } else {
                $si = Add-SharedStr $cell.v
                [void]$sb2.Append("<c r=`"$colL$rIdx`" s=`"$($cell.s)`" t=`"s`"><v>$si</v></c>")
            }
        }
    }
    [void]$sb2.Append('</row>')
    $rIdx++
    $stt++
}
$lastRow2 = $rIdx - 1
[void]$sb2.Append("</sheetData><autoFilter ref=`"A1:T$lastRow2`"/></worksheet>")

# Build sharedStrings.xml
$sbSS = New-Object System.Text.StringBuilder
[void]$sbSS.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
[void]$sbSS.Append("<sst xmlns=`"http://schemas.openxmlformats.org/spreadsheetml/2006/main`" count=`"$($ssList.Count)`" uniqueCount=`"$($ssList.Count)`">")
foreach ($str in $ssList) {
    $esc = Escape-Xml $str
    [void]$sbSS.Append("<si><t xml:space=`"preserve`">$esc</t></si>")
}
[void]$sbSS.Append('</sst>')

# Copy styles, theme, workbook, rels from existing xlsx into a fresh temp zip, replacing sheet1/sheet2/sharedStrings
$absOut = Join-Path (Get-Location) $OutXlsx
$tmpOut = "$absOut.tmp.xlsx"
if (Test-Path $tmpOut) { Remove-Item $tmpOut -Force }

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$srcZip = [System.IO.Compression.ZipFile]::OpenRead($absOut)
$dstFs  = [System.IO.File]::Open($tmpOut, [System.IO.FileMode]::Create)
$dstZip = New-Object System.IO.Compression.ZipArchive($dstFs, [System.IO.Compression.ZipArchiveMode]::Create)

$skipEntries = @("xl/worksheets/sheet1.xml","xl/worksheets/sheet2.xml","xl/sharedStrings.xml","xl/worksheets/_rels/sheet2.xml.rels")
foreach ($entry in $srcZip.Entries) {
    if ($entry.FullName -in $skipEntries) { continue }
    $newEntry = $dstZip.CreateEntry($entry.FullName, [System.IO.Compression.CompressionLevel]::Optimal)
    $inS = $entry.Open()
    $outS = $newEntry.Open()
    $inS.CopyTo($outS)
    $outS.Close()
    $inS.Close()
}
$srcZip.Dispose()

function Write-ZipText($zip, [string]$entryName, [string]$content) {
    $e = $zip.CreateEntry($entryName, [System.IO.Compression.CompressionLevel]::Optimal)
    $sw = New-Object System.IO.StreamWriter($e.Open(), $utf8NoBom)
    $sw.Write($content)
    $sw.Close()
}

Write-ZipText $dstZip "xl/worksheets/sheet1.xml" $sb1.ToString()
Write-ZipText $dstZip "xl/worksheets/sheet2.xml" $sb2.ToString()
Write-ZipText $dstZip "xl/sharedStrings.xml" $sbSS.ToString()

$dstZip.Dispose()
$dstFs.Close()

# Verify generated xlsx XML integrity before replacing
$vZip = [System.IO.Compression.ZipFile]::OpenRead($tmpOut)
foreach ($chk in @("xl/worksheets/sheet1.xml","xl/worksheets/sheet2.xml","xl/sharedStrings.xml")) {
    $sr = New-Object System.IO.StreamReader($vZip.GetEntry($chk).Open())
    [void]([xml]$sr.ReadToEnd())
    $sr.Close()
}
$vZip.Dispose()

Move-Item -Path $tmpOut -Destination $absOut -Force
Write-Host "Da cap nhat thanh cong file Excel: $OutXlsx ($totAll tua dia | Con hang: $totIn | Pre-order: $totPre | Het hang: $totOut)" -ForegroundColor Green
