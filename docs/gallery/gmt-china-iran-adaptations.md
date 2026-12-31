# گالری اقتباس‌های علمی ایران با الهام از گالری GMT-China (مثال‌های ۲۶ تا ۳۱)

مستندات جامعه چینی GMT (`docs.gmt-china.org/latest/gallery/`) یکی از غنی‌ترین نمونه‌های سازمان‌دهی بصری برای آموزش نقشه‌نگاری ژئوفیزیکی است. از آنجا که مستندات GMT-China تحت مجوز غیرتجاری (`CC-BY-NC-4.0`) منتشر شده است، در **GMT-Farsi** هیچ کد یا متنی از آن کپی نشده؛ بلکه مفاهیم علمی و کارتوگرافی شاخص آن به‌صورت **کاملاً مستقل (Clean-room)** با **داده‌های واقعی ایران**، **تایپوگرافی خالص فارسی** و مجوز باز **MIT / CC-BY-4.0** طراحی و اجرا شده‌اند.

---

## شکل ۲۶: آنومالی مغناطیسی پوسته ایران (WDMAM) تلفیق‌شده با سایه‌روشن توپوگرافی

با استفاده از شبکه مغناطیسی پیوسته جهانی **WDMAM v2.2** (`@earth_wdmam_03m`) و تلفیق شدت نورپردازی توپوگرافی (`grdgradient -Nt0.55`)، ساختارهای مغناطیسی کلان ایران با وضوح چشمگیری آشکار می‌شوند: **کمان ماگمایی ارومیه–دختر**، **آمیزه‌های افیولیتی سبزوار و زون جوش‌خورده سیستان**، **پی‌سنگ مغناطیسی حوضه جنوبی خزر** و در مقابل، **پهنه کم‌مغناطیس رسوبات ضخیم کمربند چین‌خورده زاگرس**.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig26_iran_emag2_magnetic_anomaly.png" alt="آنومالی مغناطیسی پوسته ایران تلفیق‌شده با سایه‌روشن توپوگرافی">
  <figcaption><strong>شکل ۲۶:</strong> نقشه آنومالی مغناطیسی کل پوسته ایران از مدل WDMAM v2.2 (<code>@earth_wdmam_03m</code>، بر حسب نانوتسلا) مدوله‌شده با سایه‌روشن توپوگرافی SRTM15+.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/26_iran_emag2_magnetic_anomaly.sh" download>⬇️ دانلود اسکریپت (26_iran_emag2_magnetic_anomaly.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig26_iran_emag2_magnetic_anomaly.png" download>🖼️ دانلود تصویر PNG</a>
</div>

---

## شکل ۲۷: نمودار دومحوره بزرگا–زمان (M–T) و نرخ سالانه زمین‌لرزه‌های ایران (۱۹۷۰–۲۰۲۶)

ترکیب دو تکنیک پرکاربرد لرزه‌شناسی در GMT: رسم **محور عمودی دوگانه** (ستون‌های خاکستری تعداد سالانه زمین‌لرزه‌های `M ≥ 4.0` روی محور راست و ساقه‌های آبی‌رنگ بزرگا–زمان روی محور چپ) بر پایه **۹٬۲۷۰ زمین‌لرزه واقعی کاتالوگ USGS** در ایران طی ۵۶ سال اخیر، همراه با نمایش زمین‌لرزه‌های تاریخی مخرب طبس (۱۹۷۸)، منجیل–رودبار (۱۹۹۰)، قاین–زیرکوه (۱۹۹۷)، بم (۲۰۰۳)، سراوان (۲۰۱۳) و سرپل ذهاب (۲۰۱۷).

<figure class="gmt-figure">
  <img src="../../assets/figures/fig27_iran_earthquake_mt_diagram.png" alt="نمودار دومحوره بزرگا–زمان زمین‌لرزه‌های ایران">
  <figcaption><strong>شکل ۲۷:</strong> نمودار دومحوره بزرگا–زمان (ساقه‌ها و دایره‌های مقیاس‌بندی‌شده) و فراوانی سالانه زمین‌لرزه‌های ایران از ۱۹۷۰ تا ۲۰۲۶ از کاتالوگ USGS ComCat.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/27_iran_earthquake_mt_diagram.sh" download>⬇️ دانلود اسکریپت (27_iran_earthquake_mt_diagram.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig27_iran_earthquake_mt_diagram.png" download>🖼️ دانلود تصویر PNG</a>
