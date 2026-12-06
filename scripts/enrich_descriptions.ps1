<#
.SYNOPSIS
    Hue Sound Express - Bo sung mo ta san pham chuan SEO/GEO/B2A (80-150 chu) cho tung dia than, CD, mam than va phu kien.
    Giu nguyen metadata Ca si / Nhac si de bo loc & auto cross-linking hoat dong tron tru.
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\enrich_descriptions.ps1
#>

param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$lq = [char]0x201C
$rq = [char]0x201D

function Clean-Text {
    param([string]$s)
    if ([string]::IsNullOrWhiteSpace($s)) { return "" }
    $t = [regex]::Replace($s, '<[^>]+>', ' ')
    $t = [System.Net.WebUtility]::HtmlDecode($t)
    $t = [regex]::Replace($t, '[\r\n\t]+', ' ')
    return ([regex]::Replace($t, '\s{2,}', ' ')).Trim()
}

function Count-Words {
    param([string]$s)
    if ([string]::IsNullOrWhiteSpace($s)) { return 0 }
    return @($s.Trim() -split '\s+' | Where-Object { $_ }).Count
}

function Get-CondTextVi {
    param([string]$code)
    switch -Regex (([string]$code).Trim().ToLowerInvariant()) {
        '^(mint_sealed|m|new)' { return "M (New seal – mới 100% nguyên seal nhà sản xuất, chưa hạ kim)" }
        '^(near_mint|nm)$'     { return "NM (Near Mint – như mới, bề mặt đĩa bóng sạch, bìa phẳng đẹp)" }
        '^(very_good_plus|vg\+)$' { return "VG+ (Very Good Plus – đĩa giữ gìn kỹ, phát sạch và giàu nhạc tính)" }
        '^(very_good|vg)$'     { return "VG (Very Good – đĩa sưu tầm có dấu ấn thời gian nhẹ, phát mượt không vấp)" }
        '^(good_plus|g\+)$'    { return "G+ (Good Plus – bản sưu tầm cổ điển cho người chơi thích lưu giữ ấn bản xưa)" }
        '^(good|g)$'           { return "G (Good – ấn bản lưu trữ sưu tầm)" }
        '^(fair|f)$'           { return "F (Fair – ấn bản lưu trữ giá trị sưu tầm)" }
        '^(poor|p)$'           { return "P (Poor – ấn bản lưu trữ)" }
        default                { return "M (New seal – mới 100% nguyên seal nhà sản xuất)" }
    }
}

