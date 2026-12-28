# اطلس گسل‌های فعال ایران و غرب آسیا (پایگاه جهانی GEM)

فلات ایران در پهنه برخوردی فعال بین صفحات **عربستان** و **اوراسیا** قرار گرفته و کوتاه‌شدگی پوسته‌ای در آن از طریق ترکیبی از کمربندهای راندگی (زاگرس، البرز، کپه‌داغ، مکران) و سامانه‌های امتدادلغز بزرگ (شمال تبریز، جوان اصلی، درونه، دشت بیاض، نایبند، گوک، کازرون، زندان–میناب و سیستان) تقسیم (Partition) می‌شود.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig02_iran_active_faults_gem.png" alt="اطلس گسل‌های فعال ایران از پایگاه GEM">
  <figcaption><strong>شکل ۲:</strong> اطلس گسل‌های فعال ایران و غرب آسیا (۷۲۶ قطعه گسل نرمال‌سازی‌شده از GEM Global Active Faults، مجوز CC-BY-SA-4.0) روی سایه‌زنی توپوگرافی SRTM15.</figcaption>
</figure>

<div class="provenance-box">
  <strong>منبع و اصل علمی عدم استنباط:</strong> داده خام از <code>GEMScienceTools/gem-global-active-faults</code> (Styron &amp; Pagani, 2020; DOI: <code>10.1177/8755293020944182</code>; مجوز <code>CC-BY-SA-4.0</code>) استخراج و در <code>fault_atlas/iran_active_faults_gem_normalized.csv</code> با طرح‌واره ۱۸ ستونی ذخیره شده است. ۱۱۵ قطعه گسل فاقد <code>slip_type</code> مستند بدون استنباط به صورت خط‌چین خاکستری نمایش داده شده‌اند و چون جهت شیب (<code>dip_dir</code>) در زیرمجموعه خاورمیانه GEM ثبت نشده، دندانه‌های فرادیواره به‌طور مصنوعی اضافه نشده‌اند.
</div>

## آمار واقعی قطعات گسل نرمال‌سازی‌شده (۳۸° تا ۶۸° شرقی، ۲۲° تا ۴۳° شمالی)

| رده سازوکار مستند در GEM | تعداد قطعات | نمایش کارت گرافیک در نقشه |
| :--- | :---: | :--- |
| راندگی / معکوس (`Reverse` / `Thrust` / `Subduction`) | ۲۹۲ | خط ممتد زرشکی (`#b91c1c`) |
| امتدادلغز راست‌بر (`Dextral`) | ۱۷۳ | خط ممتد آبی (`#1d4ed8`) |
| امتدادلغز چپ‌بر (`Sinistral`) | ۱۳۷ | خط ممتد سبز (`#047857`) |
| عادی (`Normal`) | ۹ | خط ممتد بنفش (`#7c3aed`) |
| نامشخص در پایگاه GEM (`Unclassified`) | ۱۱۵ | خط‌چین خاکستری (`#475569,--`) |
| **مجموع** | **۷۲۶** | اسکریپت: `examples/faults/02_iran_active_faults_gem.sh` |

## بازتولید نقشه

```bash
python data_acquisition/fetch_core_datasets.py
python data_processing/normalize_core_datasets.py
bash examples/faults/02_iran_active_faults_gem.sh
```

<!-- GMT-FARSI-DOWNLOAD-BLOCK -->

---

## دانلود مستقیم اسکریپت و فایل خروجی

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/02_iran_active_faults_gem.sh" download="02_iran_active_faults_gem.sh">⬇️ دانلود اسکریپت کامل (02_iran_active_faults_gem.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig02_iran_active_faults_gem.png" download="fig02_iran_active_faults_gem.png">🖼️ دانلود تصویر با کیفیت بالا (PNG)</a>
  <a class="dl-btn" href="../../assets/scripts/gmt_persian.py" download="gmt_persian.py">✍️ دانلود ابزار فارسی (gmt_persian.py)</a>
</div>

