# قلمروهای تاریخی ایران (هخامنشی، اشکانی، ساسانی و سلجوقی — Cliopatria v1.1)

تمامی نقشه‌های زیر به‌طور خودکار توسط `examples/historical/11_iran_historical_atlas_cliopatria.sh` از چندضلعی‌های مستند **Cliopatria v1.1** (`Apache-2.0`) روی مدل توپوگرافی واقعی `@earth_relief_05m` و شبکه رودخانه‌های `coast -Ia` تولید و به صورت چشمی بررسی شده‌اند.

## ۱. شاهنشاهی هخامنشی — برش مستند ۵۰۰ پیش از میلاد (عصر داریوش بزرگ)

<figure class="gmt-figure">
  <img src="../../assets/figures/hist_achaemenid_500bce.png" alt="اطلس تاریخی ایران — شاهنشاهی هخامنشی ۵۰۰ پیش از میلاد">
  <figcaption><strong>نقشه تاریخی ۱:</strong> گستره مستند شاهنشاهی هخامنشی در سال ۵۰۰ پیش از میلاد در پایگاه Cliopatria v1.1 (۱۱ چندضلعی شامل نواحی مرکزی و ساتراپی‌ها) همراه با پایتخت تشریفاتی تخت جمشید (پارسه).</figcaption>
</figure>

## ۲. شاهنشاهی اشکانی (پارت‌ها) — برش مستند ۹۱ پیش از میلاد

<figure class="gmt-figure">
  <img src="../../assets/figures/hist_parthian_100bce.png" alt="اطلس تاریخی ایران — شاهنشاهی اشکانی ۹۱ پیش از میلاد">
  <figcaption><strong>نقشه تاریخی ۲:</strong> گستره قلمرو اشکانیان در سال ۹۱ پیش از میلاد (Cliopatria v1.1) با نمایش پایتخت تیسفون و پهنه‌های مرزی تقریبی با خط‌چین.</figcaption>
</figure>

## ۳. شاهنشاهی ساسانی — برش مستند ۵۴۶ میلادی (عصر خسرو انوشیروان)

<figure class="gmt-figure">
  <img src="../../assets/figures/hist_sasanian_550ce.png" alt="اطلس تاریخی ایران — شاهنشاهی ساسانی ۵۴۶ میلادی">
  <figcaption><strong>نقشه تاریخی ۳:</strong> قلمرو شاهنشاهی ساسانی در سال ۵۴۶ میلادی (Cliopatria v1.1) با نمایش تیسفون، جبهه غربی در مجاورت بیزانس و نواحی شرقی.</figcaption>
</figure>

## ۴. امپراتوری سلجوقیان بزرگ — برش مستند ۱۰۹۴ میلادی (عصر ملکشاه)

<figure class="gmt-figure">
  <img src="../../assets/figures/hist_seljuk_1090ce.png" alt="اطلس تاریخی ایران — امپراتوری سلجوقیان بزرگ ۱۰۹۴ میلادی">
  <figcaption><strong>نقشه تاریخی ۴:</strong> گستره امپراتوری سلجوقیان بزرگ در سال ۱۰۹۴ میلادی (Cliopatria v1.1) با پایتخت اصفهان.</figcaption>
</figure>

<!-- GMT-FARSI-DOWNLOAD-BLOCK -->

---

## دانلود مستقیم اسکریپت و فایل خروجی

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/11_iran_historical_atlas_cliopatria.sh" download="11_iran_historical_atlas_cliopatria.sh">⬇️ دانلود اسکریپت کامل (11_iran_historical_atlas_cliopatria.sh)</a>
  <a class="dl-btn" href="../../assets/figures/hist_achaemenid_500bce.png" download="hist_achaemenid_500bce.png">🖼️ دانلود تصویر با کیفیت بالا (PNG)</a>
  <a class="dl-btn" href="../../assets/scripts/gmt_persian.py" download="gmt_persian.py">✍️ دانلود ابزار فارسی (gmt_persian.py)</a>
</div>