function Get-GenreProfile {
    param([string]$genre)
    switch ($genre) {
        "bolero_golden_oldies" {
            return @{
                name   = "Nhạc Vàng & Bolero trữ tình"
                sound  = "âm sắc trung âm ấm áp, tiếng đàn guitar thùng và giọng hát mộc mạc đầy tự sự"
                why    = "Nghe trên hệ thống Analog giúp từng nhịp luyến láy, hơi thở ca sĩ và độ vang tự nhiên trở nên gần gũi, dễ chạm cảm xúc hơn hẳn bản nhạc số nén."
                scene  = "Lý tưởng để thưởng thức vào buổi tối yên tĩnh bên tách trà ấm hoặc làm món quà tinh tế gửi tặng bố mẹ, người thân yêu dòng nhạc xưa."
            }
        }
        "love_songs_1954_1975" {
            return @{
                name   = "Tình khúc 1954–1975 & Nhạc tiền chiến"
                sound  = "giai điệu sâu lắng, ca từ giàu chất thơ cùng hòa âm cổ điển tinh tế"
                why    = "Chất âm mềm mại, giàu độ động của đĩa vật lý tái hiện trọn vẹn không khí phòng trà xưa với độ dày giọng hát và chiều sâu sân khấu đầy hoài niệm."
                scene  = "Thích hợp cho những buổi chiều lắng đọng, không gian nghe nhạc ấm cúng hoặc bổ sung vào tủ đĩa sưu tầm giá trị của người yêu tân nhạc Việt Nam."
            }
        }
        "vietnamese_pop_modern" {
            return @{
                name   = "Nhạc Việt trẻ & đương đại"
                sound  = "bản phối hiện đại, trau chuốt từ giọng hát đến lớp nhạc cụ nền giàu chi tiết"
                why    = "Trải nghiệm trên đĩa than mang lại dải trầm tròn gọn, sân khấu rộng mở và cảm giác nghe trọn vẹn cả một album có mạch cảm xúc liền mạch thay vì nghe rời rạc từng bài."
                scene  = "Rất hợp cho người yêu nhạc Việt hiện đại muốn nâng tầm trải nghiệm nghe tại gia, sưu tầm ấn bản vật lý chính hãng hoặc chọn làm quà tặng giàu thẩm mỹ."
            }
        }
        "vietnamese_folk_patriotic" {
            return @{
                name   = "Dân ca, Quê hương & Nhạc truyền thống"
                sound  = "âm hưởng ngũ cung da diết, giàu bản sắc văn hóa và tiếng nhạc cụ mộc mạc"
                why    = "Nghe qua định dạng Analog giúp giữ nguyên độ ngân tự nhiên của tiếng đàn, tiếng sáo và sự chân thành trong từng câu hát quê hương."
                scene  = "Phù hợp để thưởng thức cùng gia đình, lưu giữ di sản âm nhạc Việt hoặc làm quà biếu trang trọng cho người lớn tuổi và bạn bè quốc tế."
            }
        }
        "instrumental" {
            return @{
                name   = "Instrument & Hòa tấu nhạc cụ"
                sound  = "tiếng nhạc cụ mộc mạc, độ tách bạch từng nốt nhạc và không gian cộng hưởng chân thực"
                why    = "Với nhạc không lời, độ tĩnh nền và dải động tự nhiên của đĩa than giúp bạn cảm nhận rõ tiếng phím đàn, dây vĩ cầm hay hơi kèn như đang ngồi trước sân khấu."
                scene  = "Tuyệt vời cho giờ đọc sách, thưởng trà, cà phê sáng cuối tuần hoặc dùng để kiểm chứng độ tinh tế của hệ thống dàn âm thanh gia đình."
            }
        }
        "jazz_vocal" {
            return @{
                name   = "Jazz & Vocal"
                sound  = "tiếng kèn trầm ấm, nhịp double-bass dẻo dai và giọng hát vocal nồng nàn, giàu nội lực"
                why    = "Jazz và Vocal luôn tỏa sáng nhất trên đĩa than nhờ khả năng tái tạo âm hình 3D sống động, độ ấm trung âm tự nhiên và cảm giác gần gũi như trong câu lạc bộ jazz nhỏ."
                scene  = "Hoàn hảo cho những đêm muộn thư giãn dưới ánh đèn vàng, nâng ly vang nhẹ hoặc thưởng thức trên dàn âm thanh hi-fi tại phòng nghe riêng."
            }
        }
        "audiophile_reference" {
            return @{
                name   = "Audiophile tham chiếu"
                sound  = "kỹ thuật thu âm và mastering chuẩn mực, độ động rộng, chi tiết vi mô rõ nét"
                why    = "Ấn phẩm được giới chơi đĩa than đánh giá cao nhờ nền âm sạch, phân lớp nhạc cụ chuẩn xác và chất âm tự nhiên không gắt tai khi nghe lâu."
                scene  = "Rất đáng có trong tủ đĩa của người chơi âm thanh kỹ tính muốn khai thác trọn vẹn tiềm năng của mâm than, đầu kim và hệ thống loa."
            }
        }
        "rock_metal" {
            return @{
                name   = "Rock & Classic Rock"
                sound  = "tiếng guitar điện giàu nội lực, nhịp trống uy lực và năng lượng trình diễn bùng nổ"
                why    = "Nghe Rock trên đĩa than mang lại độ dày, lực đánh trung thực và độ sống động nguyên bản đúng tinh thần các bản thu analog kinh điển."
                scene  = "Phù hợp cho những buổi cuối tuần đầy năng lượng, chia sẻ đam mê cùng bạn bè hoặc sưu tầm các tượng đài âm nhạc vượt thời gian."
            }
        }
        "pop_disco" {
            return @{
                name   = "Pop, Disco & Nhạc Quốc tế kinh điển"
                sound  = "giai điệu bắt tai, tiết tấu rộn ràng và chất hòa âm mang đậm dấu ấn thập niên vàng son"
                why    = "Ấn bản đĩa than giúp tiếng bass tròn trịa, âm thanh lan tỏa ấm áp và tạo nên bầu không khí hứng khởi đặc trưng mà nhạc số khó thay thế."
                scene  = "Lựa chọn tuyệt vời cho những buổi tụ họp cuối tuần, không gian quán cà phê phong cách retro hoặc làm quà tặng dễ nghe cho mọi lứa tuổi."
            }
        }
        "classic_soundtrack" {
            return @{
                name   = "Nhạc Cổ điển & Nhạc phim (OST)"
                sound  = "âm hưởng giao hưởng hoành tráng, dải động sâu rộng và giàu sức gợi hình ảnh"
                why    = "Nghe trên đĩa than tái hiện trọn vẹn những đoạn cao trào mạnh mẽ lẫn khoảng lặng tinh tế của dàn nhạc, đưa người nghe đắm chìm vào không gian điện ảnh."
                scene  = "Thích hợp cho người yêu nhạc phim, nhạc cổ điển muốn sở hữu bìa đĩa nghệ thuật đẹp mắt cùng trải nghiệm thưởng thức giàu cảm xúc."
            }
        }
        default {
            return @{
                name   = "Analog Audio tuyển chọn"
                sound  = "chất âm ấm áp, cân bằng và giàu nhạc tính"
                why    = "Định dạng vật lý chính hãng giúp bảo toàn độ chân thực của bản thu và mang lại nghi thức thưởng thức âm nhạc chậm rãi, trọn vẹn hơn."
                scene  = "Phù hợp cho người yêu âm thanh analog sưu tầm lâu dài hoặc làm quà tặng văn hóa tinh tế."
            }
        }
    }
}

