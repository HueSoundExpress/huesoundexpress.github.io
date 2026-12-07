<#
.SYNOPSIS
    Hue Sound Express - Tai anh bia & audio nghe thu ve luu tru trong may, chuan hoa ten file SEO (kebab-case),
    chuyen doi anh sang dinh dang WebP nhe nhanh va cap nhat lai duong dan cuc bo trong cac bang CSV.
.EXAMPLE
    # 1. Chi chuyen cac anh co san trong thu muc images/ sang .webp
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\dong-bo-media-webp.ps1 -ConvertLocalOnly

    # 2. Tai & chuyen WebP toan bo anh bia + audio nghe thu cho kho dia than (Vinyl) va CD
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\dong-bo-media-webp.ps1 -DownloadAll

    # 3. Thu nghiem tai 20 san pham dau tien truoc
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\dong-bo-media-webp.ps1 -DownloadAll -MaxItems 20
#>

param(
    [switch]$ConvertLocalOnly,
    [switch]$DownloadAll,
    [switch]$SkipAudio,
    [switch]$RestoreOriginalLinks,
    [int]$MaxItems = 0,
    [int]$Quality = 82,
    [int]$MaxSizePx = 600
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Remove-Diacritics {
    param([string]$Text)
    if ([string]::IsNullOrWhiteSpace($Text)) { return "" }
    $normalized = $Text.Normalize([System.Text.NormalizationForm]::FormD)
    $sb = New-Object System.Text.StringBuilder
    foreach ($ch in $normalized.ToCharArray()) {
        if ([System.Globalization.CharUnicodeInfo]::GetUnicodeCategory($ch) -ne [System.Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$sb.Append($ch)
        }
    }
    return $sb.ToString().Replace([char]0x0111, 'd').Replace([char]0x0110, 'D')
}

function Get-SeoFileSlug {
    param([string]$Prefix, [string]$Artist, [string]$Title, [string]$Id)
    $raw = "$Prefix-$Artist-$Title-$Id"
    $clean = (Remove-Diacritics $raw).ToLowerInvariant()
    $clean = [regex]::Replace($clean, '[^a-z0-9]+', '-').Trim('-')
    if ($clean.Length -gt 78) { $clean = $clean.Substring(0, 78).Trim('-') }
    return $clean
}

function Find-WebpTool {
    foreach ($name in @("cwebp", "ffmpeg", "magick")) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue
        if ($cmd) { return @{ tool = $name; path = $cmd.Source } }
    }
    $wingetLinks = Join-Path $env:LOCALAPPDATA "Microsoft\WinGet\Links\cwebp.exe"
    if (Test-Path $wingetLinks) { return @{ tool = "cwebp"; path = $wingetLinks } }
    $pkgMatch = Get-ChildItem (Join-Path $env:LOCALAPPDATA "Microsoft\WinGet\Packages") -Recurse -Filter "cwebp.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($pkgMatch) { return @{ tool = "cwebp"; path = $pkgMatch.FullName } }
    return $null
}

function Convert-ToWebp {
    param([string]$InPath, [string]$OutPath, $ToolInfo, [int]$Q = 82, [int]$MaxDim = 600)
    if (-not $ToolInfo) { return $false }
    if ($ToolInfo.tool -eq "cwebp") {
        $argsList = @("-q", "$Q", "-quiet")
        if ($MaxDim -gt 0) { $argsList += @("-resize", "$MaxDim", "0") }
        $argsList += @($InPath, "-o", $OutPath)
        & $ToolInfo.path @argsList
        return (Test-Path $OutPath) -and ((Get-Item $OutPath).Length -gt 0)
    }
    elseif ($ToolInfo.tool -eq "ffmpeg") {
        $vf = if ($MaxDim -gt 0) { "scale='min($MaxDim,iw)':-1" } else { "null" }
        & $ToolInfo.path -y -loglevel error -i $InPath -vf $vf -c:v libwebp -quality $Q $OutPath
        return (Test-Path $OutPath) -and ((Get-Item $OutPath).Length -gt 0)
    }
    elseif ($ToolInfo.tool -eq "magick") {
        if ($MaxDim -gt 0) {
            & $ToolInfo.path $InPath -resize "${MaxDim}x${MaxDim}>" -quality $Q $OutPath
        } else {
            & $ToolInfo.path $InPath -quality $Q $OutPath
        }
        return (Test-Path $OutPath) -and ((Get-Item $OutPath).Length -gt 0)
    }
    return $false
}

$csvSpecs = @(
    @{ path = "data\vinyl_lp_enriched.csv";                  prefix = "dia-than";  cat = "vinyl";     hasAudio = $true  },
    @{ path = "data\templates\cd_sacd_template.csv";         prefix = "dia-cd";    cat = "cd";        hasAudio = $true  },
    @{ path = "data\templates\turntables_template.csv";      prefix = "mam-than";  cat = "turntable"; hasAudio = $false },
    @{ path = "data\templates\accessories_care_template.csv";prefix = "phu-kien";  cat = "accessory"; hasAudio = $false }
)

if ($RestoreOriginalLinks) {
    $restoredImg = 0; $restoredAud = 0
    foreach ($spec in $csvSpecs) {
        if (-not (Test-Path $spec.path)) { continue }
        $rows = @(Import-Csv -Path $spec.path -Encoding UTF8)
        $changed = $false
        foreach ($r in $rows) {
            if ($r.PSObject.Properties['cover_url_orig'] -and -not [string]::IsNullOrWhiteSpace($r.cover_url_orig)) {
                if ($r.cover_url -ne $r.cover_url_orig) {
                    $r.cover_url = $r.cover_url_orig
                    $changed = $true; $restoredImg++
                }
            }
            if ($r.PSObject.Properties['audio_url'] -and $r.PSObject.Properties['audio_url_orig'] -and -not [string]::IsNullOrWhiteSpace($r.audio_url_orig)) {
                if ($r.audio_url -ne $r.audio_url_orig) {
                    $r.audio_url = $r.audio_url_orig
                    $changed = $true; $restoredAud++
                }
            }
        }
        if ($changed) {
            $lines = $rows | ConvertTo-Csv -NoTypeInformation
            [System.IO.File]::WriteAllLines((Resolve-Path $spec.path).Path, $lines, $utf8NoBom)
        }
    }
    Write-Host "Da khoi phuc link goc truoc WebP: $restoredImg anh, $restoredAud audio. Hay chay .\dong-bo.ps1 de cap nhat website." -ForegroundColor Green
    exit 0
}

$toolInfo = Find-WebpTool
if (-not $toolInfo) {
    Write-Host "[CHUA CO CONG CU CHUYEN WEBP] Khong tim thay cwebp / ffmpeg / magick tren may." -ForegroundColor Yellow
    Write-Host "Hay cai nhanh cwebp chinh chu Google bang PowerShell (1 lenh duy nhat):" -ForegroundColor Cyan
    Write-Host "  winget install -e --id Google.Libwebp --accept-source-agreements --accept-package-agreements" -ForegroundColor White
    Write-Host "Sau do mo lai PowerShell va chay lai: .\scripts\dong-bo-media-webp.ps1 -ConvertLocalOnly (hoac -DownloadAll)" -ForegroundColor Cyan
    exit 1
}
Write-Host "Su dung cong cu WebP: $($toolInfo.tool) ($($toolInfo.path))" -ForegroundColor Green

# 1. Chuan hoa & chuyen doi tat ca anh co san trong images/ sang WebP (khong xoa og-image.jpg o thu muc goc)
$localConverted = 0
if (Test-Path "images") {
    $imgFiles = Get-ChildItem -Path "images" -Recurse -File | Where-Object { $_.Extension -match '^\.(jpg|jpeg|png)$' }
    foreach ($f in $imgFiles) {
        $baseClean = (Remove-Diacritics ([System.IO.Path]::GetFileNameWithoutExtension($f.Name))).ToLowerInvariant()
        $baseClean = [regex]::Replace($baseClean, '[^a-z0-9]+', '-').Trim('-')
        $outWebp = Join-Path $f.DirectoryName "$baseClean.webp"
        $maxPx = if ($f.DirectoryName -match 'banners') { 1200 } else { $MaxSizePx }
        if (Convert-ToWebp -InPath $f.FullName -OutPath $outWebp -ToolInfo $toolInfo -Q $Quality -MaxDim $maxPx) {
            $oldKb = [Math]::Round($f.Length / 1KB, 1)
            $newKb = [Math]::Round((Get-Item $outWebp).Length / 1KB, 1)
            Write-Host ("  [WebP] {0} ({1} KB) -> {2} ({3} KB)" -f $f.Name, $oldKb, (Split-Path $outWebp -Leaf), $newKb) -ForegroundColor Cyan
            $localConverted++
        }
    }
}
Write-Host "Da chuyen $localConverted anh cuc bo trong images/ sang dinh dang WebP." -ForegroundColor Green

if ($ConvertLocalOnly -and -not $DownloadAll) {
    exit 0
}

if (-not $DownloadAll) {
    Write-Host "Dung -ConvertLocalOnly de chi chuyen anh trong may, hoac -DownloadAll de tai anh/audio tu CSV ve luu trong may." -ForegroundColor Yellow
    exit 0
}

# 2. Tai anh bia & audio nghe thu tu cac CSV ve luu cuc bo trong images/covers/ va audio/
$coverDir = Join-Path (Get-Location) "images\covers"
$audioDir = Join-Path (Get-Location) "audio"
if (-not (Test-Path $coverDir)) { New-Item -ItemType Directory -Path $coverDir -Force | Out-Null }
if (-not (Test-Path $audioDir)) { New-Item -ItemType Directory -Path $audioDir -Force | Out-Null }
$tmpDir = Join-Path $env:TEMP "hse_media_tmp"
if (-not (Test-Path $tmpDir)) { New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null }

$processed = 0; $imgOk = 0; $audOk = 0; $failed = 0
$backupRows = New-Object System.Collections.ArrayList
$backupTs = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss+07:00")

foreach ($spec in $csvSpecs) {
    if (-not (Test-Path $spec.path)) { continue }
    $rows = @(Import-Csv -Path $spec.path -Encoding UTF8)
    $changed = $false
    foreach ($r in $rows) {
        $artistCol = if ($r.PSObject.Properties['artist']) { [string]$r.artist } elseif ($r.PSObject.Properties['brand']) { [string]$r.brand } else { "" }
        $curCov = ([string]$r.cover_url).Trim()
        $curAud = if ($r.PSObject.Properties['audio_url']) { ([string]$r.audio_url).Trim() } else { "" }

        # Luon bao toan nguon/link & trang thai anh/audio goc truoc khi chuyen sang .webp
        if (-not $r.PSObject.Properties['cover_url_orig'] -or [string]::IsNullOrWhiteSpace($r.cover_url_orig)) {
            $origStatusVal = if ($curCov -match '^https?://') { "external_url" } elseif ([string]::IsNullOrWhiteSpace($curCov)) { "empty" } else { "local_file" }
            $r | Add-Member -NotePropertyName 'cover_url_orig'    -NotePropertyValue $curCov        -Force
            $r | Add-Member -NotePropertyName 'cover_status_orig' -NotePropertyValue $origStatusVal -Force
            $changed = $true
        } elseif (-not $r.PSObject.Properties['cover_status_orig']) {
            $origStatusVal = if ($r.cover_url_orig -match '^https?://') { "external_url" } elseif ([string]::IsNullOrWhiteSpace($r.cover_url_orig)) { "empty" } else { "local_file" }
            $r | Add-Member -NotePropertyName 'cover_status_orig' -NotePropertyValue $origStatusVal -Force
            $changed = $true
        }
        if ($r.PSObject.Properties['audio_url'] -and (-not $r.PSObject.Properties['audio_url_orig'] -or [string]::IsNullOrWhiteSpace($r.audio_url_orig))) {
            $r | Add-Member -NotePropertyName 'audio_url_orig' -NotePropertyValue $curAud -Force
            $changed = $true
        }

        if ($MaxItems -gt 0 -and $processed -ge $MaxItems) { continue }
        $slugBase = Get-SeoFileSlug -Prefix $spec.prefix -Artist $artistCol -Title ([string]$r.title) -Id ([string]$r.id)

        # Tai & chuyen anh bia -> WebP
        if ($r.cover_url -match '^https?://') {
            $webpName = "$slugBase.webp"
            $webpFull = Join-Path $coverDir $webpName
            $relWebp  = "images/covers/$webpName"
            if (Test-Path $webpFull) {
                $r.cover_url = $relWebp
                $changed = $true
            } else {
                $tmpImg = Join-Path $tmpDir "$slugBase.img"
                try {
                    Invoke-WebRequest -Uri $r.cover_url -OutFile $tmpImg -UseBasicParsing -TimeoutSec 20
                    if (Convert-ToWebp -InPath $tmpImg -OutPath $webpFull -ToolInfo $toolInfo -Q $Quality -MaxDim $MaxSizePx) {
                        $r.cover_url = $relWebp
                        $changed = $true
                        $imgOk++
                    }
                } catch {
                    $failed++
                } finally {
                    if (Test-Path $tmpImg) { Remove-Item $tmpImg -Force -ErrorAction SilentlyContinue }
                }
            }
            $processed++
        }

        # Tai audio nghe thu ve thu muc audio/
        if ($spec.hasAudio -and (-not $SkipAudio) -and $r.PSObject.Properties['audio_url'] -and $r.audio_url -match '^https?://') {
            $ext = ".mp3"
            if ($r.audio_url -match '\.(m4a|mp3|ogg|wav)(?:$|\?)') { $ext = "." + $matches[1].ToLowerInvariant() }
            $audName = "nghe-thu-$slugBase$ext"
            $audFull = Join-Path $audioDir $audName
            $relAud  = "audio/$audName"
            if (Test-Path $audFull) {
                $r.audio_url = $relAud
                $changed = $true
            } else {
                try {
                    Invoke-WebRequest -Uri $r.audio_url -OutFile $audFull -UseBasicParsing -TimeoutSec 25
                    if ((Test-Path $audFull) -and (Get-Item $audFull).Length -gt 1024) {
                        $r.audio_url = $relAud
                        $changed = $true
                        $audOk++
                    }
                } catch {
                    $failed++
                    if (Test-Path $audFull) { Remove-Item $audFull -Force -ErrorAction SilentlyContinue }
                }
            }
        }
    }
    if ($changed) {
        $lines = $rows | ConvertTo-Csv -NoTypeInformation
        [System.IO.File]::WriteAllLines((Resolve-Path $spec.path).Path, $lines, $utf8NoBom)
        Write-Host "Da cap nhat duong dan cuc bo (giu nguyen cover_url_orig & audio_url_orig) vao $($spec.path)" -ForegroundColor Green
    }
    foreach ($r in $rows) {
        $artistCol = if ($r.PSObject.Properties['artist']) { [string]$r.artist } elseif ($r.PSObject.Properties['brand']) { [string]$r.brand } else { "" }
        [void]$backupRows.Add([PSCustomObject]@{
            source_csv        = $spec.path
            category          = $spec.cat
            id                = [string]$r.id
            sku               = [string]$r.sku
            artist            = $artistCol
            title             = [string]$r.title
            cover_url_orig    = if ($r.PSObject.Properties['cover_url_orig']) { [string]$r.cover_url_orig } else { "" }
            cover_status_orig = if ($r.PSObject.Properties['cover_status_orig']) { [string]$r.cover_status_orig } else { "" }
            cover_url_webp    = [string]$r.cover_url
            audio_url_orig    = if ($r.PSObject.Properties['audio_url_orig']) { [string]$r.audio_url_orig } else { "" }
            audio_url_local   = if ($r.PSObject.Properties['audio_url']) { [string]$r.audio_url } else { "" }
            media_source      = if ($r.PSObject.Properties['media_source']) { [string]$r.media_source } else { "" }
            backed_up_at      = $backupTs
        })
    }
}

$bkPath = Join-Path (Get-Location) "data\media_source_backup.csv"
[System.IO.File]::WriteAllLines($bkPath, ($backupRows | ConvertTo-Csv -NoTypeInformation), $utf8NoBom)
Write-Host "Da cap nhat bang sao luu nguon anh/audio goc: data\media_source_backup.csv ($($backupRows.Count) san pham)" -ForegroundColor Cyan

Write-Host "`n=== HOAN TAT DONG BO MEDIA WEBP & AUDIO ===" -ForegroundColor Cyan
Write-Host "Anh bia WebP tai moi: $imgOk | Audio tai moi: $audOk | Loi mang bo qua: $failed" -ForegroundColor Green
Write-Host "Buoc tiep theo: Chay .\dong-bo.ps1 de build lai trang san pham & day len GitHub Pages." -ForegroundColor Yellow
