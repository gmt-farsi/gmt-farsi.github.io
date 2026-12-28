# اولین نقشه توپوگرافی ایران با GMT 6.8

این آموزش ساخت اولین نقشه استاندارد توپوگرافی و ژرفاسنجی ایران را با داده‌های جهانی **SRTM15 v2.7** (`@earth_relief_02m`)، پالت ادراکی **Crameri `oleron`** و برچسب‌گذاری کامل فارسی گام‌به‌گام نشان می‌دهد.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig01_iran_topography.png" alt="نقشه توپوگرافی فلات ایران با GMT 6.8">
  <figcaption><strong>شکل ۱:</strong> نقشه توپوگرافی و ژرفاسنجی فلات ایران با مدل ارتفاعی SRTM15 (تفکیک‌پذیری ۲ دقیقه قوسی)، پالت ادراکی <code>oleron</code> و راهنمای برداری فارسی.</figcaption>
</figure>

<div class="provenance-box">
  <strong>شناسنامه علمی:</strong> مدل ارتفاعی SRTM15+ v2.7 (Tozer et al., 2019 — سرور راه دور GMT <code>@earth_relief_02m</code>) | خطوط ساحلی GSHHG (<code>-Dh</code>) | تصویر مرکاتور <code>-JM16c</code> | خروجی اعتبارسنجی‌شده با GMT <code>6.8.0</code>.
</div>

## اسکریپت کامل و قابل اجرا (GMT Modern Mode)

```bash
#!/usr/bin/env bash
set -euo pipefail

GMT="${GMT_BIN:-gmt}"
FA="scripts/gmt_persian.py"

"$GMT" begin fig01_iran_topography png,pdf E300
  "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.12c \
             FONT_ANNOT_PRIMARY 8.5p,Helvetica,black FORMAT_GEO_MAP dddF

  # رسم شبکه توپوگرافی و ژرفاسنجی با سایه‌زنی خودکار (-I+d)
  "$GMT" grdimage @earth_relief_02m -R43.5/64.0/24.5/40.5 -JM16c \
         -Coleron -I+d -Bxa4f2 -Bya4f2 -BWSne

  # خط ساحلی، دریاچه‌ها و مرزهای بین‌المللی با دقت بالا (-Dh)
  "$GMT" coast -Dh -W1/0.6p,3/105/161 -W2/0.5p,3/105/161 \
         -N1/0.9p,51/65/85,-- -S204/232/248@35

  # نوار رنگ افقی پایین نقشه
  "$GMT" colorbar -DJBC+w12.5c/0.35c+o0c/0.85c+h+e -Bxa1000f500

  # عنوان، برچسب نوار رنگ و نام شهرها با هاله سفید
  "$FA" place "نقشه توپوگرافی فلات ایران — استاندارد نگارش فارسی در GMT 6.8" \
    --anchor TC --outside --justify BC --offset 0c/0.85c \
    --font "Vazirmatn Bold 13" --color "#0f172a" --gmt "$GMT"
  "$FA" place "ارتفاع توپوگرافی و ژرفای بستر دریا (متر)" \
    --anchor BC --outside --justify TC --offset 0c/1.75c \
    --font "Vazirmatn Regular 9.5" --color "#0f172a" --gmt "$GMT"
  "$FA" place "تهران" --lon 51.25 --lat 35.12 \
    --font "Vazirmatn Bold 9.5" --color "#991b1b" --halo-color white --halo-width 2.6 --gmt "$GMT"
"$GMT" end
```

## توضیح گام‌به‌گام گزینه‌های کلیدی

- `-R43.5/64.0/24.5/40.5`: محدوده جغرافیایی فلات ایران از ۴۳٫۵° تا ۶۴° شرقی و ۲۴٫۵° تا ۴۰٫۵° شمالی (همچنین می‌توانید از کد ایزوی `-RIR+R1` استفاده کنید).
- `-JM16c`: تصویر مرکاتور به عرض ۱۶ سانتی‌متر.
- `-Coleron`: پالت رنگی علمی فابیو کرامر که در تراز صفر (سطح دریا) بین طیف آبی دریا و طیف سبز–قهوه‌ای خشکی تغییر پیوسته ایجاد می‌کند.
- `-I+d`: محاسبه خودکار گرادیان جهت‌دار (Hillshade) برای برجسته‌سازی رشته‌کوه‌های زاگرس، البرز و کپه‌داغ.
- `-Bxa4f2 -Bya4f2 -BWSne`: درج اعداد هر ۴ درجه، تیک فرعی هر ۲ درجه و نمایش اعداد صرفاً در محورهای غربی و جنوبی (`W` و `S`).
