# نگارش، فونت‌ها و تایپوگرافی علمی فارسی در GMT 6

نصب یک فونت فارسی روی لینوکس به تنهایی برای نمایش صحیح متون فارسی در **GMT** کافی نیست. این صفحه ریشه فنی مشکل، نحوه نصب صحیح فونت‌های آزاد فارسی و خط‌لوله برداری اعتبارسنجی‌شده (`scripts/gmt_persian.py`) را مستند می‌کند.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig00_persian_fonts_specimen.png" alt="نمونه ۸ خانواده فونت فارسی نصب‌شده">
  <figcaption>نمونه واقعی رندر ۸ خانواده فونت آزاد فارسی نصب‌شده روی سامانه با شکل‌دهی کامل HarfBuzz، نیم‌فاصله (U+200C) و متن دوزبانه فارسی–انگلیسی.</figcaption>
</figure>

---

## ۱. چرا موتور پست‌اسکریپت GMT به تنهایی فارسی را درست نمایش نمی‌دهد؟

موتور ترسیم متن کلاسیک GMT (`src/postscriptlight.c`) از جداول کدگذاری ۸ بیتی پست‌اسکریپت (`Standard+` و `ISOLatin1+`) استفاده می‌کند و فاقد قابلیت‌های زیر است:

- چیدمان راست‌به‌چپ (RTL) و متن دوزبانه (Unicode BiDi Algorithm) برای ترکیب فارسی با واحدهای علمی مانند `mm/yr` و `Sentinel-1`؛
- شکل‌دهی وابسته به موقعیت حروف (OpenType `GSUB`/`GPOS` برای اشکال اول، وسط، آخر و تنها)؛
- پشتیبانی از نیم‌فاصله (`U+200C` — مثلاً در «رشته‌کوه»، «نصب‌شده»، «میلی‌متر»).

!!! warning "تفاوت متن برداری تبدیل‌شده به منحنی (Outlined) با متن قابل جستجو و شفافیت (Transparency)"
    در خط‌لوله `scripts/gmt_persian.py`، متن فارسی ابتدا توسط **Pango + HarfBuzz** شکل‌دهی شده و سپس با `PangoCairo.layout_path()` و `ctx.fill()` به **منحنی‌های برداری خالص Bézier (EPS)** تبدیل می‌شود.
    - **تضمین ۱۰۰٪ برداری بدون رستر شدن پنهان**: از آنجا که استاندارد PostScript/EPS کانال آلفا (شفافیت بومی) ندارد، مقادیر آلفای داخلی پیش از نوشتن EPS روی پس‌زمینه ترکیب (Pre-composite) می‌شوند تا Cairo هیچ‌گاه تصویر رستری جایگزین (`% Fallback Image` با دقت ۳۰۰ نقطه بر اینچ) تولید نکند. برای ایجاد شفافیت برداری کادر یا راهنما روی نقشه، از گزینه `--transparency 12` (معادل `gmt image -t12`) استفاده کنید.
    - **محدودیت مستند**: برچسب‌های فارسی تبدیل‌شده به مسیر برداری در فایل PDF قابل انتخاب/کپی متنی (Searchable Text) نیستند؛ برای برچسب‌های انگلیسی محورها (`-B`) همچنان فونت بومی GMT حفظ می‌شود.

---

## ۲. نصب فونت‌های آزاد فارسی (TTF و WOFF2) و ثبت در GMT

تمامی ۸ خانواده فونت آزاد زیر نصب و با `fc-match` و `gmt text -L` بررسی شده‌اند:

| خانواده فونت | مجوز | کاربرد پیشنهادی در نقشه‌های علمی |
| :--- | :--- | :--- |
| **Vazirmatn (وزیرمتن)** | OFL-1.1 (آزاد) | عنوان نقشه (`Bold`)، نام عوارض جغرافیایی (`Medium` + هاله سفید)، برچسب نوار رنگ (`Regular`) |
| **Estedad (استعداد)** | OFL-1.1 (آزاد) | راهنمای نقشه (`Regular`)، زیرعنوان‌ها (`Medium`)، تیتر وب‌سایت و برندینگ (`ExtraBold`) |
| **Shabnam / Sahel / Samim / Gandom** | OFL-1.1 (آزاد) | گزینه‌های جایگزین برای پوسترها و گزارش‌های تخصصی |
| **Noto Sans / Naskh Arabic** | OFL-1.1 (آزاد) | گزارش‌های بلند و استاندارد بین‌المللی گوگل |

```bash
mkdir -p ~/.local/share/fonts/persian
cp /path/to/static/*.ttf ~/.local/share/fonts/persian/
fc-cache -fv

# بررسی شناسایی فونت‌ها در Fontconfig (در سیستم‌های HPC مراقب XDG_CONFIG_HOME باشید!)
fc-list :lang=fa family | sort -u
fc-match Vazirmatn && fc-match Estedad
```

ثبت نام‌های پست‌اسکریپت در `~/.gmt/PSL_custom_fonts.txt` (برای استفاده در `gmt text -L`):

```text
Vazirmatn-Regular   0.800  0
Vazirmatn-Bold      0.800  0
Estedad-Regular     0.655  0
Estedad-Bold        0.659  0
```

---

## ۳. استفاده از ماژول برداری `scripts/gmt_persian.py` در GMT 6

اسکریپت `scripts/gmt_persian.py` به صورت خودکار به جلسه فعال حالت مدرن GMT (`GMT_SESSION_NAME`) متصل شده و از طریق `gmt image` برچسب‌ها، عنوان‌ها، متون چرخانده‌شده با هاله سفید و راهنمای کامل نقشه (`legend`) را درج می‌کند:

```bash
gmt begin iran_label_demo png,pdf E300
  gmt coast -R43.5/64/24.5/40.5 -JM15c -Baf -G#e2e8f0 -S#bae6fd -W0.5p,#0369a1

  # عنوان بالای قاب نقشه (--outside معادل -DJ)
  scripts/gmt_persian.py place "نقشه پایه ایران — استاندارد نگارش فارسی در GMT 6.8" \
    --anchor TC --outside --justify BC --offset 0c/0.35c \
    --font "Vazirmatn Bold 12" --color "#0f172a"

  # نام جغرافیایی در مختصات طول و عرض با هاله سفید و چرخش
  scripts/gmt_persian.py place "رشته‌کوه زاگرس" --lon 49.1 --lat 33.4 --angle -42 \
    --font "Estedad Bold 9" --color "#3f2e1d" --halo-color white --halo-width 2.2
gmt end
```