function Extract-MetadataPart {
    param([string]$desc, [string]$key)
    $rx = "(?i)$key\s*:\s*([^•\)\|\-\.]+)"
    $m = [regex]::Match([string]$desc, $rx)
    if ($m.Success) { return $m.Groups[1].Value.Trim() }
    return ""
}

function Build-VinylDescription {
    param($row)
    $artist = Clean-Text $row.artist
    $title  = Clean-Text $row.title
    $label  = Clean-Text $row.label
    $format = Clean-Text $row.format
    if (-not $format) { $format = "Vinyl LP" }
    $weight = if ($row.PSObject.Properties['weight'] -and (Clean-Text $row.weight)) { Clean-Text $row.weight } else { "180g" }
    $vcolor = if ($row.PSObject.Properties['vinyl_color'] -and (Clean-Text $row.vinyl_color)) { Clean-Text $row.vinyl_color } else { "Black" }
    $year   = Clean-Text $row.year
    $genre  = Clean-Text $row.genre
    $condTxt = Get-CondTextVi $row.edition
    $oldDesc = Clean-Text $row.description
    $singers   = Extract-MetadataPart $oldDesc "Ca sĩ"
    $composers = Extract-MetadataPart $oldDesc "Nhạc sĩ"

    $tracks = @()
    if ($row.tracklist) {
        $tracks = @($row.tracklist -split '\s*\|\s*' | ForEach-Object { Clean-Text $_ } | Where-Object { $_ })
    }
    $prof = Get-GenreProfile $genre

    $isVA = ($artist -match '^(?i)(nhiều nghệ sĩ|nhiều ca sĩ|various artists)$')
    $idNum = 0; [void][int]::TryParse(([string]$row.id -replace '[^0-9]',''), [ref]$idNum)
    $variant = $idNum % 3

    $labelPart = if ($label -and $label -notmatch '^(?i)(other|việt nam|trữ tình)$') { "do hãng $label phát hành" } else { "phiên bản sưu tầm chính hãng" }
    $yearPart  = if ($year -match '^\d{4}$') { " (ấn bản năm $year)" } else { "" }
    $colorPart = if ($vcolor -match '(?i)^color') { "phôi đĩa màu $vcolor nổi bật" } else { "phôi đĩa đen chuẩn $weight" }

    if ($isVA) {
        $s1 = switch ($variant) {
            0 { "Đĩa than ${lq}$title${rq} là tuyển tập $($prof.name) đặc sắc $labelPart$yearPart, quy tụ nhiều giọng ca được giới chơi vinyl yêu mến." }
            1 { "Ấn phẩm đĩa than ${lq}$title${rq} ($format, $colorPart) $labelPart$yearPart mang đến không gian $($prof.name) giàu cảm xúc cho người nghe Analog." }
            default { "${lq}$title${rq} là đĩa than ($format) thuộc dòng $($prof.name) $labelPart$yearPart, được tuyển chọn kỹ lưỡng về hòa âm và chất lượng bản ép." }
        }
    } else {
        $s1 = switch ($variant) {
            0 { "Đĩa than ${lq}$title${rq} của $artist ($format, $colorPart) là ấn phẩm $($prof.name) $labelPart$yearPart, nổi bật với $($prof.sound)." }
            1 { "Ấn phẩm đĩa than ${lq}$title${rq} ghi dấu phong cách âm nhạc đặc trưng của $artist trong dòng $($prof.name) $labelPart$yearPart, chinh phục người nghe nhờ $($prof.sound)." }
            default { "${lq}$title${rq} – $artist là phiên bản đĩa than ($format, $colorPart) $labelPart$yearPart thuộc dòng $($prof.name), mang đậm $($prof.sound)." }
        }
    }

    $metaBits = New-Object System.Collections.ArrayList
    if ($singers) { [void]$metaBits.Add("Ca sĩ: $singers") }
    if ($composers) { [void]$metaBits.Add("Nhạc sĩ: $composers") }
    $metaSentence = ""
    if ($metaBits.Count -gt 0) {
        $metaSentence = "Tác phẩm ghi dấu qua $($metaBits -join ' • '). "
    }

    $trackSentence = ""
    if ($tracks.Count -gt 0) {
        $pickTracks = @($tracks | Select-Object -First 3) -join ", "
        $trackSentence = "Nổi bật với các ca khúc $pickTracks. "
    }

    $whySentence = "$($prof.why) $($prof.scene)"
    $condSentence = "Tình trạng chuẩn Goldmine: $condTxt — phân phối bởi Hue Sound Express, đóng gói 3 lớp chống rách mép toàn quốc."

    $full = [regex]::Replace("$s1 $metaSentence$trackSentence$whySentence $condSentence", '\s{2,}', ' ').Trim()

    # Dam bao do dai trong khoang 85-150 chu va van giu duoc track tieu bieu
    if ((Count-Words $full) -gt 148) {
        $full = [regex]::Replace("$s1 $metaSentence$trackSentence$($prof.why) $condSentence", '\s{2,}', ' ').Trim()
    }
    if ((Count-Words $full) -gt 148) {
        $shortTracks = if ($tracks.Count -gt 0) { "Gồm các bài: $((@($tracks | Select-Object -First 2)) -join ', '). " } else { "" }
        $full = [regex]::Replace("$s1 $metaSentence$shortTracks$($prof.why) Tình trạng Goldmine: $condTxt — phân phối bởi Hue Sound Express.", '\s{2,}', ' ').Trim()
    }
    if ((Count-Words $full) -gt 148) {
        $full = [regex]::Replace("$s1 $metaSentence$($prof.why) Tình trạng: $condTxt — Hue Sound Express.", '\s{2,}', ' ').Trim()
    }
    return $full
}

