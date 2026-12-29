<#
.SYNOPSIS
    Hue Sound Express - Editorial, Hub, Bilingual (/en/) & Sitemap Builder
    Duoc goi tu dong tu scripts\build_site_data.ps1 -GenerateProductPages
#>

$lq = [char]0x201C
$rq = [char]0x201D
$todayIso = (Get-Date).ToString("yyyy-MM-dd")

# Nap noi dung bien tap Bo Suu Tap & Cam Nang
$colContentPath = Join-Path (Get-Location) "data\collections_content.json"
$guideContentPath = Join-Path (Get-Location) "data\guides_content.json"
$colContentMap = @{}
if (Test-Path $colContentPath) {
    $ccObj = Get-Content $colContentPath -Raw -Encoding UTF8 | ConvertFrom-Json
    foreach ($p in $ccObj.PSObject.Properties) { $colContentMap[$p.Name] = $p.Value }
}
$guideContentList = New-Object System.Collections.ArrayList
$guideBySlug = @{}
if (Test-Path $guideContentPath) {
    $parsedGuides = Get-Content $guideContentPath -Raw -Encoding UTF8 | ConvertFrom-Json
    foreach ($gItem in $parsedGuides) {
        [void]$guideContentList.Add($gItem)
        $guideBySlug[[string]$gItem.slug] = $gItem
    }
}

$colEnMeta = @{
    "bo-suu-tap-quynh-anh-bk-production" = @{ short = "Quynh Anh – BK Production"; title = "Quynh Anh – BK Production Vinyl Set (8% OFF)"; desc = "Complete 4-LP vinyl collection by Quynh Anh (BK Production) – Save 8% on the full curated set at Hue Sound Express." }
    "dia-than-nhac-tet"                  = @{ short = "Lunar New Year & Spring"; title = "Lunar New Year & Spring Vinyl & CDs (5% OFF)"; desc = "Festive Vietnamese Lunar New Year & Spring vinyl LPs and CDs curated for warm holiday listening – Save 5% on bundles." }
    "dia-than-ngay-le"                   = @{ short = "Holiday & Christmas"; title = "Holiday, Christmas & New Year Vinyl Collection (5% OFF)"; desc = "Timeless Christmas, Noel & New Year Concert vinyl LPs curated for seasonal listening and gifting – Save 5% on bundles." }
    "dia-than-nhac-trinh-cong-son"       = @{ short = "Trinh Cong Son"; title = "Trinh Cong Son Vinyl & CD Collection (5% OFF)"; desc = "Iconic Trinh Cong Son songs on vinyl & CD performed by Khanh Ly, Hong Nhung, Giang Trang & Gia Dinh Audio – Save 5% on bundles." }
    "dia-than-studio-ghibli"             = @{ short = "Studio Ghibli"; title = "Studio Ghibli – Joe Hisaishi Vinyl Collection (5% OFF)"; desc = "Authentic Japanese Studio Ghibli soundtrack vinyl LPs composed by Joe Hisaishi (Totoro, Spirited Away, Howl, Mononoke) – Save 5% on bundles." }
    "dia-than-nhac-vang-bolero"          = @{ short = "Golden Oldies & Bolero"; title = "Vietnamese Golden Oldies & Bolero Vinyl (5% OFF)"; desc = "Curated Vietnamese Bolero & lyrical classics by Huong Lan, Che Linh, Thanh Tuyen, Nhu Quynh, Le Quyen – Save 5% on bundles." }
    "dia-than-tinh-khuc-1954-1975"       = @{ short = "1954–1975 Love Songs"; title = "1954–1975 Love Songs & Pre-War Classics (5% OFF)"; desc = "Timeless 1954–1975 Vietnamese love songs by Pham Duy, Trinh Cong Son, Ngo Thuy Mien, Vu Thanh An, Nguyen Anh 9 – Save 5% on bundles." }
    "dia-than-nhac-viet-tre"             = @{ short = "Modern Vietnamese"; title = "Modern Vietnamese Pop & Contemporary Vinyl (5% OFF)"; desc = "Contemporary Vietnamese vinyl LPs & limited color pressings by My Tam, Phung Khanh Linh, Trang, Quai Vat Ti Hon, Thoi Dai – Save 5% on bundles." }
    "dia-than-instrument-hoa-tau"        = @{ short = "Instrumental"; title = "Instrumental & Classical Solo Vinyl & CDs (5% OFF)"; desc = "Instrumental vinyl & CD recordings featuring Piano, Saxophone, Violin, Guitar, Jazz Quartet & Vietnamese traditional instruments – Save 5% on bundles." }
    "dia-than-jazz-audiophile"           = @{ short = "Jazz & Audiophile"; title = "Jazz, Vocal & Audiophile Reference Vinyl (5% OFF)"; desc = "Audiophile-grade Jazz & Vocal pressings from Impex, Craft Recordings, Stockfisch, Blue Note, Verve & MPO – Save 5% on bundles." }
    "may-hat-dia-than-cho-nguoi-moi"     = @{ short = "Beginner Turntables"; title = "Turntables & Care Gear for Beginners (5% OFF)"; desc = "Beginner-friendly Audio-Technica & Pro-Ject turntables plus cleaning & calibration gear from Hue Sound Vinyl Care – Save 5% on bundles." }
    "dia-than-nhac-ha-noi-sai-gon"       = @{ short = "Vintage Hanoi & Saigon"; title = "Vintage Hanoi & Saigon Soundscapes (5% OFF)"; desc = "A nostalgic analog journey through classic Hanoi & Saigon recordings: Saigon Super Sound 1965–75, Saigon Soul Revival, Hong Nhung, Duong Thu." }
    "qua-tang-dia-than-cao-cap"          = @{ short = "Premium Analog Gifts"; title = "Premium Vinyl & Analog Audio Gifts (5% OFF)"; desc = "Collector box sets, limited color vinyl & turntable gift ideas with artistic gift wrapping & instant PDF quotations – Save 5% on bundles." }
}

$itemBySlug = @{}
foreach ($x in $allItems) { $itemBySlug[$x.slug] = $x }
$itemBySku = @{}
foreach ($x in $allItems) { $itemBySku[$x.sku] = $x }

$orgSchemaJson = @"
{
        "@type": ["MusicStore", "Organization"],
        "@id": "$SiteBaseUrl/#organization",
        "name": "Hue Sound Express",
        "alternateName": "Hue Sound Vinyl Care",
        "slogan": "Where sound finds its color",
        "url": "$SiteBaseUrl/",
        "logo": "$SiteBaseUrl/og-image.jpg",
        "image": "$SiteBaseUrl/og-image.jpg",
        "telephone": "+84932313918",
        "priceRange": "$$",
        "areaServed": "VN",
        "sameAs": [
          "https://www.facebook.com/HueSoundExpress",
          "https://www.instagram.com/huesoundexpress/",
          "https://zalo.me/0932313918",
          "https://wa.me/84932313918"
        ]
      }
"@