</div>

---

## شکل ۲۸: نمودار گلسرخی (`gmt rose`) امتداد گسل‌های فعال ایران در سه ایالت زمین‌ساختی

با وزن‌دهی هر پاره گسل بر اساس طول ژئودتیک واقعی آن (کیلومتر) از پایگاه گسل‌های فعال **GEM** و فراخوانی ماژول `gmt rose -Sn2.15c -A15 -Zu`، تفاوت بنیادین رژیم زمین‌ساختی سه ایالت ساختاری ایران به‌صورت کمی آشکار می‌شود:
- **زاگرس**: تمرکز شدید در راستای شمال‌غرب–جنوب‌شرق (~۱۲۵°–۳۰۵°) عمود بر بردار همگرایی عربستان–اوراسیا؛
- **البرز و کپه‌داغ**: توزیع دوگانه شرقی–غربی و شمال‌غرب–جنوب‌شرق متناظر با انحنای کمان البرز پیرامون حوضه جنوبی خزر؛
- **شرق ایران و بلوک لوت**: روند غالب شمالی–جنوبی گسل‌های امتدادلغز راست‌بر (نهبندان، نایبند و زون سیستان).

<figure class="gmt-figure">
  <img src="../../assets/figures/fig28_iran_fault_azimuth_rose.png" alt="نمودار گلسرخی امتداد گسل‌های فعال ایران">
  <figcaption><strong>شکل ۲۸:</strong> مقایسه نمودارهای گلسرخی طول‌وزن‌دار امتداد گسل‌های فعال در زاگرس، البرز–کپه‌داغ و شرق ایران با ماژول <code>gmt rose</code>.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/28_iran_fault_azimuth_rose.sh" download>⬇️ دانلود اسکریپت (28_iran_fault_azimuth_rose.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig28_iran_fault_azimuth_rose.png" download>🖼️ دانلود تصویر PNG</a>
</div>

---

## شکل ۲۹: نقشه مرز ۳۱ استان ایران و کشورهای همسایه (حل کمبود استان‌های ایران در DCW)

در پایگاه پیش‌فرض `DCW` نرم‌افزار GMT، مرز استان‌های داخلی برای برخی کشورها (مانند چین و آمریکا) وجود دارد اما برای ایران (`IR`) تنها مرز ملی تعریف شده است. برای رفع این نیاز اساسی پژوهشگران ایرانی، مرز دقیق **۳۱ استان ایران** از پایگاه مالکیت عمومی **Natural Earth 10m (`CC0`)** استخراج و به‌صورت فایل استاندارد چندبخشی GMT ([iran_provinces_ne10m.gmt](../assets/scripts/iran_provinces_ne10m.gmt)) در این پروژه عرضه شده است تا بتوانید به سادگی هر استان دلخواه را در تصویر مخروطی هم‌شکل لمبرت برجسته‌سازی کنید.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig29_iran_provinces_neighbors_dcw.png" alt="نقشه مرز ۳۱ استان ایران و کشورهای همسایه">
  <figcaption><strong>شکل ۲۹:</strong> ترسیم مرز ۳۱ استان ایران (Natural Earth 10m — مالکیت عمومی CC0) همراه با برجسته‌سازی نمونه استان‌ها و مرز کشورهای همسایه (DCW) در تصویر مخروطی هم‌شکل لمبرت (<code>-JL</code>).</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/29_iran_provinces_neighbors_dcw.sh" download>⬇️ دانلود اسکریپت (29_iran_provinces_neighbors_dcw.sh)</a>
  <a class="dl-btn" href="../../assets/scripts/iran_provinces_ne10m.gmt" download>🗺️ دانلود فایل مرز ۳۱ استان ایران (iran_provinces_ne10m.gmt)</a>
  <a class="dl-btn" href="../../assets/figures/fig29_iran_provinces_neighbors_dcw.png" download>🖼️ دانلود تصویر PNG</a>
