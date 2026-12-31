# خط زمانی تعاملی و انیمیشن‌های علمی–تاریخی

## ۱. نمونه اولیه خط زمانی تعاملی اطلس تاریخی ایران

با جابه‌جایی لغزنده زیر می‌توانید میان چهار برش زمانی مستند استخراج‌شده از پایگاه **Cliopatria v1.1 (`Apache-2.0`)** حرکت کنید (هیچ برش سالانه جعلی بین دوره‌ها درون‌یابی نشده است):

<div class="gmt-tool-card">
  <div class="gmt-tool-row">
    <label>
      انتخاب برش زمانی مستند (۵۰۰ پیش از میلاد تا ۱۰۹۴ میلادی):
      <input id="hist-slider" type="range" min="0" max="3" step="1" value="0" />
    </label>
  </div>
  <h3 id="hist-slice-title" style="margin-top:0.25rem;"></h3>
  <p id="hist-slice-meta" style="font-size:0.86rem;"></p>
  <div class="gmt-figure" style="margin:0.75rem 0 0;">
    <img id="hist-slice-img" src="../assets/figures/hist_achaemenid_500bce.png" alt="برش زمانی تاریخی ایران" />
  </div>
</div>

## ۲. انیمیشن بهینه‌شده وب (GIF از برش‌های مستند تاریخی)

<figure class="gmt-figure">
  <img src="../assets/animations/iran_historical_empires_cliopatria.gif" alt="انیمیشن برش‌های تاریخی ایران از هخامنشی تا سلجوقی">
  <figcaption><strong>انیمیشن ۱:</strong> توالی چهار برش مستند تاریخی ایران در Cliopatria v1.1 (۵۰۰ پ.م. هخامنشی ← ۹۱ پ.م. اشکانی ← ۵۴۶ م. ساسانی ← ۱۰۹۴ م. سلجوقی؛ زمان نمایش هر برش ۲٫۴ ثانیه، بدون درون‌یابی ساختگی مرزها).</figcaption>
</figure>

## ۳. پویانمایی چرخش ۳۶۰ درجه کره زمین با برجسته‌سازی ایران (کارگاه AGU 2024 — درس ۶)

<figure class="gmt-figure">
  <img src="../assets/animations/anim02_spinning_iran_globe.gif" alt="پویانمایی چرخش کره زمین با برجسته‌سازی ایران">
  <figcaption><strong>انیمیشن ۲:</strong> پویانمایی ۳۶ فریمی چرخش کره زمین در سیستم تصویر ارتوگرافیک (<code>-JG${lon}/28/9.5c</code>) با برجسته‌سازی مرز سیاسی ایران و توپوگرافی جهانی؛ اسکریپت کامل در <a href="../tutorials/agu24-workshop/">درس ۶ کارگاه AGU 2024</a> و <a href="../assets/scripts/25_agu24_tut06_spinning_earth_iran.sh" download>دانلود مستقیم اسکریپت ۲۵</a> در دسترس است.</figcaption>
</figure>

## ۴. ساخت انیمیشن‌های علمی لرزه‌خیزی با `gmt movie` و `gmt events`

برای تولید انیمیشن ویدئویی تکامل کاتالوگ زمین‌لرزه‌های ایران (`MP4` / `WebM`) با استفاده از پردازش موازی روی تمامی هسته‌های پردازنده:

```bash
# نیازمند نصب FFmpeg برای خروجی MP4 (در محیط سرور فعلی FFmpeg نصب نیست؛ از خروجی PNG/GIF استفاده شده است)
gmt movie main_eq_frame.sh -Niran_seismicity_1970_2026 -T1970/2026/1 -C16cx12cx150 -Fmp4 -Z
```