??? example "مشاهده و کپی کد کامل اسکریپت قابل اجرا (`11_iran_historical_atlas_cliopatria.sh`)"
    ```bash
    #!/usr/bin/env bash
    # Example 11: Historical GIS Atlas of Iran (Cliopatria v1.1 WGS84, Apache-2.0)
    # Renders 4 documented macro-historical polity slices (Achaemenid 500 BCE, Parthian 91 BCE,
    # Sasanian 546 CE, plus Great Seljuk 1090 CE or Safavid if present) with explicit dashed
    # uncertainty frontiers, historical capitals, terrain, and scholarly provenance.
    set -euo pipefail
    
    GMT="${GMT_BIN:-gmt}"
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
    PROC="${GMT_FARSI_DATA_DIR:-${HOME}/GMT-Farsi-Data}/processed/historical"
    FA="${REPO}/scripts/gmt_persian.py"
    OUT="${REPO}/docs/assets/figures"
    mkdir -p "$OUT"
    export GS_FONTPATH="${HOME}/.local/share/fonts/persian"
    
    TMP="$(mktemp -d)"
    trap 'rm -rf "$TMP"' EXIT
    cd "$TMP"
    
    render_hist_map() {
      local outname="$1"
      local gmt_poly="$2"
      local region="$3"
      local fill_col="$4"
      local line_col="$5"
      local title_fa="$6"
      local subtitle_fa="$7"
      local cap_lon="$8"
      local cap_lat="$9"
      local cap_name="${10}"
    
      "$GMT" begin "${OUT}/${outname}" png,pdf E300
        "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.11c FONT_ANNOT_PRIMARY 8p,Helvetica,black FORMAT_GEO_MAP dddF
        "$GMT" grdimage @earth_relief_05m -R${region} -JM16c -Cgeo -I+d+nt0.5 -Bxa10f5 -Bya5f2.5 -BWSne -t35
        "$GMT" coast -Di -S#dbeafe -W1/0.4p,#0284c7 -Ia/0.35p,#38bdf8
    
        # Translucent polity fill + dashed uncertain frontier zone (never imply surveyed modern border!)
        "$GMT" plot "$gmt_poly" -G${fill_col}@55 -W1.5p,${line_col},6p_3p
    
        # Principal historical capital
        printf "%s %s\n" "$cap_lon" "$cap_lat" | "$GMT" plot -Ss0.28c -G#facc15 -W0.8p,#0f172a
        "$FA" place "$cap_name" --lon "$cap_lon" --lat "$(awk -v y="$cap_lat" 'BEGIN{printf "%.2f", y-1.15}')" \
          --font "Vazirmatn Bold 8.5" --color "#0f172a" --bg "#ffffffdd" --border "#334155" --border-width 0.5 --pad-x 3 --pad-y 1.5 --gmt "$GMT"
    
        "$FA" place "$title_fa" \
          --anchor TC --outside --justify BC --offset 0c/0.75c \
          --font "Vazirmatn Bold 12.5" --color "#0f172a" --gmt "$GMT"
        "$FA" place "$subtitle_fa" \
          --anchor TC --outside --justify BC --offset 0c/0.20c \
          --font "Estedad Medium 7.6" --color "#475569" --gmt "$GMT"
        "$FA" place "منبع مرزها: Cliopatria v1.1 (Seshat / Apache-2.0) — خطوط خط‌چین نشانگر پهنه‌های مرزی تقریبی و متغیر تاریخی است" \
          --anchor BC --outside --justify TC --offset 0c/0.65c \
          --font "Estedad Regular 7.6" --color "#475569" --gmt "$GMT"
      "$GMT" end
      echo "Generated ${OUT}/${outname}.png"
    }
    
    render_hist_map "hist_achaemenid_500bce" "${PROC}/achaemenid_500bce.gmt" \
      "20/78/18/46" "#b45309" "#78350f" \
      "اطلس تاریخی ایران — شاهنشاهی هخامنشی (حدود ۵۰۰ پیش از میلاد)" \
      "گستره مستند عصر داریوش بزرگ در پایگاه Cliopatria | پایتخت تشریفاتی: تخت جمشید (پارسه)" \
      "52.89" "29.93" "تخت جمشید (پارسه)"
    
    render_hist_map "hist_parthian_100bce" "${PROC}/parthian_100bce.gmt" \
      "34/72/22/45" "#0f766e" "#134e4a" \
      "اطلس تاریخی ایران — شاهنشاهی اشکانی (برش مستند ۹۱ پیش از میلاد)" \
      "گستره قلمرو اشکانیان و دولت‌های تابع در پایگاه Cliopatria | پایتخت: تیسفون" \
      "44.58" "33.09" "تیسفون"
    
    render_hist_map "hist_sasanian_550ce" "${PROC}/sasanian_550ce.gmt" \
      "32/74/20/46" "#7c3aed" "#4c1d95" \
      "اطلس تاریخی ایران — شاهنشاهی ساسانی (برش مستند ۵۴۶ میلادی)" \
      "دوره خسرو اول (انوشیروان) در پایگاه Cliopatria | پایتخت: تیسفون" \
      "44.58" "33.09" "تیسفون"
    
    render_hist_map "hist_seljuk_1090ce" "${PROC}/seljuk_1090ce.gmt" \
      "26/74/20/46" "#0369a1" "#0c4a6e" \
      "اطلس تاریخی ایران — امپراتوری سلجوقیان بزرگ (برش مستند ۱۰۹۴ میلادی)" \
      "عصر ملکشاه سلجوقی و نظام‌الملک در پایگاه Cliopatria | پایتخت: اصفهان" \
      "51.67" "32.65" "اصفهان"
    ```