??? example "مشاهده و کپی کد کامل اسکریپت قابل اجرا (`02_iran_active_faults_gem.sh`)"
    ```bash
    #!/usr/bin/env bash
    # Example 02: National Iranian Active Fault Atlas (GEM Global Active Faults, CC-BY-SA-4.0)
    set -euo pipefail
    
    GMT="${GMT_BIN:-gmt}"
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
    PROC="${GMT_FARSI_DATA_DIR:-${HOME}/GMT-Farsi-Data}/processed"
    FA="${REPO}/scripts/gmt_persian.py"
    OUT="${REPO}/docs/assets/figures"
    mkdir -p "$OUT"
    export GS_FONTPATH="${HOME}/.local/share/fonts/persian"
    
    TMP="$(mktemp -d)"
    trap 'rm -rf "$TMP"' EXIT
    cd "$TMP"
    
    cat > legend_faults.json <<'EOF'
    [
      {"label": "گسل‌های راندگی / معکوس (GEM)", "type": "line", "color": "#b91c1c", "width": 1.8},
      {"label": "امتدادلغز راست‌بر (Dextral)", "type": "line", "color": "#1d4ed8", "width": 1.6},
      {"label": "امتدادلغز چپ‌بر (Sinistral)", "type": "line", "color": "#047857", "width": 1.6},
      {"label": "گسل عادی (Normal)", "type": "line", "color": "#7c3aed", "width": 1.6},
      {"label": "سازوکار نامشخص در پایگاه GEM", "type": "dashed", "color": "#475569", "width": 1.2}
    ]
    EOF
    
    "$GMT" begin "${OUT}/fig02_iran_active_faults_gem" png,pdf E300
      "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.11c FONT_ANNOT_PRIMARY 8.5p,Helvetica,black FORMAT_GEO_MAP dddF
    
      # Subtle desaturated topographic hillshade background so fault kinematics stand out clearly
      "$GMT" grdimage @earth_relief_02m -R43.0/64.5/24.0/41.0 -JM16c -Cgray -I+d+nt0.6 -Bxa4f2 -Bya4f2 -BWSne
      "$GMT" coast -Dh -S#dbeafe -W1/0.45p,#0284c7 -W2/0.4p,#0284c7 -N1/0.6p,#64748b,--
    
      # Plot real normalized GEM Global Active Faults strictly by documented kinematics
      "$GMT" plot "${PROC}/faults/iran_gem_unclassified.gmt" -W0.7p,#475569,--
      "$GMT" plot "${PROC}/faults/iran_gem_normal.gmt" -W1.2p,#7c3aed
      "$GMT" plot "${PROC}/faults/iran_gem_sinistral.gmt" -W1.3p,#047857
      "$GMT" plot "${PROC}/faults/iran_gem_dextral.gmt" -W1.3p,#1d4ed8
      "$GMT" plot "${PROC}/faults/iran_gem_reverse_thrust_unoriented.gmt" -W1.5p,#b91c1c
    
      # Titles
      "$FA" place "اطلس گسل‌های فعال ایران و غرب آسیا (پایگاه جهانی GEM)" \
        --anchor TC --outside --justify BC --offset 0c/0.78c \
        --font "Vazirmatn Bold 13" --color "#0f172a" --gmt "$GMT"
      "$FA" place "تفکیک صرفاً بر اساس داده‌های مستند GEM (۷۲۶ قطعه گسل، مجوز CC-BY-SA-4.0) — موارد نامشخص بدون استنباط" \
        --anchor TC --outside --justify BC --offset 0c/0.22c \
        --font "Estedad Medium 8" --color "#475569" --gmt "$GMT"
    
      # Major Iranian active fault labels (verified positions)
      "$FA" place "گسل شمال تبریز" --lon 46.8 --lat 38.45 --font "Vazirmatn Bold 8" --color "#1e3a8a" --halo-color white --halo-width 2.2 --gmt "$GMT"
      "$FA" place "البرز / شمال تهران و مشا" --lon 52.0 --lat 36.25 --font "Vazirmatn Bold 7.8" --color "#7f1d1d" --halo-color white --halo-width 2.2 --gmt "$GMT"
      "$FA" place "گسل کپه‌داغ" --lon 58.3 --lat 38.1 --angle -25 --font "Vazirmatn Bold 7.8" --color "#1e3a8a" --halo-color white --halo-width 2.0 --gmt "$GMT"
      "$FA" place "گسل درونه" --lon 57.2 --lat 35.35 --font "Vazirmatn Bold 8" --color "#065f46" --halo-color white --halo-width 2.2 --gmt "$GMT"
      "$FA" place "گسل جوان اصلی زاگرس" --lon 48.6 --lat 34.0 --angle -45 --font "Vazirmatn Bold 8" --color "#1e3a8a" --halo-color white --halo-width 2.2 --gmt "$GMT"
      "$FA" place "کمربند رانده–چین‌خورده زاگرس" --lon 51.8 --lat 31.35 --angle -40 --font "Estedad Bold 7.8" --color "#991b1b" --halo-color white --halo-width 2.2 --gmt "$GMT"
      "$FA" place "گسل کازرون" --lon 51.4 --lat 29.3 --angle -78 --font "Vazirmatn Bold 7.5" --color "#1e3a8a" --halo-color white --halo-width 2.0 --gmt "$GMT"
      "$FA" place "گسل نایبند و گوک" --lon 57.5 --lat 31.8 --angle -80 --font "Vazirmatn Bold 7.5" --color "#1e3a8a" --halo-color white --halo-width 2.0 --gmt "$GMT"
      "$FA" place "گسل‌های سیستان و نهبندان" --lon 60.6 --lat 31.7 --angle -78 --font "Vazirmatn Bold 7.5" --color "#1e3a8a" --halo-color white --halo-width 2.0 --gmt "$GMT"
      "$FA" place "زندان–میناب" --lon 56.9 --lat 27.6 --font "Vazirmatn Bold 7.5" --color "#1e3a8a" --halo-color white --halo-width 2.0 --gmt "$GMT"
      "$FA" place "پهنه فرورانش مکران" --lon 61.3 --lat 25.3 --font "Vazirmatn Bold 8.5" --color "#991b1b" --halo-color white --halo-width 2.4 --gmt "$GMT"
    
      # RTL Persian Legend
      "$FA" legend --spec legend_faults.json --title "راهنمای سازوکار گسل‌ها" \
        --font "Estedad Regular 7.5" --title-font "Vazirmatn Bold 8.5" \
        --place --anchor BL --justify BL --offset 0.22c/0.22c --gmt "$GMT"
    "$GMT" end
    echo "Generated ${OUT}/fig02_iran_active_faults_gem.png"
    ```
