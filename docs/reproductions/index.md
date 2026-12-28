# بازتولید مستقل شکل‌های مقالات علمی

در **GMT-Farsi** هر پروژه بازتولید به‌طور شفاف در یکی از رده‌های زیر طبقه‌بندی می‌شود و هیچ‌گاه یک اقتباس بصری یا تحلیل مستقل به عنوان «بازتولید عددی دقیق» (Exact numerical reproduction) معرفی نمی‌شود:

| عنوان شکل در GMT-Farsi | مقاله / منبع مرجع | رده علمی واقعی | وضعیت |
| :--- | :--- | :--- | :--- |
| [شکل ۶: میدان سرعت GNSS و قطب اویلر عربستان](../geodesy/iran-gnss-velocities.md) | Blewitt et al. (2016/2018) UNR MIDAS؛ مقایسه مفهومی با Vernant et al. (2004) و Khorrami et al. (2019) | **Independent scientific reanalysis** (تحلیل مجدد مستقل از داده‌های باز UNR MIDAS) | اعتبارسنجی‌شده ✓ |
| [شکل ۷: تانسور نرخ کرنش افقی پوسته](../geodesy/strain-rate-tensor.md) | روش Shen et al. (1996)؛ مقایسه با Mousavi et al. / Raeesi et al. | **Independent scientific reanalysis** (محاسبه مستقل روی ۱۴۲ ایستگاه UNR) | اعتبارسنجی‌شده ✓ |
| [شکل ۲: اطلس گسل‌های فعال ایران](../tectonics/iran-active-faults.md) | Styron &amp; Pagani (2020) — GEM Global Active Faults | **Exact numerical reproduction** (استخراج مستقیم از GeoJSON رسمی GEM) | اعتبارسنجی‌شده ✓ |
| [شکل ۹: توالی زمین‌لرزه سرپل ذهاب ۱۳۹۶](../seismology/sarpol-e-zahab-2017.md) | USGS ComCat + تانسورهای گشتاور؛ مقایسه با مطالعات ۲۰۱۷–۲۰۲۰ سرپل ذهاب | **Independent scientific reanalysis** (از کاتالوگ‌های باز USGS) | اعتبارسنجی‌شده ✓ |
| [شکل ۴: نمای سه‌بعدی توپوگرافی و گسل زاگرس](../tectonics/zagros-3d-faults.md) | الهام مفهومی از بصری‌سازی سه‌بعدی `grdview` + `plot3d` | **Cartographic adaptation** (بازپیاده‌سازی Clean-room با داده‌های ایران) | اعتبارسنجی‌شده ✓ |
| میدان سرعت ملی InSAR–GNSS ایران (Elliott et al., 2024) | DOI `10.1029/2024GL108440` | ثبت‌شده در `research/FIGURE_REPRODUCTION_MATRIX.csv` | در انتظار بارگیری گرید عددی در فاز ۶ |

جزئیات کامل تمامی مقالات بررسی‌شده، DOIs راستی‌آزمایی‌شده و وضعیت دسترسی به جداول عددی در `research/FIGURE_REPRODUCTION_MATRIX.csv` و `research/PAPER_DATA_AVAILABILITY.csv` نگهداری می‌شود.
