# کارگاه جامع آموزش گام‌به‌گام GMT 6 و PyGMT (اقتباس بومی ایران از کارگاه AGU 2024)

این دوره آموزشی بر اساس سرفصل‌های رسمی **کارگاه آموزشی کنفرانس اتحادیه ژئوفیزیک آمریکا (AGU 2024 — `GenericMappingTools/agu24workshop` با مجوز باز `CC-BY-4.0`)** طراحی شده است، با این تفاوت کلیدی که تمامی ۶ درس از پایه با **محدوده‌های جغرافیایی ایران و غرب آسیا**، **داده‌های واقعی علوم زمین ایران** و **نگارش برداری یکپارچه فارسی** بازطراحی و اجرا شده‌اند.

!!! tip "هدف این دوره: یادگیری «از صفر تا نقشه علمی قابل انتشار»"
    در هر درس، هم **منطق گام‌به‌گام ساخت نقشه** (انتخاب محدوده `-R`، سیستم تصویر `-J`، جدول رنگ `makecpt`، لایه‌بندی و افزودن متون فارسی) توضیح داده شده و هم **اسکریپت کامل قابل دانلود و اجرا** در اختیار شماست.

---

## درس ۱: اولین نقشه، فلسفه لایه‌بندی و چیدمان چندپنلی (`subplot`) در ایران

در GMT و PyGMT هر نقشه مانند چیدن ورقه‌های شفاف روی یکدیگر ساخته می‌شود: ابتدا قاب و خطوط ساحلی (`coast`)، سپس شبکه ارتفاعی و سایه‌روشن (`grdimage -I+d`)، پس از آن عوارض نقطه‌ای یا خطی (`plot`) و در نهایت نوار رنگ (`colorbar`) و برچسب‌های فارسی (`gmt_persian.py`). در شکل زیر، یک بوم `2×2` با ماژول `gmt subplot` چهار مقیاس و پالت رنگی متفاوت از فلات ایران، تنگه هرمز (جزیره قشم) و البرز مرکزی (قله دماوند و حوضه جنوبی خزر) را در یک شکل واحد نمایش می‌دهد.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig20_agu24_tut01_subplots_iran.png" alt="درس ۱ کارگاه AGU 2024: لایه‌بندی و چیدمان چندپنلی ایران">
  <figcaption><strong>شکل ۲۰ (درس ۱ کارگاه AGU 2024):</strong> آموزش لایه‌بندی پایه (<code>coast</code>)، پالت‌های ادراکی (<code>oleron</code>، <code>terra</code>، <code>batlow</code>) و بزرگ‌نمایی منطقه‌ای تنگه هرمز و البرز مرکزی در چیدمان چهارپنلی <code>subplot 2x2</code>.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/20_agu24_tut01_subplots_iran.sh" download>⬇️ دانلود اسکریپت کامل درس ۱ (20_agu24_tut01_subplots_iran.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig20_agu24_tut01_subplots_iran.png" download>🖼️ دانلود تصویر PNG</a>
</div>

### مراحل ساخت این نقشه به زبان ساده
1. **برش شبکه‌های دوردست با تفکیک‌پذیری متناسب**: برای نمای کل ایران از شبکه ۲ دقیقه قوسی (`@earth_relief_02m`) و برای بزرگ‌نمایی قشم و دماوند از شبکه ۱ دقیقه قوسی (`@earth_relief_01m`) استفاده می‌کنیم تا هم جزئیات دقیق باشد و هم حجم پردازش بهینه بماند.
2. **تعریف شبکه پنل‌ها**: دستور `gmt subplot begin 2x2 -Fs7.4c/5.3c -M0.65c/1.25c` چهار قاب هم‌اندازه با فاصله افقی و عمودی مشخص می‌سازد و با `gmt subplot set row,col` بین پنل‌ها جابه‌جا می‌شویم.
3. **برجسته‌سازی کشور از پایگاه DCW**: گزینه `-EIR+g#fde68a+p0.9p,#b45309` در `gmt coast` بدون نیاز به فایل خارجی، مرز رسمی ایران را رنگ‌آمیزی می‌کند.