function Get-EditorialCss {
    return @"
    :root { --copper:#B5541F; --copper-dark:#7E3210; --ink:#4A2312; --muted:#6F5139; --card:rgba(250,242,222,.88); --border:rgba(142,66,24,.27); --sans:"Montserrat",system-ui,sans-serif; --serif:"Lora",Georgia,serif; }
    * { box-sizing:border-box; margin:0; padding:0; }
    body { font-family:var(--sans); color:var(--ink); line-height:1.68; background:radial-gradient(ellipse at 50% 18%, #F4E9CC 0%, #E7D5AE 44%, #C5AC7E 85%, #AA9062 100%); background-attachment:fixed; padding:24px 16px 64px; }
    .wrap { max-width:1040px; margin:0 auto; }
    .wrap-narrow { max-width:880px; margin:0 auto; }
    .topbar { display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px; margin-bottom:14px; }
    .topbar-right { display:flex; align-items:center; gap:8px; flex-wrap:wrap; }
    .back, .lang-pill { color:var(--copper-dark); text-decoration:none; font-size:12.5px; font-weight:700; background:var(--card); border:1px solid var(--border); padding:7px 13px; border-radius:99px; transition:all .18s; }
    .back:hover, .lang-pill:hover { border-color:var(--copper); color:var(--copper); }
    .crumb { font-size:12.5px; color:var(--muted); margin-bottom:14px; }
    .crumb a { color:var(--copper-dark); text-decoration:none; font-weight:600; }
    .crumb a:hover { text-decoration:underline; }
    .hero-col, .article-box, .box { background:var(--card); border:1px solid var(--border); border-radius:18px; padding:24px; margin-bottom:18px; }
    h1 { font-family:var(--serif); font-size:26px; line-height:1.3; color:var(--ink); margin-bottom:10px; }
    h2 { font-family:var(--serif); font-size:19px; color:var(--copper-dark); margin:0 0 12px; }
    .article-box h2 { margin:20px 0 8px; }
    h3 { font-family:var(--serif); font-size:16px; color:var(--copper-dark); margin:16px 0 6px; }
    .lead { font-size:14.5px; color:var(--muted); margin-bottom:14px; }
    .editorial p { font-size:14.5px; color:var(--ink); margin-bottom:10px; }
    .article-box p { font-size:14.5px; margin-bottom:10px; }
    .article-box ul, .article-box ol { padding-left:22px; margin-bottom:12px; font-size:14px; }
    .article-box li { margin-bottom:6px; }
    .meta { font-size:12.5px; color:var(--muted); margin-bottom:16px; padding-bottom:12px; border-bottom:1px dashed var(--border); }
    .cta-bar { display:flex; flex-wrap:wrap; gap:9px; margin-top:12px; }
    .btn { text-decoration:none; padding:9px 15px; border-radius:10px; font-weight:700; font-size:13px; color:#FFF7E8; background:linear-gradient(135deg,#DC8644,#B85922,#8C3A12); display:inline-flex; align-items:center; gap:6px; }
    .btn-wa { background:#25D366; }
    .btn-zalo { background:#0068FF; }
    .picks-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(270px,1fr)); gap:12px; }
    .pick-card { text-decoration:none; color:var(--ink); background:rgba(255,251,240,.88); border:1px solid var(--border); border-radius:14px; padding:14px 16px; display:flex; flex-direction:column; gap:5px; transition:all .2s; }
    .pick-card:hover { border-color:var(--copper); transform:translateY(-2px); }
    .pick-head { display:flex; justify-content:space-between; align-items:baseline; gap:8px; }
    .pick-title { font-family:var(--serif); font-weight:700; font-size:15px; color:var(--ink); }
    .pick-price { font-weight:800; font-size:13px; color:var(--copper); white-space:nowrap; }
    .pick-art { font-size:12px; font-weight:700; color:var(--copper-dark); }
    .pick-reason { font-size:13px; color:var(--muted); line-height:1.55; }
    .grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(225px,1fr)); gap:14px; margin-bottom:22px; }
    .prod-card { text-decoration:none; background:var(--card); border:1px solid var(--border); border-radius:14px; overflow:hidden; color:var(--ink); display:flex; flex-direction:column; transition:all .2s; }
    .prod-card:hover { transform:translateY(-3px); border-color:var(--copper); }
    .thumb { aspect-ratio:1/1; background:#E7D5AE; display:flex; align-items:center; justify-content:center; overflow:hidden; }
    .thumb img { width:100%; height:100%; object-fit:cover; }
    .p-body { padding:12px; display:flex; flex-direction:column; gap:4px; }
    .p-title { font-family:var(--serif); font-weight:600; font-size:14.5px; line-height:1.3; }
    .p-art { font-size:12.5px; font-weight:600; color:var(--copper-dark); }
    .p-meta { font-size:11px; color:var(--muted); }
    .p-price { margin-top:4px; font-size:14px; color:var(--copper); }
    .p-price .old { font-size:11.5px; color:var(--muted); text-decoration:line-through; margin-right:5px; }
    .faq-item { border-bottom:1px dashed rgba(142,66,24,.24); padding:10px 0; }
    .faq-item:last-child { border-bottom:none; }
    .faq-item summary { font-weight:700; font-size:14px; cursor:pointer; color:var(--ink); }
    .faq-item p { font-size:13.5px; color:var(--muted); margin-top:6px; line-height:1.6; }
    .up-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(225px,1fr)); gap:12px; margin-top:10px; }
    .up-card { text-decoration:none; background:rgba(255,251,240,.85); border:1px solid var(--border); padding:14px; border-radius:12px; color:var(--ink); display:flex; flex-direction:column; gap:4px; transition:all .18s; }
    .up-card:hover { border-color:var(--copper); transform:translateY(-2px); }
    .up-card span { color:var(--copper); font-weight:800; font-size:13.5px; margin-top:4px; }
    .col-chips { display:flex; flex-wrap:wrap; gap:8px; }
    .col-chip { text-decoration:none; font-size:12px; font-weight:600; color:var(--ink); background:rgba(255,251,240,.88); border:1px solid var(--border); padding:6px 12px; border-radius:99px; }
    .col-chip:hover { border-color:var(--copper); color:var(--copper-dark); }
    .hub-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(290px,1fr)); gap:14px; }
    .hub-card { text-decoration:none; color:var(--ink); background:rgba(255,251,240,.88); border:1px solid var(--border); border-radius:14px; padding:16px; display:flex; flex-direction:column; gap:6px; transition:all .2s; }
    .hub-card:hover { border-color:var(--copper); transform:translateY(-2px); }
    .hub-badge { align-self:flex-start; font-size:11px; font-weight:800; color:#FFF7E8; background:var(--copper); padding:2px 9px; border-radius:99px; }
    .hub-card strong { font-family:var(--serif); font-size:16px; color:var(--ink); }
    .hub-card p { font-size:13px; color:var(--muted); }
    .other-list { padding-left:20px; }
    .other-list li { margin-bottom:7px; }
    .other-list a { color:var(--copper-dark); text-decoration:none; font-weight:600; }
    footer { text-align:center; font-size:12px; color:var(--muted); margin-top:24px; }
"@
}

$faviconHref = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Ccircle cx='32' cy='32' r='30' fill='%23EADBB8'/%3E%3Ccircle cx='32' cy='32' r='22' fill='none' stroke='%23B5541F' stroke-width='3'/%3E%3Ccircle cx='32' cy='32' r='14' fill='none' stroke='%23C99A2E' stroke-width='2'/%3E%3Ccircle cx='32' cy='32' r='5' fill='%23B5541F'/%3E%3C/svg%3E"

