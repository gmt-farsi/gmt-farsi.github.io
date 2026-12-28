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
