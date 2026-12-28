# استاندارد نمادهای زمین‌شناسی گسل‌ها در GMT 6 (FGDC / USGS)

در نقشه‌نگاری زمین‌ساختی، جهت‌گیری نمادهای گسلی (مانند مثلث‌های راندگی روی **فرادیواره / Hanging Wall** یا مستطیل‌های گسل عادی روی بلوک فروافتاده) معنای فیزیکی مستقیم دارد. در GMT، گزینه `-Sf` جهت قرارگیری نماد (`+l` چپ خط یا `+r` راست خط) را نسبت به **ترتیب ثبت رئوس (Vertex Order)** در فایل ورودی تعیین می‌کند!

<figure class="gmt-figure">
  <img src="../../assets/figures/fig03_geological_fault_symbols.png" alt="استاندارد نمادهای زمین‌شناسی گسل‌ها در GMT 6">
  <figcaption><strong>شکل ۳:</strong> راهنمای استاندارد نمادهای گسلی FGDC/USGS در GMT 6.8 و آزمون مستقیم وارونگی ترتیب نقاط (ردیف‌های ۱ و ۲) که نشان می‌دهد معکوس شدن ترتیب نقاط چگونه دندانه‌های راندگی را از فرادیواره شمالی به سمت جنوب جابه‌جا می‌کند.</figcaption>
</figure>

## کد GMT 6.8 برای هر نماد زمین‌شناسی

```bash
# ۱) راندگی / معکوس با مثلث روی سمت چپ خط (از غرب به شرق => فرادیواره شمالی):
gmt plot thrust_w_to_e.xy -W1.5p,#b91c1c -Sf0.70c/0.17c+l+t -G#b91c1c

# ۲) گسل عادی با مستطیل روی بلوک فروافتاده (+r+b):
gmt plot normal.xy -W1.5p,#7c3aed -Sf0.70c/0.13c+r+b -G#7c3aed

# ۳) گسل امتدادلغز راست‌بر (خط اصلی + دو پیکان موازی در جهت حرکت):
gmt plot dextral.xy -W1.6p,#1d4ed8
printf "2.1 6.38 0 1.4c\n3.5 5.82 180 1.4c\n" | gmt plot -Sv0.22c+e+h0.5 -G#1d4ed8 -W1.0p,#1d4ed8

# ۴) گسل استنباطی (خط‌چین) و گسل پنهان/کور (نقطه‌چین):
gmt plot inferred.xy  -W1.4p,#475569,6p_4p
gmt plot concealed.xy -W1.5p,#64748b,2p_3p
```

!!! danger "قانون طلایی کنترل کیفیت گسل‌های راندگی"
    هرگز بدون بررسی `dip_direction` و جهت بردار تانژانت خط از `-Sf+l+t` استفاده نکنید. تابع `orient_line_for_left_hanging_wall()` در `data_processing/normalize_core_datasets.py` به‌طور خودکار ضرب داخلی بردار عمود سمت چپ خط را با آزیموت شیب می‌سنجد و در صورت منفی بودن، ترتیب نقاط را معکوس می‌کند؛ اگر `dip_direction` نامعلوم باشد، از درج دندانه خودداری می‌کند.

<!-- GMT-FARSI-DOWNLOAD-BLOCK -->

---

## دانلود مستقیم اسکریپت و فایل خروجی

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/03_geological_fault_symbols.sh" download="03_geological_fault_symbols.sh">⬇️ دانلود اسکریپت کامل (03_geological_fault_symbols.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig03_geological_fault_symbols.png" download="fig03_geological_fault_symbols.png">🖼️ دانلود تصویر با کیفیت بالا (PNG)</a>
  <a class="dl-btn" href="../../assets/scripts/gmt_persian.py" download="gmt_persian.py">✍️ دانلود ابزار فارسی (gmt_persian.py)</a>
</div>