function Write-CollectionPage {
    param(
        $Col,
        [string]$LangCode,
        [string]$OutDir,
        [string]$RelToRoot,
        [string]$SelfUrl,
        [string]$AltViUrl,
        [string]$AltEnUrl,
        $ShownItems
    )
    if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }
    $isEn = ($LangCode -eq "en")
    $colContent = if ($colContentMap.ContainsKey($Col.slug)) { $colContentMap[$Col.slug] } else { $null }
    $langBlock = if ($colContent) { if ($isEn) { $colContent.en } else { $colContent.vi } } else { $null }

    $titleStr = if ($isEn -and $colEnMeta.ContainsKey($Col.slug)) { $colEnMeta[$Col.slug].title } else { $Col.title }
    $shortStr = if ($isEn -and $colEnMeta.ContainsKey($Col.slug)) { $colEnMeta[$Col.slug].short } else { $Col.short }
    $descStr  = if ($isEn -and $colEnMeta.ContainsKey($Col.slug)) { $colEnMeta[$Col.slug].desc } else { $Col.desc }
    $titleEsc = Escape-Html $titleStr
    $shortEsc = Escape-Html $shortStr
    $descEsc  = Escape-Html $descStr
    $colDisc  = [int]$Col.disc

    $ogImg = "$SiteBaseUrl/og-image.jpg"
    foreach ($si in $ShownItems) {
        $candOg = Resolve-OgImageUrl -RawUrl $si.img -BaseUrl $SiteBaseUrl
        if ($candOg -and $candOg -ne "$SiteBaseUrl/og-image.jpg") { $ogImg = $candOg; break }
    }

    $hubHref   = if ($isEn) { "../" } else { "../" }
    $homeHref  = if ($isEn) { "../../" } else { "../../" }
    $prodPref  = if ($isEn) { "../../../p/" } else { "../../p/" }
    $guidePref = if ($isEn) { "../../cam-nang/" } else { "../../cam-nang/" }
    $hubAbsUrl = if ($isEn) { "$SiteBaseUrl/en/bo-suu-tap/" } else { "$SiteBaseUrl/bo-suu-tap/" }
    $homeAbsUrl = if ($isEn) { "$SiteBaseUrl/en/" } else { "$SiteBaseUrl/" }

    # Editorial 300-600 words section
    $introHtml = if ($langBlock -and $langBlock.intro_html) { $langBlock.intro_html } else { "<p>$descEsc</p>" }

    # "Nen chon dia nao" (3-5 picks)
    $picksHtml = ""
    if ($langBlock -and $langBlock.picks -and $langBlock.picks.Count -gt 0) {
        $pCards = ($langBlock.picks | ForEach-Object {
            $pk = $_
            $found = if ($itemBySlug.ContainsKey($pk.slug)) { $itemBySlug[$pk.slug] } else { $null }
            $pPrice = if ($found -and $found.p -gt 0) { "$($found.p.ToString('N0')) đ" } else { if ($isEn) { "Contact" } else { "Liên hệ" } }
            "<a class='pick-card' href='$prodPref$($pk.slug)/'><div class='pick-head'><span class='pick-title'>$(Escape-Html $pk.title)</span><span class='pick-price'>$pPrice</span></div><div class='pick-art'>$(Escape-Html $pk.artist)</div><div class='pick-reason'>$(Escape-Html $pk.reason)</div></a>"
        }) -join ""
        $picksHead = if ($isEn) { "🎯 Which Records to Pick First" } else { "🎯 Nên chọn đĩa nào trong bộ sưu tập này?" }
        $picksHtml = "<section class='box'><h2>$picksHead</h2><div class='picks-grid'>$pCards</div></section>"
    }

    # Product cards grid
    $itemCardsHtml = ($ShownItems | ForEach-Object {
        $fbUid = "c$($LangCode)$($Col.utm.Substring(0,[Math]::Min(5,$Col.utm.Length)))$($_.id)"
        $imgSrc = Resolve-MediaSrc -RawUrl $_.img -RelPrefix $RelToRoot
        $imgAlt = if ($_.PSObject.Properties['alt'] -and $_.alt) { $_.alt } else { "$($_.a) - $($_.t)" }
        $imgTag = if ($imgSrc) { "<img src='$(Escape-Html $imgSrc)' alt='$(Escape-Html $imgAlt)' loading='lazy' decoding='async' onerror=`"this.style.display='none';this.nextElementSibling.style.display='flex';`">$(Get-VinylFallbackSvg -Title $_.t -Artist $_.a -Fmt $_.f -Uid $fbUid -Hidden $true)" } else { Get-VinylFallbackSvg -Title $_.t -Artist $_.a -Fmt $_.f -Uid $fbUid -Hidden $false }
        $pTxt = if ($_.p -gt 0) { "$($_.p.ToString('N0')) đ" } else { if ($isEn) { "Contact" } else { "Liên hệ" } }
        $oldTxt = if ($_.p_orig -gt $_.p -and $_.p -gt 0) { "<span class='old'>$($_.p_orig.ToString('N0')) đ</span>" } else { "" }
        $condDisp = if ($isEn) { Get-CondDisplayEn $_.cond } else { Get-CondDisplayVi $_.cond }
        $stDisp   = if ($isEn) { Get-StatusDisplayEn $_.s } else { Get-StatusDisplayVi $_.s }
        $wTag = if ($_.PSObject.Properties['w'] -and $_.w) { " • $(Escape-Html $_.w)" } else { "" }
        "<a class='prod-card' href='$prodPref$($_.slug)/'><div class='thumb'>$imgTag</div><div class='p-body'><div class='p-title'>$(Escape-Html $_.t)</div><div class='p-art'>$(Escape-Html $_.a)</div><div class='p-meta'>$(Escape-Html $condDisp) • $(Escape-Html $stDisp)$wTag</div><div class='p-price'>$oldTxt <strong>$pTxt</strong></div></div></a>"
    }) -join ""

    $gridSectionHtml = if ($ShownItems.Count -gt 0) {
        $gridHead = if ($isEn) { "💿 Featured Titles in This Collection ($($ShownItems.Count))" } else { "💿 Danh sách đĩa trong bộ sưu tập ($($ShownItems.Count) ấn phẩm sẵn hàng &amp; Pre-order)" }
        "<section class='box'><h2>$gridHead</h2><div class='grid'>$itemCardsHtml</div></section>"
    } else {
        $emptyMsg = if ($isEn) { "This collector batch is currently awaiting restock. Check our recommended picks above or message Zalo 09323.13918 / WhatsApp +84 932 313 918 for priority reservation." } else { "Đợt đĩa hiện tại đang chờ hàng về tiếp — bạn có thể xem các tựa đĩa nổi bật ở mục ${lq}Nên chọn đĩa nào${rq} phía trên hoặc nhắn Zalo 09323.13918 để đăng ký giữ suất ưu tiên ngay khi về kho." }
        "<section class='box'><p class='lead' style='margin:0;'>$emptyMsg</p></section>"
    }

    # Collection-specific FAQs (4-6 items) + FAQPage schema
    $faqHtml = ""
    $faqSchemaBlock = ""
    if ($langBlock -and $langBlock.faqs -and $langBlock.faqs.Count -gt 0) {
        $fIdx = 0
        $fItems = ($langBlock.faqs | ForEach-Object {
            $op = if ($fIdx -eq 0) { " open" } else { "" }
            $fIdx++
            "<details class='faq-item'$op><summary>$(Escape-Html $_.q)</summary><p>$(Escape-Html $_.a)</p></details>"
        }) -join ""
        $fHead = if ($isEn) { "❓ Frequently Asked Questions – $shortEsc" } else { "❓ Câu hỏi thường gặp về Bộ sưu tập $shortEsc" }
        $faqHtml = "<section class='box'><h2>$fHead</h2>$fItems</section>"
        $fJson = ($langBlock.faqs | ForEach-Object {
            "{ `"@type`": `"Question`", `"name`": `"$(Escape-JsonStr $_.q)`", `"acceptedAnswer`": { `"@type`": `"Answer`", `"text`": `"$(Escape-JsonStr $_.a)`" } }"
        }) -join ",`n        "
        $faqSchemaBlock = ",`n      { `"@type`": `"FAQPage`", `"mainEntity`": [`n        $fJson`n      ] }"
    }

    # Related guides internal links
    $relGuidesHtml = ""
    if ($colContent -and $colContent.related_guides) {
        $gCards = ($colContent.related_guides | ForEach-Object {
            $gObj = $guideBySlug[$_]
            if ($gObj) {
                $gl = if ($isEn) { $gObj.en } else { $gObj.vi }
                "<a class='up-card' href='$guidePref$($gObj.slug)/'><strong>$($gObj.icon) $(Escape-Html $gl.short)</strong><small style='color:#6F5139;'>$(Escape-Html $gl.sub)</small></a>"
            }
        }) -join ""
        if ($gCards) {
            $gHead = if ($isEn) { "📖 Related Analog Audio Guides" } else { "📖 Bài viết Cẩm nang Analog Audio liên quan" }
            $relGuidesHtml = "<section class='box'><h2>$gHead</h2><div class='up-grid'>$gCards</div></section>"
        }
    }

    # Other collections
    $otherColsHtml = ($collectionMeta | Where-Object { $_.slug -ne $Col.slug } | ForEach-Object {
        $oTitle = if ($isEn -and $colEnMeta.ContainsKey($_.slug)) { $colEnMeta[$_.slug].short } else { $_.short }
        "<a class='col-chip' href='../$($_.slug)/'>$(Escape-Html $oTitle) (-$($_.disc)%)</a>"
    }) -join ""

    # Combo banner & CTAs
    $comboBannerHtml = ""
    $colCtaHtml = ""
    if ($Col.slug -eq "bo-suu-tap-quynh-anh-bk-production" -and $ShownItems.Count -gt 0) {
        $sumOrig = 0
        foreach ($ci in $ShownItems) { $sumOrig += [int]$ci.p_orig }
        $comboFinal = [int][Math]::Round($sumOrig * 0.92)
        $comboSave = $sumOrig - $comboFinal
        $comboSkus = ($ShownItems | ForEach-Object { $_.sku }) -join ","
        $comboTitles = ($ShownItems | ForEach-Object { $_.t }) -join ", "
        $comboMsg = "Chào Hue Sound Express, mình muốn đặt Full Combo $($ShownItems.Count) đĩa than Bộ sưu tập Quỳnh Anh – BK Production (giảm 8% còn $($comboFinal.ToString('N0')) đ): $comboTitles."
        $comboWaUrl = "https://wa.me/84932313918?text=$([Uri]::EscapeDataString($comboMsg))"
        $comboTitleTxt = if ($isEn) { "🎁 Quynh Anh – BK Production Full Set Offer (8% OFF)" } else { "🎁 Ưu đãi Bộ sưu tập Quỳnh Anh – BK Production (Giảm 8%)" }
        $comboSubTxt   = if ($isEn) { "Save <strong>8%</strong> on all $($ShownItems.Count) vinyl LPs • List total <span style='text-decoration:line-through;'>$($sumOrig.ToString('N0')) đ</span> (Save <strong>-$($comboSave.ToString('N0')) đ</strong>)" } else { "Ưu đãi giảm ngay <strong>8%</strong> khi mua cùng trọn bộ $($ShownItems.Count) đĩa than Quỳnh Anh • Tổng niêm yết <span style='text-decoration:line-through;'>$($sumOrig.ToString('N0')) đ</span> (Tiết kiệm <strong>-$($comboSave.ToString('N0')) đ</strong>)" }
        $comboBannerHtml = "<div style='margin:0 0 14px;padding:14px 16px;border-radius:12px;background:rgba(181,84,31,.11);border:1px solid rgba(181,84,31,.35);display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:12px;'><div><div style='font-size:12px;font-weight:800;color:#8C3A12;text-transform:uppercase;letter-spacing:.04em;'>$comboTitleTxt</div><div style='font-size:12.5px;color:#6F5139;margin-top:2px;'>$comboSubTxt</div></div><div style='font-size:22px;font-weight:800;color:#B5541F;'>$($comboFinal.ToString('N0')) đ</div></div>"
        $addLbl = if ($isEn) { "+ Add Full $($ShownItems.Count)-LP Set (-8%) to Cart / Contact" } else { "+ Thêm Full Combo $($ShownItems.Count) đĩa (-8%) vào Giỏ / Liên hệ" }
        $zaloLbl = if ($isEn) { "💬 Order Set (-8%) via Zalo" } else { "💬 Đặt Bộ Sưu Tập (-8%) qua Zalo" }
        $waLbl = if ($isEn) { "💬 Order via WhatsApp" } else { "💬 Đặt qua WhatsApp" }
        $colCtaHtml = "<a class='btn' href='$homeHref?combo=$([Uri]::EscapeDataString($comboSkus))'>$addLbl</a><a class='btn btn-zalo' href='https://zalo.me/0932313918' target='_blank' rel='noopener noreferrer'>$zaloLbl</a><a class='btn btn-wa' href='$comboWaUrl' target='_blank' rel='noopener noreferrer'>$waLbl</a>"
    } else {
        $bHead = if ($isEn) { "🎁 $shortEsc Collection Bundle – Save $colDisc%" } else { "🎁 Ưu đãi Bộ sưu tập $shortEsc – Giảm ngay $colDisc%" }
        $bSub  = if ($isEn) { "Save an extra <strong>$colDisc%</strong> when bundling 2+ titles in this collection • Message Zalo 09323.13918 or WhatsApp +84 932 313 918 for pairing advice &amp; instant PDF quotes." } else { "Áp dụng giảm thêm <strong>$colDisc%</strong> khi mua combo từ 2 đĩa trở lên trong Bộ sưu tập này • Nhắn Zalo 09323.13918 để được phối chọn &amp; xuất báo giá nhanh." }
        $comboBannerHtml = "<div style='margin:0 0 14px;padding:13px 16px;border-radius:12px;background:rgba(181,84,31,.10);border:1px solid rgba(181,84,31,.32);display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:10px;'><div><div style='font-size:12px;font-weight:800;color:#8C3A12;text-transform:uppercase;letter-spacing:.04em;'>$bHead</div><div style='font-size:12.5px;color:#6F5139;margin-top:2px;'>$bSub</div></div><div style='font-size:20px;font-weight:800;color:#B5541F;'>-$colDisc%</div></div>"
        $zaloLbl = if ($isEn) { "💬 Order Collection (-$colDisc%) via Zalo" } else { "💬 Đặt Bộ Sưu Tập (-$colDisc%) qua Zalo (09323.13918)" }
        $waLbl = if ($isEn) { "💬 Order via WhatsApp" } else { "💬 Đặt qua WhatsApp" }
        $waMsg = if ($isEn) { "Hello Hue Sound Express, I am interested in the $shortStr collection (-$colDisc% bundle): $SelfUrl" } else { "Chào Hue Sound Express, mình muốn đặt ưu đãi giảm $colDisc% khi mua cùng Bộ sưu tập $($Col.short) ($SelfUrl)." }
        $colCtaHtml = "<a class='btn btn-zalo' href='https://zalo.me/0932313918' target='_blank' rel='noopener noreferrer'>$zaloLbl</a><a class='btn btn-wa' href='https://wa.me/84932313918?text=$([Uri]::EscapeDataString($waMsg))' target='_blank' rel='noopener noreferrer'>$waLbl</a>"
    }

    $listJson = ($ShownItems | Select-Object -First 15 | ForEach-Object -Begin { $pos = 1 } -Process {
        $u = "$SiteBaseUrl/p/$($_.slug)/"
        "{ `"@type`": `"ListItem`", `"position`": $pos, `"url`": `"$u`", `"name`": `"$(Escape-JsonStr "$($_.a) - $($_.t)")`" }"
        $pos++
    }) -join ",`n          "

    $ogLocale = if ($isEn) { "en_US" } else { "vi_VN" }
    $backTxt  = if ($isEn) { "← Back to Hue Sound Express" } else { "← Quay lại Phòng Nghe Số Hue Sound Express" }
    $hubLabel = if ($isEn) { "Collections" } else { "Bộ sưu tập" }
    $homeLbl  = if ($isEn) { "Home" } else { "Trang chủ" }
    $langSwHtml = if ($isEn) { "<a class='lang-pill' href='$AltViUrl' hreflang='vi'>🇻🇳 Tiếng Việt</a>" } else { "<a class='lang-pill' href='$AltEnUrl' hreflang='en'>🇬🇧 English</a>" }
    $otherHead = if ($isEn) { "✨ Explore Other Curated Analog Audio Collections" } else { "✨ Khám phá các Bộ Sưu Tập Analog Audio khác" }
    $footerTxt = if ($isEn) { "© 2026 Hue Sound Express – Where sound finds its color • Analog Audio • Hotline/Zalo: 09323.13918 • WhatsApp: +84 932 313 918" } else { "© 2026 Hue Sound Express – Where sound finds its color • Analog Audio • Hotline/Zalo: 09323.13918" }

    $cHtml = @"
<!DOCTYPE html>
<html lang="$LangCode">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$titleEsc | Hue Sound Express</title>
  <meta name="description" content="$descEsc">
  <meta name="theme-color" content="#E8D9B6">
  <link rel="canonical" href="$SelfUrl">
  <link rel="alternate" hreflang="vi" href="$AltViUrl">
  <link rel="alternate" hreflang="en" href="$AltEnUrl">
  <link rel="alternate" hreflang="x-default" href="$AltViUrl">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="Hue Sound Express">
  <meta property="og:locale" content="$ogLocale">
  <meta property="og:title" content="$titleEsc | Hue Sound Express">
  <meta property="og:description" content="$descEsc">
  <meta property="og:url" content="$SelfUrl">
  <meta property="og:image" content="$ogImg">
  <meta property="og:image:alt" content="$titleEsc – Hue Sound Express">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="$titleEsc | Hue Sound Express">
  <meta name="twitter:description" content="$descEsc">
  <meta name="twitter:image" content="$ogImg">
  <link rel="icon" href="$faviconHref">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,500;0,600;1,400&family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@graph": [
      $orgSchemaJson,
      {
        "@type": "BreadcrumbList",
        "itemListElement": [
          { "@type": "ListItem", "position": 1, "name": "$homeLbl", "item": "$homeAbsUrl" },
          { "@type": "ListItem", "position": 2, "name": "$hubLabel", "item": "$hubAbsUrl" },
          { "@type": "ListItem", "position": 3, "name": "$(Escape-JsonStr $shortStr)", "item": "$SelfUrl" }
        ]
      },
      {
        "@type": "CollectionPage",
        "name": "$(Escape-JsonStr $titleStr)",
        "description": "$(Escape-JsonStr $descStr)",
        "url": "$SelfUrl",
        "inLanguage": "$LangCode",
        "mainEntity": {
          "@type": "ItemList",
          "numberOfItems": $($ShownItems.Count),
          "itemListElement": [
          $listJson
          ]
        }
      }$faqSchemaBlock
    ]
  }
  </script>
  <style>
$(Get-EditorialCss)
  </style>
</head>
<body>
  <div class="wrap">
    <div class="topbar">
      <a class="back" href="$homeHref">$backTxt</a>
      <div class="topbar-right">
        <a class="back" href="$hubHref">✨ $hubLabel</a>
        $langSwHtml
      </div>
    </div>
    <nav class="crumb" aria-label="Breadcrumb">
      <a href="$homeHref">$homeLbl</a> › <a href="$hubHref">$hubLabel</a> › <span>$shortEsc</span>
    </nav>
    <header class="hero-col">
      <h1>$titleEsc</h1>
      <p class="lead">$descEsc</p>
      $comboBannerHtml
      <div class="cta-bar">$colCtaHtml</div>
    </header>
    <article class="box editorial">
      $introHtml
    </article>
    $picksHtml
    $gridSectionHtml
    $faqHtml
    $relGuidesHtml
    <section class="box">
      <h2>$otherHead</h2>
      <div class="col-chips">$otherColsHtml</div>
    </section>
    <footer>$footerTxt</footer>
  </div>
</body>
</html>
"@
    [System.IO.File]::WriteAllText((Join-Path $OutDir "index.html"), $cHtml, $utf8NoBom)
}

function Write-CollectionsHubPage {
    param([string]$LangCode, [string]$OutDir, [string]$SelfUrl, [string]$AltViUrl, [string]$AltEnUrl, [string]$HomeHref, [string]$GuideHubHref)
    if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }
    $isEn = ($LangCode -eq "en")
    $h1 = if ($isEn) { "Curated Analog Audio & Vinyl Collections – Hue Sound Express" } else { "Danh Sách Bộ Sưu Tập Đĩa Than & Analog Audio Theo Chủ Đề" }
    $desc = if ($isEn) { "Explore 13 curated vinyl LP, CD, and beginner turntable collections at Hue Sound Express with 5%–8% bundle discounts, expert listening guides, and 3-layer nationwide shipping." } else { "Khám phá trọn bộ 13 Bộ Sưu Tập đĩa than (Vinyl LP), đĩa CD và mâm than tuyển chọn theo chủ đề tại Hue Sound Express: Nhạc Tết, Giáng Sinh, Trịnh Công Sơn, Quỳnh Anh – BK Production (-8%), Studio Ghibli, Bolero, Tình khúc 1954–1975, Jazz Audiophile & Quà tặng cao cấp." }
    $homeLbl = if ($isEn) { "Home" } else { "Trang chủ" }
    $hubLbl  = if ($isEn) { "Collections" } else { "Bộ sưu tập" }
    $guideLbl = if ($isEn) { "Analog Guides & FAQs" } else { "Cẩm nang & FAQ" }
    $ogLocale = if ($isEn) { "en_US" } else { "vi_VN" }
    $langSwHtml = if ($isEn) { "<a class='lang-pill' href='$AltViUrl' hreflang='vi'>🇻🇳 Tiếng Việt</a>" } else { "<a class='lang-pill' href='$AltEnUrl' hreflang='en'>🇬🇧 English</a>" }
    $homeAbsUrl = if ($isEn) { "$SiteBaseUrl/en/" } else { "$SiteBaseUrl/" }

    $cards = ($collectionMeta | ForEach-Object {
        $cTitle = if ($isEn -and $colEnMeta.ContainsKey($_.slug)) { $colEnMeta[$_.slug].title } else { $_.title }
        $cDesc  = if ($isEn -and $colEnMeta.ContainsKey($_.slug)) { $colEnMeta[$_.slug].desc } else { $_.desc }
        $cnt = if ($newColCounts.ContainsKey($_.slug)) { $newColCounts[$_.slug] } else { 0 }
        $badge = if ($isEn) { "Save $($_.disc)% • $cnt titles" } else { "Giảm $($_.disc)% • $cnt ấn phẩm" }
        "<a class='hub-card' href='$($_.slug)/'><span class='hub-badge'>$badge</span><strong>$(Escape-Html $cTitle)</strong><p>$(Escape-Html $cDesc)</p></a>"
    }) -join ""

    $listJson = ($collectionMeta | ForEach-Object -Begin { $pos = 1 } -Process {
        $u = if ($isEn) { "$SiteBaseUrl/en/bo-suu-tap/$($_.slug)/" } else { "$SiteBaseUrl/bo-suu-tap/$($_.slug)/" }
        $nm = if ($isEn -and $colEnMeta.ContainsKey($_.slug)) { $colEnMeta[$_.slug].title } else { $_.title }
        "{ `"@type`": `"ListItem`", `"position`": $pos, `"url`": `"$u`", `"name`": `"$(Escape-JsonStr $nm)`" }"
        $pos++
    }) -join ",`n          "

    $introP = if ($isEn) {
        "<p>Every collection at <strong>Hue Sound Express</strong> is hand-curated by theme, sonic mood, and gifting occasion — complete with first-spin recommendations, transparent Goldmine grading, and automatic <strong>5%–8% bundle savings</strong>. Click any collection below to read our full listening guide and browse live in-stock &amp; pre-order pressings.</p>"
    } else {
        "<p>Mỗi <strong>Bộ Sưu Tập Analog Audio</strong> tại <strong>Hue Sound Express</strong> được biên tập riêng theo chủ đề âm nhạc, không gian thưởng thức và nhu cầu làm quà tặng — đi kèm bài giới thiệu chi tiết, gợi ý <strong>Nên chọn đĩa nào đầu tiên</strong>, giải đáp FAQ chuyên sâu và ưu đãi <strong>giảm ngay 5%–8%</strong> khi mua cùng bộ sưu tập. Tất cả đĩa than đều được phân loại minh bạch theo chuẩn Goldmine Grading Standard và đóng gói 3 lớp chống rách mép toàn quốc.</p>"
    }

    $html = @"
<!DOCTYPE html>
<html lang="$LangCode">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$(Escape-Html $h1) | Hue Sound Express</title>
  <meta name="description" content="$(Escape-Html $desc)">
  <meta name="theme-color" content="#E8D9B6">
  <link rel="canonical" href="$SelfUrl">
  <link rel="alternate" hreflang="vi" href="$AltViUrl">
  <link rel="alternate" hreflang="en" href="$AltEnUrl">
  <link rel="alternate" hreflang="x-default" href="$AltViUrl">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="Hue Sound Express">
  <meta property="og:locale" content="$ogLocale">
  <meta property="og:title" content="$(Escape-Html $h1)">
  <meta property="og:description" content="$(Escape-Html $desc)">
  <meta property="og:url" content="$SelfUrl">
  <meta property="og:image" content="$SiteBaseUrl/og-image.jpg">
  <meta name="twitter:card" content="summary_large_image">
  <link rel="icon" href="$faviconHref">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,500;0,600;1,400&family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@graph": [
      $orgSchemaJson,
      {
        "@type": "BreadcrumbList",
        "itemListElement": [
          { "@type": "ListItem", "position": 1, "name": "$homeLbl", "item": "$homeAbsUrl" },
          { "@type": "ListItem", "position": 2, "name": "$hubLbl", "item": "$SelfUrl" }
        ]
      },
      {
        "@type": "CollectionPage",
        "name": "$(Escape-JsonStr $h1)",
        "description": "$(Escape-JsonStr $desc)",
        "url": "$SelfUrl",
        "mainEntity": {
          "@type": "ItemList",
          "numberOfItems": $($collectionMeta.Count),
          "itemListElement": [
          $listJson
          ]
        }
      }
    ]
  }
  </script>
  <style>
$(Get-EditorialCss)
  </style>
</head>
<body>
  <div class="wrap">
    <div class="topbar">
      <a class="back" href="$HomeHref">← $homeLbl – Hue Sound Express</a>
      <div class="topbar-right">
        <a class="back" href="$GuideHubHref">📖 $guideLbl</a>
        $langSwHtml
      </div>
    </div>
    <nav class="crumb" aria-label="Breadcrumb">
      <a href="$HomeHref">$homeLbl</a> › <span>$hubLbl</span>
    </nav>
    <header class="hero-col editorial">
      <h1>$(Escape-Html $h1)</h1>
      $introP
    </header>
    <section class="hub-grid">$cards</section>
    <footer>© 2026 Hue Sound Express – Where sound finds its color • Analog Audio • Hotline/Zalo: 09323.13918</footer>
  </div>
</body>
</html>
"@
    [System.IO.File]::WriteAllText((Join-Path $OutDir "index.html"), $html, $utf8NoBom)
}