function Build-CdDescription {
    param($row)
    $artist = Clean-Text $row.artist
    $title  = Clean-Text $row.title
    $label  = Clean-Text $row.label
    $format = Clean-Text $row.format
    if (-not $format) { $format = "CD" }
    $year   = Clean-Text $row.year
    $genre  = Clean-Text $row.genre
    $condTxt = Get-CondTextVi $row.edition
    $oldDesc = Clean-Text $row.description
    $singers   = Extract-MetadataPart $oldDesc "Ca sĩ"
    $composers = Extract-MetadataPart $oldDesc "Nhạc sĩ"
    $tracks = @()
    if ($row.tracklist) {
        $tracks = @($row.tracklist -split '\s*\|\s*' | ForEach-Object { Clean-Text $_ } | Where-Object { $_ })
    }
    $prof = Get-GenreProfile $genre
    $labelPart = if ($label -and $label -notmatch '^(?i)(other|việt nam|trữ tình)$') { "do hãng $label phát hành" } else { "ấn phẩm phát hành chính hãng" }
    $yearPart  = if ($year -match '^\d{4}$') { " năm $year" } else { "" }

    $s1 = "Đĩa $format ${lq}$title${rq} của $artist là ấn phẩm $($prof.name) $labelPart$yearPart, nổi bật với $($prof.sound)."
    $metaBits = New-Object System.Collections.ArrayList
    if ($singers) { [void]$metaBits.Add("Ca sĩ: $singers") }
    if ($composers) { [void]$metaBits.Add("Nhạc sĩ: $composers") }
    $metaSentence = if ($metaBits.Count -gt 0) { "Album quy tụ $($metaBits -join ' • '). " } else { "" }
    $trackSentence = if ($tracks.Count -gt 0) { "Nổi bật gồm: $((@($tracks | Select-Object -First 3)) -join ', '). " } else { "" }
    $whySentence = "Phiên bản đĩa $format vật lý cho chất âm nguyên bản, chi tiết ổn định cùng bìa booklet sưu tầm đẹp mắt cho dàn nghe nhạc gia đình và xe hơi."
    $condSentence = "Tình trạng chuẩn Goldmine: $condTxt — phân phối bởi Hue Sound Express, đóng gói chống sốc toàn quốc."

    $full = [regex]::Replace("$s1 $metaSentence$trackSentence$whySentence $condSentence", '\s{2,}', ' ').Trim()
    if ((Count-Words $full) -gt 148) {
        $full = [regex]::Replace("$s1 $metaSentence$whySentence Tình trạng Goldmine: $condTxt — phân phối tại Hue Sound Express.", '\s{2,}', ' ').Trim()
    }
    return $full
}

