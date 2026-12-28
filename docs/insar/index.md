# تداخل‌سنجی راداری (InSAR) و تلفیق با مشاهدات GNSS

تداخل‌سنجی راداری با روزنه مصنوعی (**InSAR**) امکان نقشه‌برداری پیوسته مکانی از تغییرشکل سطح زمین (هم‌لرزه‌ای، پس‌لرزه‌ای، بین‌لرزه‌ای، فرونشست دشت‌های ایران و زمین‌لغزش‌ها) را در مقیاس ده‌ها متر فراهم می‌کند.

## ۱. کمبود رتبه (Rank Deficiency) در تجزیه سه‌بعدی از دو مسیر LOS

مشاهده تداخل‌سنجی در هر پیکسل، تصویر بردار جابه‌جایی سه‌بعدی $\mathbf{u} = [u_E, u_N, u_U]^T$ روی بردار یکه راستای دید ماهواره (Line-of-Sight) است:

$$d_{\text{LOS}} = \hat{\mathbf{s}} \cdot \mathbf{u} = s_E u_E + s_N u_N + s_U u_U$$

!!! danger "محدودیت بنیادی تجزیه سه‌بعدی (Rank Deficiency)"
    به دلیل مدار شبه‌قطبی ماهواره‌های راداری (مانند Sentinel-1)، تنها دو هندسه مستقل **صعودی (Ascending)** و **نزولی (Descending)** در دسترس است ($2$ معادله برای $3$ مجهول $u_E, u_N, u_U$) و علاوه بر آن حساسیت به مؤلفه شمالی ($|s_N| \approx 0.08\text{–}0.12$) بسیار ناچیز است. بنابراین بازیابی یکتای میدان سه‌بعدی صرفاً از دو مسیر LOS از نظر ریاضی **ناممکن (Rank-deficient)** است و نیازمند یکی از موارد زیر می‌باشد:
    - فرض $u_N \approx 0$ برای برآورد شبه‌شرقی و قائم (Quasi-East / Quasi-Up) با ذکر صریح خطای نشت مؤلفه شمالی؛
    - تلفیق با **میدان سرعت GNSS** (مانند میدان سرعت ملی InSAR–GNSS ایران در Elliott et al., 2024 — DOI: `10.1029/2024GL108440`)؛
    - افزودن مشاهدات **آزیموت (MAI / Burst Overlap Interferometry / Pixel Offset Tracking)** یا قیدهای فیزیکی حرکت سطحی.

## ۲. استاندارد رسم محصولات MintPy / LiCSBAS / GMTSAR در GMT 6.8

- برای تداخل‌نگاشت‌های بسته‌شده (Wrapped Interferograms): استفاده از طیف حلقه‌ای ادراکی `romaO` یا `twilight` (`-T-3.14159/3.14159`).
- برای نقشه‌های سرعت LOS: استفاده از طیف واگرای متقارن `vik` (مرکز سفید در صفر) روی سایه‌زنی DEM (`-Ihillshade.grd -Q`).
- برای تلفیق با GNSS: تصویر کردن بردارهای افقی/قائم GNSS در چارچوب مرجع یکسان به راستای LOS با $\hat{\mathbf{s}} \cdot \mathbf{v}_{\text{GNSS}}$ و رسم باقیمانده‌ها و عدم‌قطعیت‌ها.

```bash
# الگوی استاندارد رسم سرعت LOS تداخل‌سنجی روی سایه‌زنی DEM همراه با گسل‌های GEM
gmt begin iran_insar_los png,pdf E300
  gmt makecpt -Cvik -T-25/25/1 -Z -H > vel_los.cpt
  gmt grdimage vel_los.nc -R43.9/47.3/36.5/39.2 -JM14c -Cvel_los.cpt -Ihillshade.grd -Q -Baf -BWSne
  gmt coast -Df -S#bae6fd -W0.4p,#0369a1
  gmt plot iran_gem_dextral.gmt -W1.2p,#0f172a
  gmt colorbar -DJBC+w11c/0.35c+o0c/0.8c+h+e -Cvel_los.cpt -Bxa5f2.5
  scripts/gmt_persian.py place "سرعت تغییرشکل سطح زمین در راستای دید ماهواره (mm/yr)" \
    --anchor BC --outside --justify TC --offset 0c/1.65c --font "Vazirmatn Regular 9.5"
gmt end
```