---

## درس ۲: اکوسیستم علمی پایتون (`pandas` و هندسه برداری گسل‌ها) در PyGMT

در درس دوم کارگاه AGU 2024 نحوه اتصال جدول‌های داده (`pandas.DataFrame`) و عوارض خطی برداری (مانند رودخانه‌ها یا گسل‌ها) به PyGMT آموزش داده می‌شود. در نسخه بومی ایران، طول ژئودتیک واقعی **۷۲۶ قطعه گسل فعال ایران** (پایگاه GEM) روی کره زمین محاسبه شده و هر گسل بر اساس طول آن رنگ‌آمیزی شده است (`pen="1.35p+z"` به همراه `-Z` در سرآیند هر قطعه) و در کنار زمین‌لرزه‌های بزرگ (`M ≥ 5.5` از کاتالوگ USGS) و هیستوگرام آماری طول گسل‌ها نمایش داده شده است.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig21_agu24_tut02_pandas_geopandas_iran.png" alt="درس ۲ کارگاه AGU 2024: تحلیل گسل‌ها و زمین‌لرزه‌های ایران با Pandas و PyGMT">
  <figcaption><strong>شکل ۲۱ (درس ۲ کارگاه AGU 2024):</strong> رنگ‌آمیزی ۷۲۶ قطعه گسل فعال ایران بر پایه طول واقعی اثر سطحی (کیلومتر) به همراه رومرکز زمین‌لرزه‌های <code>M ≥ 5.5</code> و هیستوگرام توزیع طول قطعات در PyGMT.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/21_agu24_tut02_pandas_geopandas_iran.py" download>⬇️ دانلود کد پایتون درس ۲ (21_agu24_tut02_pandas_geopandas_iran.py)</a>
  <a class="dl-btn" href="../../assets/figures/fig21_agu24_tut02_pandas_geopandas_iran.png" download>🖼️ دانلود تصویر PNG</a>
</div>

### نکات کلیدی پیاده‌سازی در PyGMT
- **رنگ‌آمیزی خطوط بر پایه ویژگی عددی**: نوشتن مقدار عددی در سرآیند هر چندخطی به شکل `> -Z<length_km>` و فراخوانی `fig.plot(..., cmap=True, pen="1.35p+z")` باعث می‌شود گسل‌های بلند ساختاری ایران (مانند گسل درونه، گسل جوان اصلی زاگرس و گسل نایبند) به‌صورت خودکار با رنگ تیره متمایز شوند.
- **ترکیب نقشه جغرافیایی و نمودار آماری**: با `fig.shift_origin(yshift="-5.4c")` یک هیستوگرام دکارتی (`fig.histogram`) دقیقاً زیر نقشه ترسیم شده است.

---

## درس ۳: پردازش شبکه‌های داده با `xarray` و تلفیق ژئوئید EGM2008 با سایه‌روشن توپوگرافی

یکی از زیباترین تکنیک‌های کارتوگرافی ژئوفیزیکی (مشترک در درس ۳ کارگاه AGU 2024 و مثال `ex003` گالری GMT-China) **مدولاسیون روشنایی یک کمیت غیرتوپوگرافی (مانند ژئوئید یا مغناطیس) با سایه‌روشن توپوگرافی** است. ایران یکی از شدیدترین شیب‌های ژئوئید قاره‌ای جهان را دارد: از **+۲۲ متر** در شمال‌غرب و قفقاز تا **−۴۸ متر** در گودال ژئوئید دریای عمان و مکران (اختلاف ۷۰ متری سطح هم‌پتانسیل گرانی!).