function Build-TurntableDescription {
    param($row)
    $brand = Clean-Text $row.brand
    $title = Clean-Text $row.title
    $drive = Clean-Text $row.drive_type
    $cart  = Clean-Text $row.cartridge_type
    $model = Clean-Text $row.cartridge_model
    $phono = if ($row.has_phono -match '(?i)yes|có') { "tích hợp sẵn Phono Preamp cắm trực tiếp vào loa active hoặc ampli" } else { "thiết kế thuần analog phối ghép linh hoạt cùng Phono rời" }
    $bt    = if ($row.has_bluetooth -match '(?i)yes|có') { " và kết nối Bluetooth tiện lợi" } else { "" }
    $specs = Clean-Text $row.specs_summary

    $full = "Máy hát đĩa than $title chính hãng $brand dùng truyền động $drive cùng đầu kim $cart ($model), $phono$bt. Thông số nổi bật: $specs. Lựa chọn tin cậy giúp nâng niu từng rãnh đĩa than an toàn, ổn định và dễ nâng cấp lâu dài. Sản phẩm tình trạng M (New seal) phân phối bởi Hue Sound Express, hỗ trợ tư vấn phối ghép và cân chỉnh lực tì kim chuẩn kỹ thuật từ Hue Sound Vinyl Care."
    return [regex]::Replace($full, '\s{2,}', ' ').Trim()
}

function Build-AccessoryDescription {
    param($row)
    $brand = Clean-Text $row.brand
    $title = Clean-Text $row.title
    $comp  = Clean-Text $row.compatibility
    $cat   = Clean-Text $row.category

    if ($cat -eq "care") {
        $full = "$title tại Hue Sound Vinyl Care ($brand) được thiết kế chuyên biệt cho $comp. Quy trình kỹ thuật chuẩn xác giúp loại bỏ bụi bẩn, dầu khuôn sâu trong rãnh đĩa hoặc tối ưu lực tì kim, chống trượt chuẩn hãng, mang lại nền âm tĩnh sạch, giảm tiếng nổ lách tách và kéo dài tuổi thọ cả đĩa than lẫn đầu kim. Đây là giải pháp chăm sóc thiết yếu cho người chơi Analog Audio trong khí hậu nóng ẩm Việt Nam. Đặt lịch tư vấn trực tiếp cùng đội ngũ Hue Sound Express qua Zalo 09323.13918."
    } else {
        $full = "$title chính hãng $brand, tương thích $comp. Phụ kiện thiết yếu được giới chơi đĩa than và kỹ thuật viên Hue Sound Vinyl Care khuyên dùng hằng ngày nhằm khử tĩnh điện, quét sạch bụi mịn, bảo vệ bề mặt đĩa than 180g và giữ đầu kim vận hành ổn định, tái tạo âm thanh trong trẻo nhất. Sản phẩm tình trạng M (New seal) phân phối bởi Hue Sound Express, áp dụng ưu đãi giảm giá khi mua kèm đĩa than hoặc mâm than, đóng gói cẩn thận và giao hàng toàn quốc."
    }
    return [regex]::Replace($full, '\s{2,}', ' ').Trim()
}

