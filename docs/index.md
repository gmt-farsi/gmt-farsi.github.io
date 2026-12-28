# جی‌ام‌تی فارسی (GMT-Farsi) — اطلس دیجیتال علوم زمین و اطلس تاریخی ایران

**GMT-Farsi** یک پلتفرم متن‌باز، علمی و فارسی‌محور برای آموزش **ابزارهای نقشه‌نگاری عمومی (Generic Mapping Tools — GMT 6)** و **PyGMT**، همراه با **اطلس دیجیتال علوم زمین ایران و غرب آسیا** و **اطلس تاریخی ایران** است.

!!! info "پروژه مستقل جامعه‌محور و اصول بازتولیدپذیری"
    **GMT-Farsi** یک پروژه علمی مستقل است و وابستگی رسمی به تیم مرکزی GMT ندارد. تمامی نقشه‌های این اطلس به‌طور مستقل از **داده‌های عددی واقعی و معتبر** (GEM Active Faults، USGS ComCat، Global CMT، UNR MIDAS GNSS، SRTM15، Sandwell/Smith Gravity و Cliopatria Historical GIS) با **GMT 6.8.0** تولید، اجرا و به صورت چشمی اعتبارسنجی شده‌اند. هیچ داده، مرز تاریخی، نرخ لغزش یا عدم‌قطعیتی جعل یا استنباط نشده است.

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="downloads/">⬇️ دانلود مستقیم تمام اسکریپت‌ها و مثال‌ها (.sh / .py)</a>
  <a class="dl-btn" href="assets/scripts/gmt_persian.py" download="gmt_persian.py">✍️ دانلود ابزار نگارش فارسی (gmt_persian.py)</a>
  <a class="dl-btn" href="gallery/">🗺️ مشاهده گالری کامل نقشه‌ها</a>
</div>

---

## بخش‌های اصلی پلتفرم

<div class="atlas-grid">
  <div class="atlas-card">
    <a href="tectonics/iran-active-faults/"><img src="assets/figures/fig02_iran_active_faults_gem.png" alt="اطلس گسل‌های فعال ایران"></a>
    <div class="atlas-card-body">
      <span class="atlas-badge">زمین‌ساخت فعال</span>
      <h3><a href="tectonics/iran-active-faults/">اطلس گسل‌های فعال ایران (GEM)</a></h3>
      <p>۷۲۶ قطعه گسل مستند در ایران و غرب آسیا (CC-BY-SA-4.0) همراه با استاندارد نمادهای FGDC/USGS و نمای سه‌بعدی زاگرس.</p>
    </div>
  </div>

  <div class="atlas-card">
    <a href="tectonics/zagros-3d-faults/"><img src="assets/figures/fig04_zagros_3d_terrain_faults.png" alt="نمای سه‌بعدی توپوگرافی و گسل‌های زاگرس"></a>
    <div class="atlas-card-body">
      <span class="atlas-badge">نقشه‌نگاری سه‌بعدی</span>
      <h3><a href="tectonics/zagros-3d-faults/">نمای سه‌بعدی زاگرس و گسل‌های GEM</a></h3>
      <p>بازپیاده‌سازی علمی با <code>grdview</code>، <code>grdtrack</code> و <code>plot3d</code> روی DEM یک دقیقه قوسی SRTM15.</p>
    </div>
  </div>

  <div class="atlas-card">
    <a href="seismology/iran-seismicity/"><img src="assets/figures/fig05_iran_seismicity_usgs.png" alt="اطلس لرزه‌خیزی ایران"></a>
    <div class="atlas-card-body">
      <span class="atlas-badge">لرزه‌شناسی</span>
      <h3><a href="seismology/iran-seismicity/">اطلس لرزه‌خیزی و سازوکار کانونی ایران</a></h3>
      <p>۹٬۲۷۰ زمین‌لرزه دستگاهی (۱۹۷۰–۲۰۲۶)، ۱۲۱ سازوکار کانونی (Mw≥5.5) و مطالعه موردی سرپل ذهاب ۱۳۹۶.</p>
    </div>
  </div>

  <div class="atlas-card">
    <a href="geodesy/iran-gnss-velocities/"><img src="assets/figures/fig06_iran_gnss_velocities_unr.png" alt="میدان سرعت GNSS ایران و غرب آسیا"></a>
    <div class="atlas-card-body">
      <span class="atlas-badge">ژئودزی و GNSS</span>
      <h3><a href="geodesy/iran-gnss-velocities/">میدان سرعت GNSS و تانسور نرخ کرنش</a></h3>
      <p>۱۴۲ ایستگاه پیوسته UNR MIDAS (چارچوب ثابت اوراسیا)، بیضی اطمینان ۹۵٪، قطب اویلر مستقل و نرخ کرنش پوسته.</p>
    </div>
  </div>

  <div class="atlas-card">
    <a href="geodynamics/gravity-makran/"><img src="assets/figures/fig10_gravity_makran_profile.png" alt="آنومالی گرانی و نیمرخ مکران"></a>
    <div class="atlas-card-body">
      <span class="atlas-badge">ژئودینامیک و ژئوفیزیک</span>
      <h3><a href="geodynamics/gravity-makran/">گرانی هوای آزاد و فرورانش مکران</a></h3>
      <p>آنومالی گرانی ماهواره‌ای (Sandwell &amp; Smith) و نیمرخ دوتایی توپوگرافی–گرانی در طول ۶۰ درجه شرقی.</p>
    </div>
  </div>

  <div class="atlas-card">
    <a href="historical/persian-empires/"><img src="assets/figures/hist_achaemenid_500bce.png" alt="اطلس تاریخی ایران — هخامنشیان"></a>
    <div class="atlas-card-body">
      <span class="atlas-badge">اطلس تاریخی ایران</span>
      <h3><a href="historical/persian-empires/">اطلس GIS تاریخی (Cliopatria)</a></h3>
      <p>بازسازی مستند قلمروهای هخامنشی، اشکانی، ساسانی و سلجوقی (Apache-2.0) با نمایش صریح عدم‌قطعیت مرزی و انیمیشن.</p>
    </div>
  </div>