<figure class="gmt-figure">
  <img src="../../assets/figures/fig22_agu24_tut03_xarray_geoid_iran.png" alt="درس ۳ کارگاه AGU 2024: ژئوئید EGM2008 ایران با Xarray و سایه‌روشن توپوگرافی">
  <figcaption><strong>شکل ۲۲ (درس ۳ کارگاه AGU 2024):</strong> ارتفاع ژئوئید جهانی EGM2008 (<code>@earth_geoid_02m</code>) روی ایران که با گرادیان سایه‌روشن توپوگرافی SRTM15+ تلفیق شده و نیمرخ ۲٬۲۸۵ کیلومتری آن با <code>xarray.DataArray.interp</code> استخراج شده است.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/22_agu24_tut03_xarray_geoid_iran.sh" download>⬇️ دانلود اسکریپت درس ۳ (22_agu24_tut03_xarray_geoid_iran.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig22_agu24_tut03_xarray_geoid_iran.png" download>🖼️ دانلود تصویر PNG</a>
</div>

### مراحل کلیدی ساخت
1. برش هم‌مختصات دو شبکه `@earth_geoid_02m` و `@earth_relief_02m`.
2. محاسبه شبکه شدت نورپردازی از روی توپوگرافی با `gmt grdgradient relief_iran.nc -A315 -Nt0.65 -Ghillshade_iran.nc`.
3. تغذیه شبکه سایه‌روشن به تصویر ژئوئید با `gmt grdimage geoid_iran.nc -Ihillshade_iran.nc` و استخراج نیمرخ قطری با `xarray`.

---

## درس ۴: ژئوفیزیک و لرزه‌شناسی — خطوط تراز، توپ‌های ساحلی (`meca`) و نیمرخ عمقی زاگرس

این درس زنجیره کامل تحلیل لرزه‌زمین‌ساختی در GMT را روی **کمربند چین‌خورده و رانده زاگرس** پیاده‌سازی می‌کند: رسم خطوط تراز ارتفاعی (`grdcontour`)، گسل‌های راندگی GEM، زمین‌لرزه‌های رنگ‌آمیزی‌شده بر پایه عمق کانون، سازوکارهای کانونی واقعی (`gmt meca -Sa`) و تصویر کردن کانون زمین‌لرزه‌ها در کریدور `±60 km` روی نیمرخ عمود بر کمربند برخوردی (`gmt project -C50/27.5 -E54/32.5 -W-60/60 -Lw -Q -Fpz`).

<figure class="gmt-figure">
  <img src="../../assets/figures/fig23_agu24_tut04_geophysics_zagros_profile.png" alt="درس ۴ کارگاه AGU 2024: سازوکار کانونی و نیمرخ لرزه‌خیزی زاگرس">
  <figcaption><strong>شکل ۲۳ (درس ۴ کارگاه AGU 2024):</strong> نقشه لرزه‌زمین‌ساختی زاگرس مرکزی و جنوبی همراه با سازوکارهای کانونی (USGS/GCMT) و نیمرخ عمقی توپوگرافی و کانون زمین‌لرزه‌ها از خلیج فارس تا ایران مرکزی.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/23_agu24_tut04_geophysics_zagros_profile.sh" download>⬇️ دانلود اسکریپت درس ۴ (23_agu24_tut04_geophysics_zagros_profile.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig23_agu24_tut04_geophysics_zagros_profile.png" download>🖼️ دانلود تصویر PNG</a>
</div>

---

## درس ۵: توپوگرافی سه‌بعدی سیاره‌ای — آتشفشان المپوس مریخ در مقایسه با دماوند