??? example "مشاهده و کپی کد کامل اسکریپت قابل اجرا (`03_geological_fault_symbols.sh`)"
    ```bash
    #!/usr/bin/env bash
    # Example 03: Standard FGDC/USGS Geological Fault Symbols in GMT 6.8
    # Explicitly demonstrates vertex ordering & hanging-wall teeth verification (-Sf+l+t vs reversed line).
    set -euo pipefail
    
    GMT="${GMT_BIN:-gmt}"
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
    FA="${REPO}/scripts/gmt_persian.py"
    OUT="${REPO}/docs/assets/figures"
    mkdir -p "$OUT"
    export GS_FONTPATH="${HOME}/.local/share/fonts/persian"
    
    TMP="$(mktemp -d)"
    trap 'rm -rf "$TMP"' EXIT
    cd "$TMP"
    
    "$GMT" begin "${OUT}/fig03_geological_fault_symbols" png,pdf E300
      "$GMT" basemap -R0/18/0/11.5 -JX18c/11.5c -Bwesn+g#f8fafc --MAP_FRAME_PEN=0.9p,#334155
    
      # Subtle vertical separator between left symbol column (0..5.4) and right Persian legend column (5.6..17.6)
      printf "5.5 0.2\n5.5 11.3\n" | "$GMT" plot -W0.5p,#cbd5e1,--
    
      # Title & Subtitle
      "$FA" place "استاندارد نمادهای زمین‌شناسی گسل‌ها در GMT 6 (مبتنی بر کنوانسیون FGDC / USGS)" \
        --anchor TC --outside --justify BC --offset 0c/0.55c \
        --font "Vazirmatn Bold 12.5" --color "#0f172a" --gmt "$GMT"
      "$FA" place "آزمون ترتیب نقاط (Vertex Order) برای اطمینان از قرارگیری صحیح دندانه‌های راندگی روی فرادیواره (Hanging Wall)" \
        --anchor TC --outside --justify BC --offset 0c/0.12c \
        --font "Estedad Medium 8" --color "#475569" --gmt "$GMT"
    
      # 1) Thrust / Reverse fault (West -> East, teeth on LEFT = North hanging wall)
      printf "0.7 10.3\n4.9 10.3\n" > f1.xy
      "$GMT" plot f1.xy -W1.5p,#b91c1c -Sf0.70c/0.17c+l+t -G#b91c1c
      "$FA" place "۱. راندگی / معکوس (ترتیب غرب→شرق، +l+t: فرادیواره در شمال)" --lon 17.5 --lat 10.3 --justify MR --font "Vazirmatn Medium 8.2" --color "#0f172a" --gmt "$GMT"
    
      # 2) Same line REVERSED (East -> West, +l+t flips teeth to SOUTH hanging wall!)
      printf "4.9 8.9\n0.7 8.9\n" > f2.xy
      "$GMT" plot f2.xy -W1.5p,#dc2626 -Sf0.70c/0.17c+l+t -G#dc2626
      "$FA" place "۲. آزمون وارونگی ترتیب نقاط (شرق→غرب): دندانه‌ها به جنوب می‌افتد!" --lon 17.5 --lat 8.9 --justify MR --font "Vazirmatn Medium 8.2" --color "#991b1b" --gmt "$GMT"
    
      # 3) Normal fault (ticks/boxes on hanging wall side -Sf+r+b)
      printf "0.7 7.5\n4.9 7.5\n" > f3.xy
      "$GMT" plot f3.xy -W1.5p,#7c3aed -Sf0.70c/0.13c+r+b -G#7c3aed
      "$FA" place "۳. گسل عادی (Normal) — مستطیل روی بلوک فروافتاده (-Sf+r+b)" --lon 17.5 --lat 7.5 --justify MR --font "Vazirmatn Medium 8.2" --color "#0f172a" --gmt "$GMT"
    
      # 4) Right-lateral strike-slip (Dextral: opposing arrows)
      printf "0.7 6.1\n4.9 6.1\n" > f4.xy
      "$GMT" plot f4.xy -W1.6p,#1d4ed8
      printf "2.1 6.38 0 1.4c\n3.5 5.82 180 1.4c\n" | "$GMT" plot -Sv0.22c+e+h0.5 -G#1d4ed8 -W1.0p,#1d4ed8
      "$FA" place "۴. گسل امتدادلغز راست‌بر (Dextral — مثال: شمال تبریز، جوان اصلی)" --lon 17.5 --lat 6.1 --justify MR --font "Vazirmatn Medium 8.2" --color "#0f172a" --gmt "$GMT"
    
      # 5) Left-lateral strike-slip (Sinistral)
      printf "0.7 4.7\n4.9 4.7\n" > f5.xy
      "$GMT" plot f5.xy -W1.6p,#047857
      printf "3.5 4.98 180 1.4c\n2.1 4.42 0 1.4c\n" | "$GMT" plot -Sv0.22c+e+h0.5 -G#047857 -W1.0p,#047857
      "$FA" place "۵. گسل امتدادلغز چپ‌بر (Sinistral — مثال: گسل درونه و دشت بیاض)" --lon 17.5 --lat 4.7 --justify MR --font "Vazirmatn Medium 8.2" --color "#0f172a" --gmt "$GMT"
    
      # 6) Inferred / Approximate fault (dashed)
      printf "0.7 3.3\n4.9 3.3\n" > f6.xy
      "$GMT" plot f6.xy -W1.4p,#475569,6p_4p
      "$FA" place "۶. گسل استنباطی / تقریبی (Inferred — خط‌چین بلند)" --lon 17.5 --lat 3.3 --justify MR --font "Vazirmatn Medium 8.2" --color "#0f172a" --gmt "$GMT"
    
      # 7) Concealed / Blind fault (dotted)
      printf "0.7 1.9\n4.9 1.9\n" > f7.xy
      "$GMT" plot f7.xy -W1.5p,#64748b,2p_3p
      "$FA" place "۷. گسل پنهان / کور (Blind / Concealed — نقطه‌چین)" --lon 17.5 --lat 1.9 --justify MR --font "Vazirmatn Medium 8.2" --color "#0f172a" --gmt "$GMT"
    
      # 8) Subduction trench (Makran style teeth on upper plate)
      printf "0.7 0.75\n4.9 0.75\n" > f8.xy
      "$GMT" plot f8.xy -W1.7p,#0f172a -Sf0.75c/0.20c+l+t -G#0f172a
      "$FA" place "۸. گودال فرورانش (Subduction Front — دندانه‌ها روی صفحه فرارانده)" --lon 17.5 --lat 0.75 --justify MR --font "Vazirmatn Medium 8.2" --color "#0f172a" --gmt "$GMT"
    "$GMT" end
    echo "Generated ${OUT}/fig03_geological_fault_symbols.png"
    ```