function Export-CsvUtf8NoBom {
    param($Rows, [string]$Path)
    $lines = $Rows | ConvertTo-Csv -NoTypeInformation
    [System.IO.File]::WriteAllLines((Resolve-Path $Path).Path, $lines, $utf8NoBom)
}

# 1. Vinyl LP
$vinylPath = "data\vinyl_lp_enriched.csv"
$vinylRows = @(Import-Csv -Path $vinylPath -Encoding UTF8)
$vUpdated = 0
foreach ($r in $vinylRows) {
    $wc = Count-Words $r.description
    $isBoilerplate = ($r.description -match 'Cần mua đĩa than chính hãng hãy đến cửa hàng')
    if ($Force -or $isBoilerplate -or $wc -lt 80) {
        $r.description = Build-VinylDescription $r
        $vUpdated++
    }
}
Export-CsvUtf8NoBom -Rows $vinylRows -Path $vinylPath

# 2. CD / SACD
$cdPath = "data\templates\cd_sacd_template.csv"
$cdRows = @(Import-Csv -Path $cdPath -Encoding UTF8)
$cdUpdated = 0
foreach ($r in $cdRows) {
    $wc = Count-Words $r.description
    $isBoilerplate = ($r.description -match 'Cần mua đĩa than')
    if ($Force -or $isBoilerplate -or $wc -lt 80) {
        $r.description = Build-CdDescription $r
        $cdUpdated++
    }
}
Export-CsvUtf8NoBom -Rows $cdRows -Path $cdPath

# 3. Turntables
$ttPath = "data\templates\turntables_template.csv"
$ttRows = @(Import-Csv -Path $ttPath -Encoding UTF8)
$ttUpdated = 0
foreach ($r in $ttRows) {
    $wc = Count-Words $r.description
    if ($Force -or $wc -lt 80) {
        $r.description = Build-TurntableDescription $r
        $ttUpdated++
    }
}
Export-CsvUtf8NoBom -Rows $ttRows -Path $ttPath

# 4. Accessories & Care
$accPath = "data\templates\accessories_care_template.csv"
$accRows = @(Import-Csv -Path $accPath -Encoding UTF8)
$accUpdated = 0
foreach ($r in $accRows) {
    $wc = Count-Words $r.description
    if ($Force -or $wc -lt 80) {
        $r.description = Build-AccessoryDescription $r
        $accUpdated++
    }
}
Export-CsvUtf8NoBom -Rows $accRows -Path $accPath

Write-Host "Da bo sung mo ta 80-150 chu: Vinyl=$vUpdated/$($vinylRows.Count), CD=$cdUpdated/$($cdRows.Count), Turntable=$ttUpdated/$($ttRows.Count), Accessory/Care=$accUpdated/$($accRows.Count)" -ForegroundColor Green

# Thong ke do dai chu sau khi lam giau
foreach ($pair in @(@("Vinyl",$vinylRows), @("CD",$cdRows), @("Turntable",$ttRows), @("Acc/Care",$accRows))) {
    $wcs = @($pair[1] | ForEach-Object { Count-Words $_.description })
    $stats = $wcs | Measure-Object -Minimum -Maximum -Average
    $inRange = @($wcs | Where-Object { $_ -ge 80 -and $_ -le 155 }).Count
    Write-Host ("  [{0}] min={1} max={2} avg={3:N1} | 80-155 words: {4}/{5}" -f $pair[0], $stats.Minimum, $stats.Maximum, $stats.Average, $inRange, $wcs.Count)
}