function Write-GuidePage {
    param(
        $GuideObj,
        [string]$LangCode,
        [string]$OutDir,
        [string]$SelfUrl,
        [string]$AltViUrl,
        [string]$AltEnUrl
    )
    if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }
    $isEn = ($LangCode -eq "en")
    $gl = if ($isEn) { $GuideObj.en } else { $GuideObj.vi }
    $titleEsc = Escape-Html $gl.title
    $descEsc  = Escape-Html $gl.desc
    $ogLocale = if ($isEn) { "en_US" } else { "vi_VN" }
    $homeHref = "../../"
    $hubHref  = "../"
    $prodPref = if ($isEn) { "../../../p/" } else { "../../p/" }
    $colPref  = "../../bo-suu-tap/"
    $homeAbsUrl = if ($isEn) { "$SiteBaseUrl/en/" } else { "$SiteBaseUrl/" }
    $hubAbsUrl  = if ($isEn) { "$SiteBaseUrl/en/cam-nang/" } else { "$SiteBaseUrl/cam-nang/" }
    $homeLbl  = if ($isEn) { "Home" } else { "Trang chủ" }
    $hubLbl   = if ($isEn) { "Analog Guides" } else { "Cẩm nang" }
    $langSwHtml = if ($isEn) { "<a class='lang-pill' href='$AltViUrl' hreflang='vi'>🇻🇳 Tiếng Việt</a>" } else { "<a class='lang-pill' href='$AltEnUrl' hreflang='en'>🇬🇧 English</a>" }

    # Related products
    $relItems = New-Object System.Collections.ArrayList
    foreach ($sk in $GuideObj.related_skus) {
        if ($itemBySku.ContainsKey($sk)) { [void]$relItems.Add($itemBySku[$sk]) }
    }
    if ($relItems.Count -lt 4) {
        foreach ($vi in ($vinylLookup | Select-Object -First (6 - $relItems.Count))) {
            [void]$relItems.Add($vi)
        }
    }
    $relCards = ($relItems | Select-Object -First 6 | ForEach-Object {
        $pStr = if ($_.p -gt 0) { "$($_.p.ToString('N0')) đ" } else { if ($isEn) { "Contact" } else { "Liên hệ" } }
        "<a class='up-card' href='$prodPref$($_.slug)/'><strong>$(Escape-Html $_.t)</strong><small style='color:#6F5139;'>$(Escape-Html $_.a)</small><span>$pStr</span></a>"
    }) -join ""

    # Related collections
    $relColChips = ($GuideObj.related_cols | ForEach-Object {
        $slugC = $_
        $cm = $collectionMeta | Where-Object { $_.slug -eq $slugC } | Select-Object -First 1
        if ($cm) {
            $lbl = if ($isEn -and $colEnMeta.ContainsKey($slugC)) { $colEnMeta[$slugC].short } else { $cm.short }
            "<a class='col-chip' href='$colPref$slugC/'>✨ $(Escape-Html $lbl) (-$($cm.disc)%)</a>"
        }
    }) -join ""

    # Guide FAQs + FAQPage JSON-LD
    $faqHtml = ""
    $faqSchemaBlock = ""
    if ($gl.faqs -and $gl.faqs.Count -gt 0) {
        $fIdx = 0
        $fItems = ($gl.faqs | ForEach-Object {
            $op = if ($fIdx -eq 0) { " open" } else { "" }
            $fIdx++
            "<details class='faq-item'$op><summary>$(Escape-Html $_.q)</summary><p>$(Escape-Html $_.a)</p></details>"
        }) -join ""
        $fHead = if ($isEn) { "❓ Quick Answers (FAQ)" } else { "❓ Giải đáp nhanh (FAQ)" }
        $faqHtml = "<section class='box'><h2>$fHead</h2>$fItems</section>"
        $fJson = ($gl.faqs | ForEach-Object {
            "{ `"@type`": `"Question`", `"name`": `"$(Escape-JsonStr $_.q)`", `"acceptedAnswer`": { `"@type`": `"Answer`", `"text`": `"$(Escape-JsonStr $_.a)`" } }"
        }) -join ",`n        "
        $faqSchemaBlock = ",`n      { `"@type`": `"FAQPage`", `"mainEntity`": [`n        $fJson`n      ] }"
    }

    $otherLinks = ($guideContentList | Where-Object { $_.slug -ne $GuideObj.slug } | ForEach-Object {
        $ol = if ($isEn) { $_.en } else { $_.vi }
        "<li><a href='../$($_.slug)/'>$($_.icon) $(Escape-Html $ol.title)</a></li>"
    }) -join ""

    $metaLine = if ($isEn) { "Written by <strong>Hue Sound Vinyl Care</strong> • Updated $todayIso" } else { "Biên soạn bởi <strong>Hue Sound Vinyl Care</strong> • Cập nhật $todayIso" }
    $ctaZalo  = if ($isEn) { "💬 Technical Advice via Zalo (09323.13918)" } else { "💬 Tư vấn kỹ thuật qua Zalo (09323.13918)" }
    $relProdH = if ($isEn) { "🎵 Related Products at Hue Sound Express" } else { "🎵 Sản phẩm liên quan tại Hue Sound Express" }
    $relColH  = if ($isEn) { "✨ Related Curated Collections" } else { "✨ Bộ sưu tập Analog Audio liên quan" }
    $otherH   = if ($isEn) { "📖 More Analog Audio Guides & FAQs" } else { "📖 Các bài Cẩm nang &amp; FAQ Analog Audio khác" }

    $gHtml = @"
<!DOCTYPE html>
<html lang="$LangCode">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$titleEsc | Hue Sound Express</title>
  <meta name="description" content="$descEsc">
  <meta name="theme-color" content="#E8D9B6">
  <link rel="canonical" href="$SelfUrl">
  <link rel="alternate" hreflang="vi" href="$AltViUrl">
  <link rel="alternate" hreflang="en" href="$AltEnUrl">
  <link rel="alternate" hreflang="x-default" href="$AltViUrl">
  <meta property="og:type" content="article">
  <meta property="og:site_name" content="Hue Sound Express">
  <meta property="og:locale" content="$ogLocale">
  <meta property="og:title" content="$titleEsc | Hue Sound Express">
  <meta property="og:description" content="$descEsc">
  <meta property="og:url" content="$SelfUrl">
  <meta property="og:image" content="$SiteBaseUrl/og-image.jpg">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="$titleEsc | Hue Sound Express">
  <meta name="twitter:description" content="$descEsc">
  <meta name="twitter:image" content="$SiteBaseUrl/og-image.jpg">
  <link rel="icon" href="$faviconHref">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,500;0,600;1,400&family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@graph": [
      $orgSchemaJson,
      {
        "@type": "BreadcrumbList",
        "itemListElement": [
          { "@type": "ListItem", "position": 1, "name": "$homeLbl", "item": "$homeAbsUrl" },
          { "@type": "ListItem", "position": 2, "name": "$hubLbl", "item": "$hubAbsUrl" },
          { "@type": "ListItem", "position": 3, "name": "$(Escape-JsonStr $gl.title)", "item": "$SelfUrl" }
        ]
      },
      {
        "@type": "Article",
        "headline": "$(Escape-JsonStr $gl.title)",
        "description": "$(Escape-JsonStr $gl.desc)",
        "image": "$SiteBaseUrl/og-image.jpg",
        "datePublished": "2026-11-21",
        "dateModified": "$todayIso",
        "inLanguage": "$LangCode",
        "author": { "@type": "Organization", "name": "Hue Sound Express – Hue Sound Vinyl Care", "url": "$SiteBaseUrl/" },
        "publisher": { "@id": "$SiteBaseUrl/#organization" },
        "mainEntityOfPage": "$SelfUrl"
      }$faqSchemaBlock
    ]
  }
  </script>
  <style>
