(function () {
  'use strict';

  const COL_EN = {
    'bo-suu-tap-quynh-anh-bk-production': {
      pill: 'Quynh Anh – BK (-8%)',
      short: 'Quynh Anh – BK Production',
      title: 'Quynh Anh – BK Production Vinyl Set (8% OFF)',
      desc: 'Complete vinyl LP collection by Vietnamese singer Quynh Anh (BK Production) – Save 8% when purchasing as a curated bundle at Hue Sound Express.'
    },
    'dia-than-nhac-tet': {
      pill: 'Lunar New Year',
      short: 'Lunar New Year & Spring',
      title: 'Lunar New Year & Spring Vinyl & CDs (5% OFF)',
      desc: 'Curated Vietnamese Lunar New Year & Spring vinyl LPs and CDs celebrating warm festive melodies – Save 5% on curated bundles at Hue Sound Express.'
    },
    'dia-than-ngay-le': {
      pill: 'Holiday & Christmas',
      short: 'Holiday & Christmas',
      title: 'Holiday, Christmas & New Year Vinyl Collection (5% OFF)',
      desc: 'Timeless Christmas, Holiday, and New Year Concert vinyl LPs curated for seasonal listening and gifting – Save 5% on curated bundles.'
    },
    'dia-than-nhac-trinh-cong-son': {
      pill: 'Trinh Cong Son',
      short: 'Trinh Cong Son',
      title: 'Trinh Cong Son Vinyl & CD Collection (5% OFF)',
      desc: 'Iconic Trinh Cong Son songs performed by Khanh Ly, Hong Nhung, Le Thu, Cam Van, Giang Trang, Quang Dung, Tran Manh Tuan – Save 5% on bundles.'
    },
    'dia-than-studio-ghibli': {
      pill: 'Studio Ghibli',
      short: 'Studio Ghibli',
      title: 'Studio Ghibli – Joe Hisaishi Vinyl Collection (5% OFF)',
      desc: 'Classic Studio Ghibli soundtrack vinyl LPs composed by Joe Hisaishi (Totoro, Spirited Away, Howl\'s Moving Castle, Princess Mononoke, Kiki) – Save 5% on bundles.'
    },
    'dia-than-nhac-vang-bolero': {
      pill: 'Golden Oldies & Bolero',
      short: 'Golden Oldies & Bolero',
      title: 'Vietnamese Golden Oldies & Bolero Vinyl (5% OFF)',
      desc: 'Curated Vietnamese Bolero & lyrical classics by Che Linh, Thanh Tuyen, Duy Khanh, Tuan Vu, Hoang Oanh, Nhu Quynh, Le Quyen – Save 5% on bundles.'
    },
    'dia-than-tinh-khuc-1954-1975': {
      pill: '1954–1975 Love Songs',
      short: '1954–1975 Love Songs',
      title: '1954–1975 Love Songs & Pre-War Classics (5% OFF)',
      desc: 'Timeless 1954–1975 Vietnamese love songs by Pham Duy, Trinh Cong Son, Ngo Thuy Mien, Vu Thanh An, Nguyen Anh 9, Tu Cong Phung – Save 5% on bundles.'
    },
    'dia-than-nhac-viet-tre': {
      pill: 'Modern Vietnamese',
      short: 'Modern Vietnamese',
      title: 'Modern Vietnamese Pop & Contemporary Vinyl (5% OFF)',
      desc: 'Contemporary Vietnamese vinyl LPs by My Tam, Ha Anh Tuan, Quynh Anh, SOOBIN, AMEE, Van Mai Huong, Gia Dinh Audio, Thoi Dai – Save 5% on bundles.'
    },
    'dia-than-instrument-hoa-tau': {
      pill: 'Instrumental',
      short: 'Instrumental',
      title: 'Instrumental & Classical Solo Vinyl & CDs (5% OFF)',
      desc: 'Instrumental vinyl & CD recordings featuring Piano, Saxophone, Violin, Guitar, Cello & Vietnamese traditional instruments – Save 5% on bundles.'
    },
    'dia-than-jazz-audiophile': {
      pill: 'Jazz & Audiophile',
      short: 'Jazz & Audiophile',
      title: 'Jazz, Vocal & Audiophile Reference Vinyl (5% OFF)',
      desc: 'Audiophile-grade Jazz & Vocal pressings from Stockfisch Records, Blue Note, Verve, Venus Records, Impex and more – Save 5% on bundles.'
    },
    'may-hat-dia-than-cho-nguoi-moi': {
      pill: 'Beginner Turntables',
      short: 'Beginner Turntables',
      title: 'Turntables & Care Gear for Beginners (5% OFF)',
      desc: 'Beginner-friendly turntables with built-in Phono Preamp plus essential cleaning & calibration gear from Hue Sound Vinyl Care – Save 5% on bundles.'
    },
    'dia-than-nhac-ha-noi-sai-gon': {
      pill: 'Hanoi & Saigon',
      short: 'Vintage Hanoi & Saigon',
      title: 'Vintage Hanoi & Saigon Soundscapes (5% OFF)',
      desc: 'A nostalgic analog journey through classic Hanoi & Saigon recordings: Saigon Super Sound 1965–75, Saigon Soul Revival, Hanoi Masters – Save 5% on bundles.'
    },
    'qua-tang-dia-than-cao-cap': {
      pill: 'Premium Gifting',
      short: 'Premium Analog Gifts',
      title: 'Premium Vinyl & Analog Audio Gifts (5% OFF)',
      desc: 'Refined vinyl LP, collector color pressings, box sets & turntable gift ideas with artistic gift wrapping & instant PDF quotes – Save 5% on bundles.'
    }
  };

  const GENRE_EN = {
    love_songs_1954_1975: '1954–1975 Love Songs',
    bolero_golden_oldies: 'Bolero & Golden Oldies',
    vietnamese_pop_modern: 'Modern Vietnamese',
    vietnamese_folk_patriotic: 'Folk & Patriotic',
    instrumental: 'Instrumental',
    jazz_vocal: 'Jazz & Vocal',
    audiophile_reference: 'Audiophile',
    rock_metal: 'Rock & Metal',
    pop_disco: 'Pop & Disco',
    classic_soundtrack: 'Classic & OST',
    beginner: 'Beginner',
    mid_range: 'Mid-Range',
    audiophile: 'Audiophile',
    record_cleaning: 'Record Cleaning',
    sleeves_protection: 'Sleeves & Protection',
    cartridge_stylus: 'Cartridge & Stylus',
    calibration: 'Calibration',
    vinyl_care_service: 'Hue Sound Vinyl Care'
  };

  const COND_EN = {
    mint_sealed: 'New seal (M)',
    near_mint: 'NM',
    very_good_plus: 'VG+',
    very_good: 'VG',
    good_plus: 'G+',
    good: 'G',
    fair: 'F',
    poor: 'P'
  };

  const STATUS_EN = {
    in_stock: 'In Stock',
    'pre-order': 'Pre-order',
    out_of_stock: 'Out of Stock'
  };

  const CAT_EN = {
    vinyl: 'Vinyl (LP)',
    cd: 'CD / SACD',
    turntable: 'Turntable',
    accessory: 'Accessories & Vinyl Care',
    care: 'Hue Sound Vinyl Care'
  };

  const SKU_EN = {
    'ACC-AQ-CARBON': {
      t: 'AudioQuest Anti-Static Carbon Fiber Record Brush',
      f: 'All 12-inch Vinyl LPs',
      d: 'Sweeps micro-dust out of vinyl grooves and eliminates static charge before every playback. Official AudioQuest accessory at Hue Sound Express. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-SLEEVE-50': {
      t: '50-Pack Anti-Static Vinyl Inner Sleeves',
      f: '12-inch Vinyl LPs',
      d: 'Replaces rough factory paper sleeves to prevent hairline surface scuffs and reduce dust & static buildup. Hue Sound Vinyl Care essential. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-AT607A': {
      t: 'Audio-Technica AT607a Stylus Cleaning Fluid',
      f: 'All MM / MC Cartridges',
      d: 'Gently dissolves dust and debris from your turntable stylus tip for cleaner sound and longer record life. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-SCALE-01': {
      t: 'Digital Stylus Tracking Force Scale (0.01g)',
      f: 'All Counterweight Turntables',
      d: 'Measures cartridge tracking force with 0.01g precision according to manufacturer specs to protect your vinyl grooves. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-ORT-2MRED': {
      t: 'Ortofon 2M Red MM Phono Cartridge',
      f: 'Standard 1/2-inch Mount Turntables',
      d: 'Classic Danish Moving Magnet (MM) cartridge delivering an open midrange, crisp detail, and lively analog dynamics. Hotline/WhatsApp: +84 932 313 918.'
    },
    'CARE-ULTRASONIC-01': {
      t: 'Audiophile Ultrasonic Record Cleaning Service (Includes New Sleeve)',
      f: '7-inch / 12-inch Vinyl Records',
      d: 'Deep ultrasonic groove cleaning removes embedded dust, pressing residue, and mold, complete with a brand-new anti-static inner sleeve. Hotline/WhatsApp: +84 932 313 918.'
    },
    'CARE-SETUP-01': {
      t: 'Professional Turntable Alignment & Cartridge Setup Service',
      f: 'All Turntables',
      d: 'Precision calibration of tracking force, overhang, azimuth, and anti-skating performed by Hue Sound Vinyl Care technicians. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GDA-CLEA-3008': {
      t: 'Clearaudio Elixir Stylus Cleaner',
      f: 'All MM / MC Stylus & Vinyl',
      d: 'Authentic Clearaudio Elixir stylus cleaning fluid for crystal-clear tracking performance. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GDA-CLEA-3009': {
      t: 'Clearaudio Carbon Fibre Record Brush',
      f: 'All 12-inch Vinyl LPs',
      d: 'Authentic Clearaudio Carbon Fibre Brush engineered for gentle anti-static dry cleaning before every spin. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GDA-AUDI-3010': {
      t: 'Audio-Technica AT6011a Anti-Static Record Brush',
      f: 'All 12-inch Vinyl LPs',
      d: 'Authentic Audio-Technica AT6011a conductive carbon fiber brush to lift fine dust and discharge static. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GDA-AUDI-3011': {
      t: 'Audio-Technica AT618 Disc Stabilizer',
      f: 'All Turntables',
      d: 'Authentic Audio-Technica AT618 heavy record stabilizer clamp that flattens minor warps and tightens bass clarity. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GDA-ORTO-3012': {
      t: 'Ortofon Bubble Spirit Level',
      f: 'All Turntables',
      d: 'Authentic Ortofon precision bubble spirit level to ensure a perfectly level turntable plinth and platter. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GDA-AUDI-3013': {
      t: 'Audio-Technica AT-615 Turntable Spirit Level',
      f: 'All Turntables',
      d: 'Authentic Audio-Technica AT-615 precision machined spirit level for accurate turntable leveling. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GDA-ORTO-3014': {
      t: 'Ortofon DS-3 Digital Stylus Pressure Gauge',
      f: 'All Turntables',
      d: 'Authentic Ortofon DS-3 high-accuracy digital tracking force gauge calibrated for audiophile setups. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GNX-AUDI-3015': {
      t: 'Audio-Technica Record & Stylus Cleaning Kit',
      f: 'All MM / MC Stylus & Vinyl',
      d: 'Complete Audio-Technica vinyl brush & stylus cleaning fluid care kit for everyday analog maintenance. Hotline/WhatsApp: +84 932 313 918.'
    },
    'ACC-GNX-AUDI-3016': {
      t: 'AudioQuest Vinyl Record Brush',
      f: 'All 12-inch Vinyl LPs',
      d: 'Authentic AudioQuest record cleaning brush designed to remove dust and static safely. Hotline/WhatsApp: +84 932 313 918.'
    },
    'TT-AT-LP60XBT-BK': {
      t: 'Audio-Technica AT-LP60XBT (Black)',
      d: 'The friendliest plug-and-play turntable for beginners: fully automatic operation with both built-in Phono Preamp and Bluetooth aptX wireless playback. Hotline/WhatsApp: +84 932 313 918.',
      specs: ['Fully automatic belt-drive operation', '33-1/3 & 45 RPM speeds', 'Built-in Phono Preamp & Bluetooth aptX']
    },
    'TT-AT-LP120XUSB-SL': {
      t: 'Audio-Technica AT-LP120XUSB',
      d: 'Durable direct-drive turntable featuring adjustable tracking force, anti-skating control, USB output, and easily upgradeable AT-VM95E cartridge. Hotline/WhatsApp: +84 932 313 918.',
      specs: ['High-torque direct-drive motor', 'S-shaped tonearm with counterweight & anti-skating', 'Upgradeable AT-VM95E MM cartridge & built-in Phono']
    },
    'TT-PROJECT-DEBUT-CARBON-EVO': {
      t: 'Pro-Ject Debut Carbon EVO',
      d: 'Pure European audiophile analog turntable with one-piece 8.6-inch carbon tonearm and Ortofon 2M Red cartridge (requires external Phono stage or Phono input). Hotline/WhatsApp: +84 932 313 918.',
      specs: ['8.6-inch one-piece carbon fiber tonearm', 'Factory-mounted Ortofon 2M Red cartridge', 'TPE-damped motor suspension, handmade in Europe']
    },
    'TT-TEAC-TN3B-SE': {
      t: 'TEAC TN-3B-SE (Walnut)',
      d: 'Warm natural walnut plinth housing a precision SAEC knife-edge tonearm and Japanese built-in Phono EQ for clean, detailed analog playback. Hotline/WhatsApp: +84 932 313 918.',
      specs: ['High-precision SAEC knife-edge pivot tonearm', 'Elegant walnut veneer plinth', 'Built-in Japanese Phono EQ & AT-VM95E cartridge']
    }
  };

  const KW_EN = {
    'Đĩa than': 'Vinyl Record',
    'Đĩa CD': 'CD',
    'CD Nhạc Việt': 'Vietnamese CD',
    'Máy hát đĩa than': 'Turntable',
    'Mâm than': 'Turntable',
    'Phụ kiện đĩa than': 'Vinyl Accessories',
    'Nhạc Cổ Điển': 'Classical Music',
    'Nhạc Tiền Chiến': 'Pre-War Classics',
    'Nhạc Xuân / Tết': 'Lunar New Year & Spring',
    'Giáng Sinh / Noel': 'Christmas & Holiday',
    'Hòa tấu': 'Instrumental',
    'Trữ tình': 'Bolero & Lyrical',
    'Nhạc Vàng': 'Golden Oldies',
    'Nhạc Việt trẻ': 'Modern Vietnamese',
    'Tình khúc 1954–1975': '1954–1975 Love Songs',
    'Dân ca & Cách mạng': 'Folk & Patriotic',
    'Nhiều nghệ sĩ': 'Various Artists',
    'Nhạc Phim': 'Soundtrack (OST)',
    'Dương cầm': 'Piano',
    'Vĩ cầm': 'Violin',
    'Việt Nam': 'Vietnam'
  };

  const FAQS_EN = {
    vinyl: [
      {
        q: 'Do brand-new sealed vinyl records (New seal / M) need cleaning before playing?',
        a: 'Yes — lightly brushing with an Anti-Static Carbon Fiber brush or ultrasonic cleaning removes paper dust from factory sleeves and pressing residue for a quieter background and longer stylus life.'
      },
      {
        q: 'How does Hue Sound Express prevent Seam Splits & warping during shipping?',
        a: 'Every vinyl record ships in our 3-layer Seam Splits Prevention packaging (multi-layer bubble wrap, rigid corner stiffeners, and a dedicated 12-inch vinyl mailer box) with 2H Hanoi express & fast nationwide delivery.'
      },
      {
        q: 'How should I store vinyl records in Vietnam\'s humid tropical climate?',
        a: 'Store LPs vertically like books in a dry room (45–55% ideal humidity), upgrade to Anti-Static Inner Sleeves, and use outer protective sleeves to prevent jacket moisture and mold.'
      }
    ],
    cd: [
      {
        q: 'Are Vietnamese & International CDs at Hue Sound Express authentic?',
        a: 'All CDs and SACDs are 100% authentic official releases. For Order / Contact titles, simply message Zalo 09323.13918 or WhatsApp +84 932 313 918 to confirm live stock and reserve immediately.'
      },
      {
        q: 'Will jewel cases crack during nationwide shipping?',
        a: 'Every CD is wrapped in multi-layer shock-absorbing bubble wrap inside a rigid 5-ply carton box; any transit damage is covered by our 7-day replacement guarantee.'
      }
    ],
    turntable: [
      {
        q: 'Which turntable is best for beginners?',
        a: 'Beginners should choose a turntable with a built-in Phono Preamp and a popular MM cartridge so it plugs directly into active speakers or an existing home amplifier.'
      },
      {
        q: 'What is the difference between MM and MC phono cartridges?',
        a: 'MM (Moving Magnet) cartridges are user-friendly with easily replaceable styli and work with standard phono inputs; MC (Moving Coil) offers higher detail and soundstage depth for dedicated audiophile MC phono stages.'
      },
      {
        q: 'Does Hue Sound Express offer turntable setup & cartridge alignment?',
        a: 'Yes — our Hue Sound Vinyl Care team assists with tracking force calibration, anti-skating setup, and system matching via Zalo 09323.13918 or WhatsApp +84 932 313 918.'
      }
    ],
    accessory: [
      {
        q: 'What is the accessory bundle discount policy at Hue Sound Express?',
        a: 'Accessories qualify for special bundle pricing when purchased alongside a Vinyl LP or Turntable — message Zalo 09323.13918 or WhatsApp +84 932 313 918 for tailored pairing advice.'
      },
      {
        q: 'Why use a Carbon Fiber brush and Anti-Static Inner Sleeves?',
        a: 'A Carbon Fiber brush discharges static and lifts fine dust before lowering the needle, while Anti-Static Inner Sleeves replace rough paper sleeves to prevent scuffs and surface pops.'
      }
    ]
  };
  FAQS_EN.care = FAQS_EN.accessory;

  function translateArtist(a, lang) {
    if (lang !== 'en') return String(a || '');
    const s = String(a || '').trim();
    if (/^nhiều nghệ sĩ$/i.test(s) || /^nhiều ca sĩ$/i.test(s)) return 'Various Artists';
    if (/^nhạc phim$/i.test(s)) return 'Original Soundtrack';
    return s;
  }

  function translateTitle(t, sku, lang) {
    if (lang !== 'en') return String(t || '');
    if (sku && SKU_EN[sku] && SKU_EN[sku].t) return SKU_EN[sku].t;
    let s = String(t || '');
    s = s.replace(/\(Bản tiếng Pháp\)/gi, '(French Edition)');
    s = s.replace(/\(Bộ Sưu Tập Đĩa 12''\)/gi, "(12'' EP Box Set)");
    s = s.replace(/\(Đen\)/gi, '(Black)');
    s = s.replace(/\(Vân gỗ Walnut\)/gi, '(Walnut)');
    return s;
  }

  function translateLabel(l, lang) {
    if (lang !== 'en') return String(l || '');
    const s = String(l || '').trim();
    if (/^việt nam$/i.test(s)) return 'Vietnam';
    return s;
  }

  function translateFormat(f, sku, lang) {
    if (lang !== 'en') return String(f || '');
    if (sku && SKU_EN[sku] && SKU_EN[sku].f) return SKU_EN[sku].f;
    return String(f || '')
      .replace(/Mọi đĩa than 12-inch/gi, 'All 12-inch Vinyl LPs')
      .replace(/Đĩa than 12-inch/gi, '12-inch Vinyl LPs')
      .replace(/Đĩa than 7-inch \/ 12-inch/gi, '7-inch / 12-inch Vinyl')
      .replace(/Mọi đầu kim/gi, 'All Cartridges')
      .replace(/Mọi mâm than/gi, 'All Turntables');
  }

  function translateVinylColor(vc, lang) {
    if (lang !== 'en') return String(vc || '');
    let s = String(vc || '').trim();
    if (!s) return '';
    s = s.replace(/\s*\/\s*Xanh dương/gi, '')
         .replace(/\s*\/\s*Tím/gi, '')
         .replace(/\s*\/\s*Xanh lá/gi, '')
         .replace(/\s*\/\s*Cam/gi, '')
         .replace(/\s*\/\s*Vàng ánh lửa/gi, '')
         .replace(/Xanh dương/gi, 'Blue')
         .replace(/Xanh lá/gi, 'Green')
         .replace(/Tím/gi, 'Purple')
         .replace(/Cam/gi, 'Orange')
         .replace(/Đỏ/gi, 'Red')
         .replace(/Vàng/gi, 'Yellow')
         .replace(/Trắng/gi, 'White')
         .replace(/Hồng/gi, 'Pink')
         .replace(/Trong suốt/gi, 'Clear')
         .replace(/Đen/gi, 'Black');
    return s;
  }

  function formatPrice(p, lang) {
    const n = Number(p || 0);
    if (n <= 0) return lang === 'en' ? 'Contact' : 'Liên hệ';
    return lang === 'en' ? (n.toLocaleString('en-US') + ' VND') : (n.toLocaleString('vi-VN') + ' đ');
  }

  function buildEnDesc(item) {
    if (item.sku && SKU_EN[item.sku] && SKU_EN[item.sku].d) return SKU_EN[item.sku].d;
    const cat = item.category || 'vinyl';
    const art = translateArtist(item.a, 'en');
    const tit = translateTitle(item.t, item.sku, 'en');
    const fmt = translateFormat(item.f, item.sku, 'en');
    const lbl = translateLabel(item.l, 'en');
    const vc  = translateVinylColor(item.vc, 'en');
    const gList = (Array.isArray(item.genres) && item.genres.length > 0 ? item.genres : [item.g])
      .map(g => GENRE_EN[g] || g).filter(Boolean);
    const cond = COND_EN[item.cond] || 'New seal (M)';
    const st = STATUS_EN[item.s] || 'In Stock';

    const specs = [];
    if (fmt) specs.push(fmt);
    if (item.w) specs.push(item.w);
    if (vc) specs.push(vc + ' vinyl');
    if (lbl && lbl !== 'Vietnam') specs.push(lbl);
    if (item.y) specs.push(String(item.y));
    const specTxt = specs.length ? ` (${specs.join(' • ')})` : '';

    const prefix = cat === 'vinyl' ? 'Authentic Vinyl LP'
      : (cat === 'cd' ? 'Authentic CD / SACD'
      : (cat === 'turntable' ? 'Authentic Turntable' : 'Authentic Analog Audio Gear'));

    const genrePart = gList.length ? ` Genre: ${gList.join(', ')}.` : '';
    const trkCount = item.trackCount || (Array.isArray(item.tracklist) ? item.tracklist.length : 0);
    const trkPart = trkCount > 0 ? ` Features ${trkCount} tracks.` : '';
    const shipPart = cat === 'vinyl'
      ? ' Ships in 3-layer Seam Splits Prevention packaging with 2H Hanoi express & nationwide delivery.'
      : ' Authentic release with safe nationwide delivery.';

    return `${prefix}: ${art} – ${tit}${specTxt}.${genrePart} Condition: ${cond} • ${st}.${trkPart}${shipPart} Hotline/WhatsApp: +84 932 313 918.`;
  }

  function translatePromoNote(note, lang) {
    if (lang !== 'en' || !note) return String(note || '');
    if (/tháng 11/i.test(note)) return 'November Special: 100k VND OFF (20k OFF from Dec 1)';
    return String(note);
  }

  function translateBundleLabel(label, pVal, lang) {
    if (lang !== 'en') return String(label || '');
    const priceMatch = String(label || '').match(/\(([^)]+)\)/);
    const pTxt = pVal ? formatPrice(pVal, 'en') : (priceMatch ? priceMatch[1].replace(/\./g, ',').replace(/\s*đ/i, ' VND') : '');
    return pTxt ? `Boney M. 12'' EP Box Set (${pTxt})` : `Boney M. 12'' EP Box Set`;
  }

  function getLang() {
    try {
      const q = new URLSearchParams(window.location.search).get('lang');
      if (q === 'en' || q === 'vi') {
        localStorage.setItem('hse_lang_v1', q);
        return q;
      }
      return localStorage.getItem('hse_lang_v1') === 'en' ? 'en' : 'vi';
    } catch (_) {
      return 'vi';
    }
  }

  function setLang(newLang) {
    const l = (newLang === 'en') ? 'en' : 'vi';
    try { localStorage.setItem('hse_lang_v1', l); } catch (_) {}
    return l;
  }

  // ===== AUTO-TRANSLATOR FOR STATIC /p/<slug>/ AND /bo-suu-tap/<slug>/ PAGES =====
  function initStaticPageI18n() {
    const pData = window.HSE_PAGE_DATA;
    const cData = window.HSE_COLLECTION_DATA;
    if (!pData && !cData) return;

    const topbar = document.querySelector('.topbar');
    if (topbar && !document.getElementById('pageLangToggle')) {
      const rightWrap = document.createElement('div');
      rightWrap.className = 'topbar-right';
      rightWrap.style.cssText = 'display:inline-flex;align-items:center;gap:8px;flex-wrap:wrap;';
      const brandMini = topbar.querySelector('.brand-mini');
      if (brandMini) rightWrap.appendChild(brandMini);

      const toggleBtn = document.createElement('button');
      toggleBtn.id = 'pageLangToggle';
      toggleBtn.type = 'button';
      toggleBtn.style.cssText = 'display:inline-flex;align-items:center;gap:3px;padding:4px 6px;border-radius:99px;background:rgba(250,242,222,.9);border:1px solid rgba(142,66,24,.35);cursor:pointer;font-family:inherit;font-size:11px;font-weight:700;color:#4A2312;';
      toggleBtn.innerHTML = '<span id="pLangVi" style="padding:2px 7px;border-radius:99px;">VN</span><span id="pLangEn" style="padding:2px 7px;border-radius:99px;">EN</span>';
      toggleBtn.addEventListener('click', function () {
        const next = getLang() === 'vi' ? 'en' : 'vi';
        setLang(next);
        if (next === 'vi') {
          window.location.reload();
        } else {
          applyStaticLang('en');
        }
      });
      rightWrap.appendChild(toggleBtn);
      topbar.appendChild(rightWrap);
    }

    function paintToggle(l) {
      const viEl = document.getElementById('pLangVi');
      const enEl = document.getElementById('pLangEn');
      if (!viEl || !enEl) return;
      viEl.style.background = (l === 'vi') ? 'linear-gradient(135deg,#DC8644,#B85922,#8C3A12)' : 'transparent';
      viEl.style.color = (l === 'vi') ? '#FFF7E8' : '#6F5139';
      enEl.style.background = (l === 'en') ? 'linear-gradient(135deg,#DC8644,#B85922,#8C3A12)' : 'transparent';
      enEl.style.color = (l === 'en') ? '#FFF7E8' : '#6F5139';
    }

    function applyProductPageEn(d) {
      document.documentElement.lang = 'en';
      const artEn = translateArtist(d.a, 'en');
      const titEn = translateTitle(d.t, d.sku, 'en');
      const catEn = CAT_EN[d.cat] || 'Analog Audio';
      const origEn = d.origin === 'VN' ? 'Vietnamese Music' : (d.origin === 'INTL' ? 'International Music' : '');
      const gEn = GENRE_EN[d.g] || d.g;
      const condEn = COND_EN[d.cond] || d.cond;
      const stEn = STATUS_EN[d.s] || d.s;
      const lblEn = translateLabel(d.l, 'en');
      const fmtEn = translateFormat(d.f, d.sku, 'en');
      const vcEn = translateVinylColor(d.vc, 'en');
      const priceEn = d.p > 0 ? formatPrice(d.p, 'en') : 'Contact for quote';

      document.title = `${catEn}: ${titEn} – ${artEn} | Hue Sound Express`;

      const backA = document.querySelector('.topbar .back');
      if (backA) backA.textContent = '← Back to Hue Sound Express Listening Lounge';

      // Breadcrumb
      const crumb = document.querySelector('.crumb');
      if (crumb) {
        const links = crumb.querySelectorAll('a');
        if (links[0]) links[0].textContent = 'Home';
        if (links[1]) links[1].textContent = catEn;
        if (d.origin && links[2]) {
          links[2].textContent = origEn;
          if (links[3]) links[3].textContent = gEn;
        } else if (links[2]) {
          links[2].textContent = gEn;
        }
        const lastSpan = crumb.querySelector('span');
        if (lastSpan) lastSpan.textContent = titEn;
      }

      // Badges
      const badges = document.querySelectorAll('.hero .badge-row .badge');
      let bi = 0;
      if (badges[bi]) { badges[bi].textContent = catEn; bi++; }
      if (d.origin && badges[bi]) { badges[bi].textContent = origEn; bi++; }
      const gArr = Array.isArray(d.genres) && d.genres.length ? d.genres : [d.g];
      gArr.forEach(gc => {
        if (badges[bi]) { badges[bi].textContent = GENRE_EN[gc] || gc; bi++; }
      });

      const h1 = document.querySelector('.hero h1');
      if (h1) h1.textContent = titEn;
      const subA = document.querySelector('.hero .sub a');
      if (subA) subA.textContent = artEn;

      // Meta line
      const metaEl = document.querySelector('.hero .meta');
      if (metaEl) {
        let mHtml = `SKU: <strong>${d.sku}</strong> • Format: ${fmtEn}`;
        if (d.w) mHtml += ` • Weight: <strong>${d.w}</strong>`;
        if (vcEn) mHtml += ` • Vinyl: <strong>${vcEn}</strong>`;
        if (lblEn) {
          if (d.labelUrl) mHtml += ` • Label: <a class="xlink" href="${d.labelUrl}"><strong>${lblEn}</strong></a>`;
          else mHtml += ` • ${lblEn}`;
        }
        if (d.y) mHtml += ` • Year ${d.y}`;
        metaEl.innerHTML = mHtml;
      }

      // Description
      const descEl = document.querySelector('.hero .desc');
      if (descEl) descEl.textContent = buildEnDesc(d);

      // Price block
      const pLbl = document.querySelector('.price-label');
      if (pLbl) pLbl.textContent = 'Price';
      const pOld = document.querySelector('.price-old');
      if (pOld && d.p_orig > d.p) pOld.textContent = formatPrice(d.p_orig, 'en');
      const pMain = document.getElementById('priceMainEl');
      if (pMain) pMain.textContent = priceEn;

      // Notes under price
      document.querySelectorAll('.hero .acc-note').forEach(el => {
        const txt = el.textContent || '';
        const a = el.querySelector('a');
        if (txt.includes('Xem trọn bộ') && a) {
          el.innerHTML = `💿 Full set: <a class="xlink" href="${a.getAttribute('href')}"><strong>${translateBundleLabel(a.textContent, 0, 'en')}</strong></a>`;
        } else if (txt.includes('Xem ưu đãi khi mua cùng') && a) {
          const href = a.getAttribute('href') || '';
          const m = href.match(/bo-suu-tap\/([^/]+)/);
          const cInfo = m && COL_EN[m[1]];
          const discM = (a.textContent || '').match(/-\d+%/);
          const cLbl = cInfo ? `${cInfo.short} Collection (${discM ? discM[0] : '-5%'})` : a.textContent;
          el.innerHTML = `🎁 Bundle deal with <a class="xlink" href="${href}"><strong>${cLbl}</strong></a>`;
        } else if (txt.includes('Giảm giá phụ kiện')) {
          el.textContent = '* Accessory discount when purchased with a Vinyl LP / Turntable — inbox us for consultation';
        } else if (txt.includes('tháng 11')) {
          el.textContent = '🎁 ' + translatePromoNote(txt.replace(/^🎁\s*/, ''), 'en');
        }
      });

      // Condition & Status pills
      const stLinks = document.querySelectorAll('.price-row a.status');
      if (stLinks[0]) stLinks[0].textContent = condEn;
      if (stLinks[1]) stLinks[1].textContent = stEn;

      // 4 CTA buttons
      const ctaRow = document.querySelector('.cta-row');
      if (ctaRow) {
        const primary = ctaRow.querySelector('.btn-copper');
        if (primary) {
          if (d.force_contact || d.s === 'pre-order' || d.contact_only) primary.textContent = 'Order';
          else if (d.s === 'out_of_stock') primary.textContent = '🔔 Notify';
          else primary.textContent = '+ Cart';
        }
        const shareSpan = ctaRow.querySelector('.btn-share span');
        if (shareSpan) shareSpan.textContent = 'Share';
      }

      // Audio label
      const audSmall = document.querySelector('.audio-box .small');
      if (audSmall) {
        const st = audSmall.querySelector('strong');
        audSmall.innerHTML = `30s Audio Preview: <strong>${st ? st.textContent : ''}</strong>`;
      }

      // Section boxes (Tracklist, Specs, Related Products, FAQ, Upsell, Related Collections, Keywords)
      document.querySelectorAll('section.box').forEach(sec => {
        const h2 = sec.querySelector('h2');
        if (!h2) return;
        const ht = h2.textContent || '';
        if (ht.includes('Danh sách bài hát')) {
          h2.textContent = 'Tracklist';
        } else if (ht.includes('Thông số nổi bật')) {
          h2.textContent = 'Key Specifications';
          if (d.sku && SKU_EN[d.sku] && SKU_EN[d.sku].specs) {
            const ul = sec.querySelector('ul');
            if (ul) ul.innerHTML = SKU_EN[d.sku].specs.map(s => `<li>${s}</li>`).join('');
          }
        } else if (ht.includes('Các đĩa đơn 12')) {
          h2.textContent = "💿 12'' Singles in this Boney M. Collection";
          translateUpCards(sec);
        } else if (ht.includes('Ấn phẩm liên quan')) {
          h2.textContent = '💿 Related Releases (Same Artist / Genre)';
          translateUpCards(sec);
        } else if (ht.includes('Câu hỏi thường gặp')) {
          h2.textContent = 'Frequently Asked Questions (FAQ)';
          const faqs = FAQS_EN[d.cat] || FAQS_EN.vinyl;
          const items = sec.querySelectorAll('details.faq-item');
          items.forEach((det, idx) => {
            if (!faqs[idx]) return;
            const sum = det.querySelector('summary');
            const p = det.querySelector('p');
            const moreA = p ? p.querySelector('a.faq-more') : null;
            const moreHref = moreA ? moreA.getAttribute('href') : '';
            if (sum) sum.textContent = faqs[idx].q;
            if (p) p.innerHTML = faqs[idx].a + (moreHref ? ` <a class="faq-more" href="${moreHref}">Read full guide →</a>` : '');
          });
        } else if (ht.includes('Gợi ý đi kèm') || ht.includes('Đĩa than mới về đề xuất')) {
          h2.textContent = ht.includes('Gợi ý đi kèm') ? 'Recommended from Hue Sound Vinyl Care' : 'Suggested Vinyl Pairings';
          translateUpCards(sec);
        } else if (ht.includes('Bộ sưu tập liên quan')) {
          h2.textContent = '✨ Related Collections (5%–8% Bundle Discount)';
          sec.querySelectorAll('a.up-card').forEach(card => {
            const href = card.getAttribute('href') || '';
            const m = href.match(/bo-suu-tap\/([^/]+)/);
            const cInfo = m && COL_EN[m[1]];
            const spans = card.querySelectorAll('span');
            if (spans[0]) spans[0].textContent = spans[0].textContent.replace(/Giảm\s*(\d+%)/i, '$1 OFF');
            if (spans[1]) spans[1].textContent = spans[1].textContent.replace(/ấn phẩm/i, 'items');
            if (spans[2]) spans[2].textContent = 'View collection deal →';
            const stEl = card.querySelector('strong');
            if (stEl && cInfo) stEl.textContent = `${cInfo.short} Collection`;
          });
        } else if (ht.includes('Từ khóa')) {
          h2.textContent = 'Related Keywords & Topics';
          sec.querySelectorAll('.kw-chip').forEach(chip => {
            const k = (chip.textContent || '').trim();
            if (KW_EN[k]) chip.textContent = KW_EN[k];
          });
        }
      });

      // Footer
      const ft = document.querySelector('footer');
      if (ft) ft.textContent = '© 2026 Hue Sound Express • Analog Audio • 3-Layer Seam Splits Prevention • Hotline/Zalo & WhatsApp: +84 932 313 918';

      // Share toast & Zalo popup
      const toast = document.getElementById('shareToast');
      if (toast) toast.textContent = '✓ Product link copied to share!';
      const popH3 = document.querySelector('#zaloPopup h3');
      if (popH3) popH3.textContent = '💬 Order / Inquire via Zalo & WhatsApp';
      const popNote = document.querySelector('#zaloPopup .chat-pop-note');
      if (popNote) popNote.textContent = '✓ Message copied automatically — paste & send in Zalo or open WhatsApp pre-filled!';
      const msgBox = document.getElementById('zaloMsgBox');
      const enMsg = `Hello Hue Sound Express, I would like to ${d.s === 'pre-order' ? 'pre-order' : 'inquire about'}: ${catEn} ${artEn} - ${titEn} (SKU: ${d.sku} | ${condEn} | Price: ${priceEn}). Link: ${window.location.href}`;
      if (msgBox) msgBox.value = enMsg;
      const zaloBtn = document.querySelector('#zaloPopup .btn-zalo');
      if (zaloBtn) zaloBtn.textContent = 'Open Zalo (09323.13918)';
      const waPopBtn = document.getElementById('waPopBtn');
      const waMainBtn = document.querySelector('.cta-row .btn-wa');
      const waEnHref = 'https://wa.me/84932313918?text=' + encodeURIComponent(enMsg);
      if (waPopBtn) { waPopBtn.textContent = 'Open WhatsApp (Pre-filled)'; waPopBtn.href = waEnHref; }
      if (waMainBtn) waMainBtn.href = waEnHref;
    }

    function translateUpCards(sec) {
      sec.querySelectorAll('a.up-card').forEach(card => {
        const meta = card.querySelector('div');
        if (meta) {
          meta.textContent = meta.textContent
            .replace(/Nhiều nghệ sĩ/gi, 'Various Artists')
            .replace(/Còn hàng/gi, 'In Stock')
            .replace(/Hết hàng/gi, 'Out of Stock');
        }
        const st = card.querySelector('strong');
        if (st) {
          const t = st.textContent.trim();
          const matchedSku = Object.keys(SKU_EN).find(k => {
            const href = card.getAttribute('href') || '';
            if (k === 'ACC-AQ-CARBON' && href.includes('choi-soi-carbon')) return true;
            if (k === 'ACC-SLEEVE-50' && href.includes('tui-lot-chong-tinh-dien')) return true;
            if (k === 'CARE-ULTRASONIC-01' && href.includes('rua-dia-sieu-am')) return true;
            if (k === 'ACC-AT607A' && href.includes('at607a')) return true;
            if (k === 'ACC-SCALE-01' && href.includes('can-luc-ti-kim')) return true;
            if (k === 'CARE-SETUP-01' && href.includes('can-chinh-mam-than')) return true;
            return false;
          });
          if (matchedSku) st.textContent = SKU_EN[matchedSku].t;
          else st.textContent = translateTitle(t, '', 'en');
        }
        const sp = card.querySelector('span');
        if (sp) {
          sp.textContent = sp.textContent.replace(/Liên hệ/gi, 'Contact').replace(/\s*đ$/i, ' VND');
        }
      });
    }

    function applyCollectionPageEn(c) {
      document.documentElement.lang = 'en';
      const info = COL_EN[c.slug] || { short: c.short, title: c.title, desc: c.desc };
      document.title = `${info.title} | Hue Sound Express`;
      const backA = document.querySelector('.topbar .back');
      if (backA) backA.textContent = '← Back to Hue Sound Express Listening Lounge';
      const topBrand = document.querySelector('.topbar span:not([id])');
      if (topBrand && /BỘ SƯU TẬP/i.test(topBrand.textContent || '')) topBrand.textContent = 'ANALOG AUDIO COLLECTION';
      const h1 = document.querySelector('.hero-col h1, .hero h1');
      if (h1) h1.textContent = info.title;
      const lead = document.querySelector('.hero-col > p, .hero .lead');
      if (lead) lead.innerHTML = `${info.desc} Showing <strong>${c.count}</strong> curated releases (auto-updated with new arrivals).`;
      document.querySelectorAll('.cta-bar a.btn, .hero .cta a.btn').forEach(b => {
        const txt = b.textContent || '';
        if (txt.includes('Full Combo')) b.textContent = `+ Add Full ${c.count}-LP Set (-${c.disc}%) to Cart / Quote`;
        else if (txt.includes('Zalo')) b.textContent = `💬 Order Collection (-${c.disc}%) via Zalo (09323.13918)`;
        else if (txt.includes('WhatsApp')) b.textContent = '💬 Order via WhatsApp';
      });
      // Combo banner inside hero-col
      const bannerDiv = document.querySelector('.hero-col > div[style*="border-radius:12px"], .hero > div[style*="border-radius:12px"]');
      if (bannerDiv) {
        const divs = bannerDiv.querySelectorAll('div > div');
        if (divs[0]) divs[0].textContent = `🎁 ${info.short} Collection Bundle – ${c.disc}% OFF`;
        if (divs[1]) divs[1].innerHTML = `Enjoy an extra <strong>${c.disc}% discount</strong> when ordering 2+ items from this collection • Message Zalo 09323.13918 or WhatsApp +84 932 313 918 for curated pairing & instant PDF quotes.`;
      }
      // Product cards inside collection
      document.querySelectorAll('.prod-card').forEach(card => {
        const tEl = card.querySelector('.p-title');
        if (tEl) tEl.textContent = translateTitle(tEl.textContent, '', 'en');
        const aEl = card.querySelector('.p-art');
        if (aEl) aEl.textContent = translateArtist(aEl.textContent, 'en');
        const mEl = card.querySelector('.p-meta');
        if (mEl) {
          mEl.textContent = mEl.textContent
            .replace(/Mới 100% \(M\)/gi, 'New seal (M)')
            .replace(/Còn hàng/gi, 'In Stock')
            .replace(/Hết hàng/gi, 'Out of Stock');
        }
        const pEl = card.querySelector('.p-price');
        if (pEl) {
          pEl.innerHTML = pEl.innerHTML.replace(/Liên hệ/gi, 'Contact').replace(/\s*đ/g, ' VND');
        }
      });
      // Other collections chips
      const secH2 = document.querySelector('.other-cols h2, section.box h2');
      if (secH2) secH2.textContent = '✨ Explore Other Curated Collections';
      document.querySelectorAll('a.col-chip').forEach(chip => {
        const m = (chip.getAttribute('href') || '').match(/\.\.\/([^/]+)/);
        if (m && COL_EN[m[1]]) chip.textContent = COL_EN[m[1]].title;
      });
      const ft = document.querySelector('footer');
      if (ft) ft.textContent = '© 2026 Hue Sound Express – Where sound finds its color • Analog Audio • Hotline/Zalo & WhatsApp: +84 932 313 918';
    }

    function applyStaticLang(l) {
      paintToggle(l);
      if (l === 'en') {
        if (pData) applyProductPageEn(pData);
        if (cData) applyCollectionPageEn(cData);
      }
    }

    applyStaticLang(getLang());
  }

  window.HSE_I18N = {
    COL_EN,
    GENRE_EN,
    COND_EN,
    STATUS_EN,
    CAT_EN,
    SKU_EN,
    KW_EN,
    FAQS_EN,
    translateArtist,
    translateTitle,
    translateLabel,
    translateFormat,
    translateVinylColor,
    formatPrice,
    buildEnDesc,
    translatePromoNote,
    translateBundleLabel,
    getLang,
    setLang
  };

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initStaticPageI18n);
  } else {
    initStaticPageI18n();
  }
})();