</div>

---

## شکل ۳۰: ژرفاسنجی خلیج فارس و مکران همراه با حریم‌های فاصله‌ای سواحل جنوبی ایران

محاسبه دقیق فاصله کروی روی سطح زمین از خط ساحلی جنوب ایران در محیط دریایی با عملگر ژئودتیک `gmt grdmath -fg LDIST` و ترکیب آن با ماسک دریا (`grdlandmask`) و خطوط تراز ژرفاسنجی (`grdcontour -A`). این نقشه تفاوت چشمگیر **فلات‌قاره کم‌عمق خلیج فارس** (ژرفای کمتر از ۱۰۰ متر در سراسر حوضه) با **منشور برافزایشی و گودال فرورانش مکران** (فرورفتن بستر دریا تا بیش از ۳٬۳۰۰ متر در فاصله کمتر از ۱۵۰ کیلومتر از ساحل چابهار) را نشان می‌دهد.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig30_persian_gulf_makran_coast_buffer.png" alt="ژرفاسنجی خلیج فارس و مکران و حریم‌های فاصله‌ای ساحل">
  <figcaption><strong>شکل ۳۰:</strong> ژرفاسنجی خلیج فارس، تنگه هرمز و دریای عمان (<code>@earth_relief_02m</code>) به همراه خطوط حریم فاصله‌ای ۵۰، ۱۰۰ و ۱۵۰ کیلومتری از سواحل جنوبی ایران با عملگر کروی <code>grdmath -fg LDIST</code>.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/30_persian_gulf_makran_coast_buffer.sh" download>⬇️ دانلود اسکریپت (30_persian_gulf_makran_coast_buffer.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig30_persian_gulf_makran_coast_buffer.png" download>🖼️ دانلود تصویر PNG</a>
</div>

---

## شکل ۳۱: مدل سه‌بعدی صفحه گسلش محدود و پس‌لرزه‌های زمین‌لرزه ۱۳۹۶ سرپل ذهاب (`plot3d`)

در پژوهش‌های ژئودزی زمین‌لرزه (InSAR و وارون‌سازی موج حجمی)، نمایش سه‌بعدی توزیع لغزش روی صفحه گسل در کنار ابر پس‌لرزه‌ها اهمیت زیادی دارد. در این اسکریپت، یک صفحه راندگی کم‌شیب پی‌سنگی (امتداد ۳۵۱ درجه، شیب ۱۶ درجه به سوی شرق–شمال‌شرق در عمق ۹ تا ۲۲ کیلومتری، مطابق هندسه منتشرشده زمین‌لرزه ۱۲ نوامبر ۲۰۱۷ سرپل ذهاب) به ۶۰ زیرصفحه چهارضلعی سه‌بعدی گسسته‌سازی شده و با `gmt plot3d -C -L` در کنار کانون سه‌بعدی رویدادهای واقعی توالی ۲۰۱۷ USGS ترسیم شده است.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig31_sarpol_3d_finite_fault_slip.png" alt="مدل سه‌بعدی صفحه گسلش زمین‌لرزه سرپل ذهاب">
  <figcaption><strong>شکل ۳۱:</strong> نمایش پرسپکتیو سه‌بعدی (<code>gmt plot3d -p212/28</code>) صفحه گسلش کم‌شیب و توزیع لغزش هم‌لرزه‌ای زمین‌لرزه ۱۳۹۶ سرپل ذهاب در کنار کانون سه‌بعدی پس‌لرزه‌های کاتالوگ USGS.</figcaption>
</figure>

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../../assets/scripts/31_sarpol_3d_finite_fault_slip.sh" download>⬇️ دانلود اسکریپت (31_sarpol_3d_finite_fault_slip.sh)</a>
  <a class="dl-btn" href="../../assets/figures/fig31_sarpol_3d_finite_fault_slip.png" download>🖼️ دانلود تصویر PNG</a>
</div>