$(Get-EditorialCss)
  </style>
</head>
<body>
  <div class="wrap-narrow">
    <div class="topbar">
      <a class="back" href="$homeHref">← $homeLbl – Hue Sound Express</a>
      <div class="topbar-right">
        <a class="back" href="$hubHref">📖 $hubLbl</a>
        $langSwHtml
      </div>
    </div>
    <nav class="crumb" aria-label="Breadcrumb">
      <a href="$homeHref">$homeLbl</a> › <a href="$hubHref">$hubLbl</a> › <span>$(Escape-Html $gl.short)</span>
    </nav>
    <article class="article-box">
      <h1>$titleEsc</h1>
      <div class="meta">$metaLine</div>
      $($gl.body)
      <div class="cta-bar">
        <a class="btn btn-zalo" href="https://zalo.me/0932313918" target="_blank" rel="noopener noreferrer">$ctaZalo</a>
        <a class="btn btn-wa" href="https://wa.me/84932313918" target="_blank" rel="noopener noreferrer">💬 WhatsApp</a>
      </div>
    </article>
    $faqHtml
    <section class="box">
      <h2>$relProdH</h2>
      <div class="up-grid">$relCards</div>
    </section>
    <section class="box">
      <h2>$relColH</h2>
      <div class="col-chips">$relColChips</div>
    </section>
    <section class="box">
      <h2>$otherH</h2>
      <ul class="other-list">$otherLinks</ul>
    </section>
    <footer>© 2026 Hue Sound Express – Where sound finds its color • Analog Audio • Hotline/Zalo: 09323.13918</footer>
  </div>
