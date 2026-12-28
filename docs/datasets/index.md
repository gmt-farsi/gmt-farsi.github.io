# بانک داده‌های علوم زمین و GIS تاریخی ایران

تمامی داده‌های حجیم خارج از مخزن اصلی گیت (در مسیر `/raid2-gpu2/maref/GMT-Farsi-Data/`) نگهداری می‌شوند و از طریق اسکریپت `data_acquisition/fetch_core_datasets.py` همراه با درهم‌سازی **SHA-256**، بررسی CRS و ردیابی مجوز بازتولیدپذیر هستند. فهرست ماشین‌خوان کامل در `dataset_registry/dataset_registry.json` قرار دارد.

## داده‌های دریافت، راستی‌آزمایی و پردازش‌شده (انتشار نخست)

| شناسه داده | عنوان | منبع / DOI | پوشش و حجم | مجوز | وضعیت |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `gem_global_active_faults` | پایگاه جهانی گسل‌های فعال GEM | Styron &amp; Pagani (2020) — `10.1177/8755293020944182` | ۱۲٫۳ MB (۷۲۶ قطعه در ایران/غرب آسیا) | `CC-BY-SA-4.0` | **تأییدشده ✓** |
| `pb2002_plate_boundaries` | مرز صفحات تکتونیکی جهانی | Bird (2003) — `10.1029/2001GC000252` | ۲۲۶ KB (جهانی) | `ODbL-1.0` | **تأییدشده ✓** |
| `usgs_iran_earthquakes_m4` | کاتالوگ زمین‌لرزه‌های ایران (`M≥4`, 1970–2026) | USGS ANSS ComCat — `10.5066/F7MS3QZH` | ۱٫۵۳ MB (۹٬۲۷۰ رویداد) | Public Domain | **تأییدشده ✓** |
| `usgs_sarpol_2017_sequence` | توالی سرپل ذهاب ۱۳۹۶ (`M≥2.5`, 2017–2019) | USGS ANSS ComCat — `10.5066/F7MS3QZH` | ۳۶٫۵ KB (۲۰۲ رویداد) | Public Domain | **تأییدشده ✓** |
| `usgs_gcmt_focal_mechanisms` | سازوکارهای کانونی ایران (`Mw≥5.3`) | USGS ComCat Moment-Tensor + Global CMT Quick | ۱۲۲ سازوکار (۱۲۱ با `Mw≥5.5`) | Open / Academic | **تأییدشده ✓** |
| `unr_midas_eu_velocities` | میدان سرعت پیوسته GNSS (اوراسیا-ثابت) | Blewitt et al. (2016/2018) — `10.1002/2015JB012552` | ۲٫۹ MB (۱۴۲ ایستگاه منطقه‌ای) | Open (Citation) | **تأییدشده ✓** |
| `gmt_earth_relief` | مدل ارتفاعی و ژرفاسنجی SRTM15+ v2.7 | Tozer et al. (2019) via GMT Remote Server | `15s` / `01m` / `02m` / `05m` | Open (GMT Data) | **تأییدشده ✓** |
| `gmt_earth_faa` | آنومالی گرانی هوای آزاد v33 | Sandwell &amp; Smith / IGPP via GMT Remote Server | `02m` منطقه‌ای ایران و مکران | Open (GMT Data) | **تأییدشده ✓** |
| `cliopatria_v1_1_wgs84` | قلمروهای تاریخی جهان Cliopatria v1.1 | UC Merced GIS Center / Seshat | ۲۵ MB (۵۲٬۰۴۴ عارضه، ۳۴۰۰ پ.م.–۱۴۹۷ م.) | `Apache-2.0` | **تأییدشده ✓** |

## داده‌های مسدود یا نیازمند گام بعدی (ثبت شفاف)

- **Global CMT full archive (`jan76_2020.ndk`)**: سرور LDEO کلمبیا در زمان اجرای خودکار خطای ۴۰۴/تایم‌اوت برگرداند؛ با محصولات تانسور گشتاور رسمی **USGS ComCat (`Mww`/`Mwc`)** و `qcmt.ndk` (۱۲۲ سازوکار واقعی) جایگزین مستند شد.
- **Montpellier Shear-Wave Splitting DB**: پورتال وب در زمان اجرا تایم‌اوت داد (در `research/PAPER_DATA_AVAILABILITY.csv` ثبت شد).
- **مرزهای تاریخی پس از ۱۴۹۷ میلادی (صفویه تا معاصر)**: نسخه Cliopatria v1.1 تا سال ۱۴۹۷ میلادی را پوشش می‌دهد؛ برای دوره‌های پس از ۱۵۰۰ نیاز به منبع GIS باز تکمیلی است.