درس پنجم کارگاه AGU 2024 به مجموعه داده‌های سیاره‌ای سرور GMT (مانند `@mars_relief` از ارتفاع‌سنج لیزری MOLA مدارگرد Mars Global Surveyor) و ترسیم سه‌بعدی با `grdview` اختصاص دارد. در این شکل، محدوده اصلی آتشفشان سپری **المپوس مونس (Olympus Mons)** حفظ شده است تا مقیاس شگفت‌انگیز آن (**۲۱٬۲۲۹ متر** ارتفاع نسبت به سطح مرجع مریخ — حدود **۳٫۸ برابر قله دماوند** با ۵٬۶۱۰ متر!) با دید پرسپکتیو `-p155/32` نمایش داده شود.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig24_agu24_tut05_mars_olympus_3d.png" alt="درس ۵ کارگاه AGU 2024: نمای سه‌بعدی آتشفشان المپوس مریخ">
  <figcaption><strong>شکل ۲۴ (درس ۵ کارگاه AGU 2024):</strong> رندر سه‌بعدی ۳۰۰ نقطه بر اینچ (<code>grdview -Qi300 -JZ4.2c -p155/32</code>) از آتشفشان المپوس مریخ با شبکه دوردست <code>@mars_relief_02m</code>.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/24_agu24_tut05_mars_olympus_3d.sh" download>⬇️ دانلود اسکریپت درس ۵ (24_agu24_tut05_mars_olympus_3d.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig24_agu24_tut05_mars_olympus_3d.png" download>🖼️ دانلود تصویر PNG</a>
</div>

---

## درس ۶: تصاویر ماهواره‌ای شب و روز زمین (`solar`) و پویانمایی چرخش زمین با محوریت ایران

درس پایانی کارگاه AGU 2024 نحوه ساخت تصاویر متحرک علمی و کار با شبکه‌های ماهواره‌ای `@earth_day` و `@earth_night` را آموزش می‌دهد. در اینجا دو خروجی مکمل تولید شده‌اند:

1. **ترکیب ماهواره‌ای شب و روز با مرز واقعی گرگ‌ومیش خورشیدی روی ایران**: با ماژول `gmt pssolar -Td+d2026-06-21T15:35:00 -M` چندضلعی دقیق غروب انقلاب تابستانی محاسبه شده و با `gmt clip` نیمه شب روی ایران با تصویر ماهواره‌ای نور شهرها (`@earth_night_05m`) و نیمه روز با تصویر روز ناسا (`@earth_day_05m`) ترکیب شده است.
2. **پویانمایی ۳۶ فریمی چرخش کره زمین با برجسته‌سازی ایران**: نمایش چرخش ۳۶۰ درجه‌ای زمین در تصویر ارتوگرافیک (`-JG${lon}/28/9.5c`).

<figure class="gmt-figure">
  <img src="../../assets/figures/fig25_agu24_tut06_daynight_iran.png" alt="درس ۶ کارگاه AGU 2024: تصویر ماهواره‌ای شب و روز زمین روی ایران">
  <figcaption><strong>شکل ۲۵ (درس ۶ کارگاه AGU 2024 — بخش اول):</strong> ترکیب تصاویر ماهواره‌ای روز و شب ناسا (<code>@earth_day_05m</code> و <code>@earth_night_05m</code>) در لحظه عبور خط گرگ‌ومیش غروب از روی فلات ایران با <code>gmt solar</code> و <code>gmt clip</code>.</figcaption>
</figure>

<figure class="gmt-figure">
  <img src="../../assets/animations/anim02_spinning_iran_globe.gif" alt="پویانمایی چرخش کره زمین با برجسته‌سازی ایران">
  <figcaption><strong>پویانمایی ۲ (درس ۶ کارگاه AGU 2024 — بخش دوم):</strong> پویانمایی ۳۶ فریمی چرخش کره زمین در تصویر ارتوگرافیک با برجسته‌سازی مرز ایران.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/25_agu24_tut06_spinning_earth_iran.sh" download>⬇️ دانلود اسکریپت درس ۶ و پویانمایی (25_agu24_tut06_spinning_earth_iran.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig25_agu24_tut06_daynight_iran.png" download>🖼️ دانلود تصویر شب و روز PNG</a>
  <a class="dl-btn" href="../../assets/animations/anim02_spinning_iran_globe.gif" download>🎞️ دانلود پویانمایی GIF</a>
</div>