</body>
</html>
"@
    [System.IO.File]::WriteAllText((Join-Path $OutDir "index.html"), $gHtml, $utf8NoBom)
}

function Write-GuidesHubPage {
    param([string]$LangCode, [string]$OutDir, [string]$SelfUrl, [string]$AltViUrl, [string]$AltEnUrl, [string]$HomeHref, [string]$ColHubHref)
    if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }
    $isEn = ($LangCode -eq "en")
    $h1 = if ($isEn) { "Analog Audio Guides, Vinyl Care & FAQs – Hue Sound Vinyl Care" } else { "Cẩm Nang Analog Audio, FAQ & Hue Sound Vinyl Care" }
    $desc = if ($isEn) { "In-depth vinyl care guides and FAQs by Hue Sound Vinyl Care: tropical climate storage, cleaning new sealed LPs, 3-layer shipping, choosing your first turntable, MM vs MC cartridges, and Goldmine grading." } else { "Trọn bộ cẩm nang chuyên sâu & câu hỏi thường gặp từ Hue Sound Vinyl Care: bảo quản đĩa than mùa nồm ẩm Việt Nam, rửa đĩa mới nguyên seal, đóng gói 3 lớp đi tỉnh, chọn mâm than đầu tiên, phân biệt kim MM/MC và thang Goldmine Grading." }
    $homeLbl = if ($isEn) { "Home" } else { "Trang chủ" }
    $hubLbl  = if ($isEn) { "Analog Guides" } else { "Cẩm nang" }
    $colLbl  = if ($isEn) { "Collections" } else { "Bộ sưu tập" }
    $ogLocale = if ($isEn) { "en_US" } else { "vi_VN" }
    $langSwHtml = if ($isEn) { "<a class='lang-pill' href='$AltViUrl' hreflang='vi'>🇻🇳 Tiếng Việt</a>" } else { "<a class='lang-pill' href='$AltEnUrl' hreflang='en'>🇬🇧 English</a>" }
    $homeAbsUrl = if ($isEn) { "$SiteBaseUrl/en/" } else { "$SiteBaseUrl/" }

    $cards = ($guideContentList | ForEach-Object {
        $gl = if ($isEn) { $_.en } else { $_.vi }
        "<a class='hub-card' href='$($_.slug)/'><span class='hub-badge'>$($_.icon) Hue Sound Vinyl Care</span><strong>$(Escape-Html $gl.title)</strong><p>$(Escape-Html $gl.desc)</p></a>"
    }) -join ""

    $allFaqs = New-Object System.Collections.ArrayList
    foreach ($gObj in $guideContentList) {
        $gl = if ($isEn) { $gObj.en } else { $gObj.vi }
        if ($gl.faqs -and $gl.faqs.Count -gt 0) {
            [void]$allFaqs.Add([PSCustomObject]@{ q = $gl.faqs[0].q; a = $gl.faqs[0].a; slug = $gObj.slug })
        }
    }
    $fIdx = 0
    $faqDetails = ($allFaqs | ForEach-Object {
        $op = if ($fIdx -eq 0) { " open" } else { "" }
        $fIdx++
        $moreTxt = if ($isEn) { "Read full guide →" } else { "Đọc bài viết chi tiết →" }
        "<details class='faq-item'$op><summary>$(Escape-Html $_.q)</summary><p>$(Escape-Html $_.a) <a href='$($_.slug)/' style='color:#B5541F;font-weight:700;'>$moreTxt</a></p></details>"
    }) -join ""
    $faqJson = ($allFaqs | ForEach-Object {
        "{ `"@type`": `"Question`", `"name`": `"$(Escape-JsonStr $_.q)`", `"acceptedAnswer`": { `"@type`": `"Answer`", `"text`": `"$(Escape-JsonStr $_.a)`" } }"
    }) -join ",`n        "

    $faqHead = if ($isEn) { "❓ Frequently Asked Questions – Analog Audio & Vinyl Care" } else { "❓ Câu Hỏi Thường Gặp (FAQs) – Analog Audio &amp; Đĩa Than" }
    $colChips = ($collectionMeta | ForEach-Object {
        $lbl = if ($isEn -and $colEnMeta.ContainsKey($_.slug)) { $colEnMeta[$_.slug].short } else { $_.short }
        "<a class='col-chip' href='$ColHubHref$($_.slug)/'>✨ $(Escape-Html $lbl)</a>"
    }) -join ""

    $html = @"
<!DOCTYPE html>
<html lang="$LangCode">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$(Escape-Html $h1) | Hue Sound Express</title>
  <meta name="description" content="$(Escape-Html $desc)">
  <meta name="theme-color" content="#E8D9B6">
  <link rel="canonical" href="$SelfUrl">
  <link rel="alternate" hreflang="vi" href="$AltViUrl">
  <link rel="alternate" hreflang="en" href="$AltEnUrl">
  <link rel="alternate" hreflang="x-default" href="$AltViUrl">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="Hue Sound Express">
  <meta property="og:locale" content="$ogLocale">
  <meta property="og:title" content="$(Escape-Html $h1)">
  <meta property="og:description" content="$(Escape-Html $desc)">
  <meta property="og:url" content="$SelfUrl">
  <meta property="og:image" content="$SiteBaseUrl/og-image.jpg">
  <meta name="twitter:card" content="summary_large_image">
  <link rel="icon" href="$faviconHref">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,500;0,600;1,400&family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@graph": [
      $orgSchemaJson,
      {
        "@type": "BreadcrumbList",
        "itemListElement": [
          { "@type": "ListItem", "position": 1, "name": "$homeLbl", "item": "$homeAbsUrl" },
          { "@type": "ListItem", "position": 2, "name": "$hubLbl", "item": "$SelfUrl" }
        ]
      },
      {
        "@type": "FAQPage",
        "mainEntity": [
        $faqJson
        ]
      }
    ]
  }
  </script>
  <style>
$(Get-EditorialCss)
  </style>
</head>
<body>
  <div class="wrap">
    <div class="topbar">
      <a class="back" href="$HomeHref">← $homeLbl – Hue Sound Express</a>
      <div class="topbar-right">
        <a class="back" href="$ColHubHref">✨ $colLbl</a>
        $langSwHtml
      </div>
    </div>
    <nav class="crumb" aria-label="Breadcrumb">
      <a href="$HomeHref">$homeLbl</a> › <span>$hubLbl</span>
    </nav>
    <header class="hero-col">
      <h1>$(Escape-Html $h1)</h1>
      <p class="lead">$(Escape-Html $desc)</p>
    </header>
    <section class="box">
      <h2>📖 $(if ($isEn) { "In-Depth Articles" } else { "Bài Viết Chuyên Sâu" })</h2>
      <div class="hub-grid">$cards</div>
    </section>
    <section class="box">
      <h2>$faqHead</h2>
      $faqDetails
    </section>
    <section class="box">
      <h2>✨ $(if ($isEn) { "Browse Curated Collections" } else { "Khám phá các Bộ Sưu Tập Analog Audio" })</h2>
      <div class="col-chips">$colChips</div>
    </section>
    <footer>© 2026 Hue Sound Express – Where sound finds its color • Analog Audio • Hotline/Zalo: 09323.13918</footer>
  </div>
</body>
</html>
"@
    [System.IO.File]::WriteAllText((Join-Path $OutDir "index.html"), $html, $utf8NoBom)
}