</div>

---

## محیط اجرایی اعتبارسنجی‌شده (نسخه انتشار نخست)

| مؤلفه | نسخه / وضعیت واقعی |
| :--- | :--- |
| **GMT (Generic Mapping Tools)** | `6.8.0_1279fa3_2026.12.27` (۶۴ بیتی، OpenMP روی ۴۸ هسته) |
| **PyGMT** | `v0.16.0` متصل به `libgmt.so.6.8.0` |
| **موتور نگارش برداری فارسی** | `Pango 1.52.1` + `HarfBuzz 8.3` + `Cairo 1.18.0` (`scripts/gmt_persian.py`) |
| **فونت‌های آزاد فارسی** | `Vazirmatn v33.003`، `Estedad v8.5`، `Shabnam`، `Sahel`، `Samim`، `Gandom`، `Noto Arabic` |
| **پالت‌های رنگی علمی** | طیف‌های ادراکی سازگار با کوررنگی فابیو کرامر (`oleron`، `vik`، `batlow`، `lajolla`، `roma`) |
| **تعداد نقشه‌های تولید و بررسی چشمی‌شده** | ۱۵ نقشه علمی و تاریخی مستقل + ۱ انیمیشن تاریخی مستند |
| **فهرست ممیزی مثال‌های مرجع** | ۱۶۲ مثال بررسی‌شده در `research/SOURCE_EXAMPLE_INVENTORY.csv` |

---

## مسیر سریع شروع

1. **[نصب و تنظیم GMT 6.8 و PyGMT](getting-started/installation.md)** — آماده‌سازی محیط لینوکس، Conda و اتصال به کتابخانه `libgmt`.
2. **[نگارش و فونت‌های فارسی در GMT](getting-started/persian-typography.md)** — حل کامل مشکل راست‌به‌چپ، چسبندگی حروف و نیم‌فاصله با خروجی برداری خالص EPS/PDF.
3. **[گالری نقشه‌های اعتبارسنجی‌شده](gallery/index.md)** و **[بانک داده‌های علوم زمین ایران](datasets/index.md)** — دسترسی به تمام اسکریپت‌ها، شناسنامه داده‌ها و مجوزها.
4. **[ابزارهای تعاملی GMT](tools/index.md)** — تولیدگر دستور GMT ایران، ماشین‌حساب مقیاس GNSS و اسلایدر خط زمانی تاریخی.