# === SINH TOAN BO TRANG BO SUU TAP (VI + EN) & HUB ===
$colRootVi = Join-Path (Get-Location) "bo-suu-tap"
$colRootEn = Join-Path (Get-Location) "en\bo-suu-tap"
Write-CollectionsHubPage -LangCode "vi" -OutDir $colRootVi -SelfUrl "$SiteBaseUrl/bo-suu-tap/" -AltViUrl "$SiteBaseUrl/bo-suu-tap/" -AltEnUrl "$SiteBaseUrl/en/bo-suu-tap/" -HomeHref "../" -GuideHubHref "../cam-nang/"
Write-CollectionsHubPage -LangCode "en" -OutDir $colRootEn -SelfUrl "$SiteBaseUrl/en/bo-suu-tap/" -AltViUrl "$SiteBaseUrl/bo-suu-tap/" -AltEnUrl "$SiteBaseUrl/en/bo-suu-tap/" -HomeHref "../" -GuideHubHref "../cam-nang/"

[void]$sm.AppendLine("  <url><loc>$SiteBaseUrl/bo-suu-tap/</loc><lastmod>$todayIso</lastmod><priority>0.92</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$SiteBaseUrl/bo-suu-tap/`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$SiteBaseUrl/en/bo-suu-tap/`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$SiteBaseUrl/bo-suu-tap/`"/></url>")
[void]$sm.AppendLine("  <url><loc>$SiteBaseUrl/en/bo-suu-tap/</loc><lastmod>$todayIso</lastmod><priority>0.85</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$SiteBaseUrl/bo-suu-tap/`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$SiteBaseUrl/en/bo-suu-tap/`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$SiteBaseUrl/bo-suu-tap/`"/></url>")

foreach ($col in $collectionMeta) {
    $shown = @($colShownMap[$col.slug])
    $viUrl = "$SiteBaseUrl/bo-suu-tap/$($col.slug)/"
    $enUrl = "$SiteBaseUrl/en/bo-suu-tap/$($col.slug)/"
    Write-CollectionPage -Col $col -LangCode "vi" -OutDir (Join-Path $colRootVi $col.slug) -RelToRoot "../../" -SelfUrl $viUrl -AltViUrl $viUrl -AltEnUrl $enUrl -ShownItems $shown
    Write-CollectionPage -Col $col -LangCode "en" -OutDir (Join-Path $colRootEn $col.slug) -RelToRoot "../../../" -SelfUrl $enUrl -AltViUrl $viUrl -AltEnUrl $enUrl -ShownItems $shown
    [void]$sm.AppendLine("  <url><loc>$viUrl</loc><lastmod>$todayIso</lastmod><priority>0.9</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$viUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$enUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$viUrl`"/></url>")
    [void]$sm.AppendLine("  <url><loc>$enUrl</loc><lastmod>$todayIso</lastmod><priority>0.82</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$viUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$enUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$viUrl`"/></url>")
}

# === SINH TOAN BO TRANG CAM NANG (VI + EN) & HUB ===
$guideRootVi = Join-Path (Get-Location) "cam-nang"
$guideRootEn = Join-Path (Get-Location) "en\cam-nang"
Write-GuidesHubPage -LangCode "vi" -OutDir $guideRootVi -SelfUrl "$SiteBaseUrl/cam-nang/" -AltViUrl "$SiteBaseUrl/cam-nang/" -AltEnUrl "$SiteBaseUrl/en/cam-nang/" -HomeHref "../" -ColHubHref "../bo-suu-tap/"
Write-GuidesHubPage -LangCode "en" -OutDir $guideRootEn -SelfUrl "$SiteBaseUrl/en/cam-nang/" -AltViUrl "$SiteBaseUrl/cam-nang/" -AltEnUrl "$SiteBaseUrl/en/cam-nang/" -HomeHref "../" -ColHubHref "../bo-suu-tap/"

[void]$sm.AppendLine("  <url><loc>$SiteBaseUrl/cam-nang/</loc><lastmod>$todayIso</lastmod><priority>0.9</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$SiteBaseUrl/cam-nang/`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$SiteBaseUrl/en/cam-nang/`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$SiteBaseUrl/cam-nang/`"/></url>")
[void]$sm.AppendLine("  <url><loc>$SiteBaseUrl/en/cam-nang/</loc><lastmod>$todayIso</lastmod><priority>0.82</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$SiteBaseUrl/cam-nang/`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$SiteBaseUrl/en/cam-nang/`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$SiteBaseUrl/cam-nang/`"/></url>")

foreach ($gObj in $guideContentList) {
    $viUrl = "$SiteBaseUrl/cam-nang/$($gObj.slug)/"
    $enUrl = "$SiteBaseUrl/en/cam-nang/$($gObj.slug)/"
    Write-GuidePage -GuideObj $gObj -LangCode "vi" -OutDir (Join-Path $guideRootVi $gObj.slug) -SelfUrl $viUrl -AltViUrl $viUrl -AltEnUrl $enUrl
    Write-GuidePage -GuideObj $gObj -LangCode "en" -OutDir (Join-Path $guideRootEn $gObj.slug) -SelfUrl $enUrl -AltViUrl $viUrl -AltEnUrl $enUrl
    [void]$sm.AppendLine("  <url><loc>$viUrl</loc><lastmod>$todayIso</lastmod><priority>0.85</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$viUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$enUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$viUrl`"/></url>")
    [void]$sm.AppendLine("  <url><loc>$enUrl</loc><lastmod>$todayIso</lastmod><priority>0.78</priority><xhtml:link rel=`"alternate`" hreflang=`"vi`" href=`"$viUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"en`" href=`"$enUrl`"/><xhtml:link rel=`"alternate`" hreflang=`"x-default`" href=`"$viUrl`"/></url>")
}

# === TU DONG SINH TRANG CHU TIENG ANH (/en/index.html) TU index.html ===
$rootIdxPath = Join-Path (Get-Location) "index.html"
if (Test-Path $rootIdxPath) {
    $enRootDir = Join-Path (Get-Location) "en"
    if (-not (Test-Path $enRootDir)) { New-Item -ItemType Directory -Path $enRootDir -Force | Out-Null }
    $enHtml = [System.IO.File]::ReadAllText($rootIdxPath, [System.Text.Encoding]::UTF8)

    # 1. Lang, Title, Meta, Canonical, Open Graph
    $enHtml = $enHtml.Replace('<html lang="vi">', '<html lang="en">')
    $enHtml = [regex]::Replace($enHtml, '<title>.*?</title>', '<title>Hue Sound Express | Analog Audio – Authentic Vinyl Records, CDs, Turntables &amp; Vinyl Care</title>')
    $enHtml = [regex]::Replace($enHtml, '<meta name="description" content="[^"]*">', '<meta name="description" content="Hue Sound Express – Where sound finds its color. Curated Analog Audio catalog with 1,190+ Vinyl LPs, CDs, Turntables &amp; Hue Sound Vinyl Care accessories. 30s audio previews, Goldmine grading, instant PDF quotes &amp; 3-layer nationwide shipping.">')
    $enHtml = $enHtml.Replace('<link rel="canonical" href="https://huesoundexpress.github.io/">', '<link rel="canonical" href="https://huesoundexpress.github.io/en/">')
    $enHtml = $enHtml.Replace('<meta property="og:locale" content="vi_VN">', '<meta property="og:locale" content="en_US">')
    $enHtml = $enHtml.Replace('<meta property="og:url" content="https://huesoundexpress.github.io/">', '<meta property="og:url" content="https://huesoundexpress.github.io/en/">')
    $enHtml = [regex]::Replace($enHtml, '<meta property="og:title" content="[^"]*">', '<meta property="og:title" content="Hue Sound Express | Analog Audio – Authentic Vinyl LP, CDs, Turntables &amp; Vinyl Care">')
    $enHtml = [regex]::Replace($enHtml, '<meta property="og:description" content="[^"]*">', '<meta property="og:description" content="Where sound finds its color – 1,190+ Vinyl LPs, CDs, turntables &amp; audiophile care gear. 30s audio previews, instant PDF quotes &amp; 3-layer Seam Splits Prevention shipping.">')

    # 2. Chinh duong dan tuong doi cho /en/index.html
    $enHtml = $enHtml.Replace('href="llms.txt"', 'href="../llms.txt"')
    $enHtml = $enHtml.Replace('href="feed/products.json"', 'href="../feed/products.json"')
    $enHtml = $enHtml.Replace('href="sitemap.xml"', 'href="../sitemap.xml"')
    $enHtml = $enHtml.Replace('src="assets/hse-i18n.js', 'src="../assets/hse-i18n.js')
    $enHtml = $enHtml.Replace('images/banners/', '../images/banners/')
    $enHtml = $enHtml.Replace('href="p/', 'href="../p/')
    $enHtml = $enHtml.Replace("'data/catalog_all.json", "'../data/catalog_all.json")
    $enHtml = $enHtml.Replace('"data/catalog_all.json', '"../data/catalog_all.json')
    $enHtml = $enHtml.Replace("p/`${item.slug}/", "../p/`${item.slug}/")
    $enHtml = $enHtml.Replace("href=`"p/`${", "href=`"../p/`${")

    # 3. Thay khoi Gioi thieu & Cam nang tinh bang ban tieng Anh day du (doc duoc khong can JS)
    $enIntroBlock = @"
<!-- HSE_STATIC_INTRO_START -->
  <section class="shop-intro-box" aria-label="About Hue Sound Express">
    <h2 class="shop-intro-title">Hue Sound Express – Where Sound Finds Its Color</h2>
    <p><strong>Hue Sound Express</strong> is an online-first destination dedicated to authentic <strong>Analog Audio</strong> in Vietnam, bringing together over 1,190 carefully curated <strong>Vinyl LPs</strong>, <strong>CDs / SACDs</strong>, beginner-to-audiophile <strong>Turntables</strong>, and precision care gear from <strong>Hue Sound Vinyl Care</strong>. Every record is transparently graded under the international <strong>Goldmine Grading Standard</strong> (M New seal, NM, VG+, VG) and ships in <strong>3-layer Seam Splits Prevention packaging</strong> with 2-hour Hanoi express delivery and fast nationwide shipping.</p>
    <p>Explore our <a href="bo-suu-tap/">13 Curated Collections</a> (5%–8% bundle savings): <a href="bo-suu-tap/bo-suu-tap-quynh-anh-bk-production/">Quynh Anh – BK Production (-8%)</a>, <a href="bo-suu-tap/dia-than-nhac-tet/">Lunar New Year &amp; Spring</a>, <a href="bo-suu-tap/dia-than-ngay-le/">Holiday &amp; Christmas</a>, <a href="bo-suu-tap/dia-than-nhac-trinh-cong-son/">Trinh Cong Son</a>, <a href="bo-suu-tap/dia-than-studio-ghibli/">Studio Ghibli</a>, <a href="bo-suu-tap/dia-than-nhac-vang-bolero/">Golden Oldies &amp; Bolero</a>, <a href="bo-suu-tap/dia-than-tinh-khuc-1954-1975/">1954–1975 Love Songs</a>, <a href="bo-suu-tap/dia-than-nhac-viet-tre/">Modern Vietnamese</a>, <a href="bo-suu-tap/dia-than-instrument-hoa-tau/">Instrumental</a>, <a href="bo-suu-tap/dia-than-jazz-audiophile/">Jazz &amp; Audiophile</a>, <a href="bo-suu-tap/may-hat-dia-than-cho-nguoi-moi/">Beginner Turntables</a>, <a href="bo-suu-tap/dia-than-nhac-ha-noi-sai-gon/">Vintage Hanoi &amp; Saigon</a>, and <a href="bo-suu-tap/qua-tang-dia-than-cao-cap/">Premium Analog Gifts</a> — or dive into our <a href="cam-nang/">Analog Audio Guides</a> on <a href="cam-nang/bao-quan-dia-than-thoi-tiet-viet-nam/">tropical vinyl storage</a>, <a href="cam-nang/dia-than-moi-co-can-rua-truoc-khi-nghe/">cleaning new sealed LPs</a>, <a href="cam-nang/dong-goi-dia-than-chong-rach-mep-di-tinh/">3-layer shipping</a>, <a href="cam-nang/cach-chon-mam-than-dau-tien/">choosing your first turntable</a>, <a href="cam-nang/phan-biet-kim-mm-va-mc/">MM vs MC cartridges</a>, and <a href="cam-nang/giai-thich-thang-goldmine-grading/">Goldmine grading</a>.</p>
  </section>
  <!-- HSE_STATIC_INTRO_END -->
"@
    $enHtml = [regex]::Replace($enHtml, '(?s)<!-- HSE_STATIC_INTRO_START -->.*?<!-- HSE_STATIC_INTRO_END -->', $enIntroBlock)

    $enGuideBlock = @"
<!-- HSE_STATIC_GUIDE_START -->
  <section id="guideSection" class="guide-panel">
    <div class="guide-box" id="collectionsIndexSection">
      <h2>✨ Curated Analog Audio Collections</h2>
      <p class="guide-lead">Browse all 13 curated collections at <a href="bo-suu-tap/"><strong>/en/bo-suu-tap/</strong></a> — each featuring a listening guide, top record picks, FAQs, and 5%–8% bundle discounts.</p>
      <details class="faq-acc" open>
        <summary>🎵 Vietnamese Music, Heritage &amp; Seasonal Collections</summary>
        <div class="guide-links-grid" style="margin-top:.6rem;">
          <a class="guide-link-card" href="bo-suu-tap/bo-suu-tap-quynh-anh-bk-production/">💿 Quynh Anh – BK Production (-8%)<small>4-LP set: Em oi mua xuan, 19xx, Thanh Tung, Vang</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-nhac-tet/">🌸 Lunar New Year &amp; Spring (-5%)<small>Festive Vietnamese spring vinyl &amp; CDs</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-ngay-le/">🎄 Holiday &amp; Christmas (-5%)<small>Diana Krall, Boney M., ABBA, Vienna New Year</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-nhac-trinh-cong-son/">🎸 Trinh Cong Son Collection (-5%)<small>Khanh Ly, Hong Nhung, Giang Trang, Gia Dinh Audio</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-nhac-vang-bolero/">🍂 Golden Oldies &amp; Bolero (-5%)<small>Huong Lan, Che Linh, Thanh Tuyen, Nhu Quynh</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-tinh-khuc-1954-1975/">🎼 1954–1975 Love Songs (-5%)<small>Pham Duy, Ngo Thuy Mien, Vu Thanh An, Nguyen Anh 9</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-nhac-viet-tre/">⚡ Modern Vietnamese Vinyl (-5%)<small>My Tam, Phung Khanh Linh, Trang, Thoi Dai</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-nhac-ha-noi-sai-gon/">🏙️ Vintage Hanoi &amp; Saigon (-5%)<small>Saigon Super Sound 1965–75, Saigon Soul Revival</small></a>
        </div>
      </details>
      <details class="faq-acc" open>
        <summary>🎷 International, Instrumental, Turntables &amp; Gifting Collections</summary>
        <div class="guide-links-grid" style="margin-top:.6rem;">
          <a class="guide-link-card" href="bo-suu-tap/dia-than-studio-ghibli/">🌿 Studio Ghibli – Joe Hisaishi (-5%)<small>Totoro, Spirited Away, Howl, Mononoke, Kiki</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-instrument-hoa-tau/">🎹 Instrumental &amp; Solo (-5%)<small>Dave Brubeck, Dang Thai Son, Piano Nguyen Anh 9</small></a>
          <a class="guide-link-card" href="bo-suu-tap/dia-than-jazz-audiophile/">🎷 Jazz, Vocal &amp; Audiophile (-5%)<small>Impex, Craft Recordings, Stockfisch, Blue Note</small></a>
          <a class="guide-link-card" href="bo-suu-tap/may-hat-dia-than-cho-nguoi-moi/">🎛️ Turntables for Beginners (-5%)<small>Audio-Technica, Pro-Ject &amp; Hue Sound Vinyl Care</small></a>
          <a class="guide-link-card" href="bo-suu-tap/qua-tang-dia-than-cao-cap/">🎁 Premium Analog Gifts (-5%)<small>Collector box sets, gift wrap &amp; instant PDF quotes</small></a>
        </div>
      </details>
    </div>
    <div class="guide-box">
      <h2>📖 Analog Audio Guides &amp; Hue Sound Vinyl Care (In-Depth &amp; FAQs)</h2>
      <p class="guide-lead">Read all technical guides &amp; answers at <a href="cam-nang/"><strong>/en/cam-nang/</strong></a> — written directly in HTML for instant reading.</p>
      <details class="faq-acc" open>
        <summary>1. How to store vinyl records in Vietnam's hot &amp; humid climate?</summary>
        <p>Keep room humidity at 45–55%, store LPs vertically like books, and upgrade to Anti-Static Inner Sleeves &amp; protective outer sleeves. <a href="cam-nang/bao-quan-dia-than-thoi-tiet-viet-nam/">Read full guide →</a></p>
      </details>
      <details class="faq-acc">
        <summary>2. Do brand-new sealed vinyl records (M / New Seal) need cleaning before playing?</summary>
        <p>Yes — sweeping with a Carbon Fiber brush or Ultrasonic Cleaning removes factory mold-release residue and static paper dust for a quieter black background. <a href="cam-nang/dia-than-moi-co-can-rua-truoc-khi-nghe/">Read full guide →</a></p>
      </details>
      <details class="faq-acc">
        <summary>3. How does Hue Sound Express prevent Seam Splits during nationwide shipping?</summary>
        <p>Every LP ships in 3-layer Seam Splits Prevention packaging (bubble cushioning, oversized rigid corner stiffeners, 5-ply 12-inch vinyl mailer) with 2H Hanoi express &amp; 1–4 day nationwide shipping. <a href="cam-nang/dong-goi-dia-than-chong-rach-mep-di-tinh/">See packaging standard →</a></p>
      </details>
      <details class="faq-acc">
        <summary>4. How should beginners choose their first turntable?</summary>
        <p>Skip cheap suitcase players and pick a counterweight belt-drive or direct-drive deck with built-in Phono Preamp like Audio-Technica AT-LP60XBT or AT-LP120XUSB. <a href="cam-nang/cach-chon-mam-than-dau-tien/">Read turntable guide →</a></p>
      </details>
      <details class="faq-acc">
        <summary>5. What is the difference between MM and MC phono cartridges?</summary>
        <p>MM cartridges offer warm tone, high output, and easy stylus swaps for most setups; MC cartridges unlock maximum detail for dedicated MC phono stages. <a href="cam-nang/phan-biet-kim-mm-va-mc/">Compare MM vs MC →</a></p>
      </details>
      <details class="faq-acc">
        <summary>6. How does the Goldmine Grading Standard &amp; accessory bundle policy work?</summary>
        <p>Every record is graded M (New seal), NM, VG+, or VG transparently. Accessories qualify for bundle discounts when purchased with Vinyl LPs or Turntables, with instant PDF quotes (excluding 10% VAT). <a href="cam-nang/giai-thich-thang-goldmine-grading/">See Goldmine guide →</a></p>
      </details>
    </div>
  </section>
  <!-- HSE_STATIC_GUIDE_END -->
"@
    $enHtml = [regex]::Replace($enHtml, '(?s)<!-- HSE_STATIC_GUIDE_START -->.*?<!-- HSE_STATIC_GUIDE_END -->', $enGuideBlock)

    # 4. Dat ngon ngu mac dinh la 'en' khi mo /en/
    $enHtml = $enHtml.Replace("window.HSE_FORCE_LANG = 'vi';", "window.HSE_FORCE_LANG = 'en';")
    $enHtml = $enHtml.Replace("window.HSE_BASE_PREFIX = '';", "window.HSE_BASE_PREFIX = '../';")

    if (-not $utf8NoBom) { $utf8NoBom = New-Object System.Text.UTF8Encoding($false) }
    [System.IO.File]::WriteAllText((Join-Path $enRootDir "index.html"), $enHtml, $utf8NoBom)
}
