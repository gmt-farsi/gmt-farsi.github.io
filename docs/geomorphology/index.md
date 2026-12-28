# ژئومورفولوژی و تحلیل‌های محیطی ایران

مثال زیر یک بازپیاده‌سازی علمی از تحلیل شیب توپوگرافی (`grdgradient` + `grdmath`) روی داده‌های **۱۵ ثانیه قوسی (~۴۵۰ متر) SRTM15** برای **البرز مرکزی، تهران، قله دماوند و ساحل دریای خزر** است.

<figure class="gmt-figure">
  <img src="../assets/figures/fig12_alborz_slope_geomorphology.png" alt="نقشه شیب توپوگرافی البرز مرکزی و قله دماوند">
  <figcaption><strong>شکل ۱۲:</strong> نقشه زاویه شیب توپوگرافی البرز مرکزی و قله دماوند (SRTM15 تفکیک‌پذیری ۱۵ ثانیه قوسی، پالت ادراکی Crameri <code>lajolla</code>) — تفکیک واضح دشت هموار تهران و جلگه مازندران (شیب نزدیک به صفر) از دره‌های عمیق و جبهه کوهستانی پرشیب البرز (&gt; ۳۰°).</figcaption>
</figure>

## مفهوم فیزیکی و اسکریپت (`examples/geomorphology/12_alborz_slope_geomorphology.sh`)

گزینه `-fg` در `gmt grdgradient` به GMT اعلام می‌کند که مختصات ورودی جغرافیایی (درجه طول و عرض روی بیضوی WGS84) هستند تا مشتقات مکانی $\partial z/\partial x$ و $\partial z/\partial y$ به‌طور دقیق بر حسب متر/متر محاسبه شوند، و سپس با عملگر `ATAND` زاویه شیب بر حسب درجه استخراج می‌شود:

$$\theta_{\text{slope}} = \arctan\left(\sqrt{\left(\frac{\partial z}{\partial x}\right)^2 + \left(\frac{\partial z}{\partial y}\right)^2}\right) \times \frac{180^\circ}{\pi}$$

```bash
gmt grdcut @earth_relief_15s -R49.5/54.5/35.0/37.3 -Galborz_dem.nc
gmt grdgradient alborz_dem.nc -D -Sgrad.nc -fg
gmt grdmath grad.nc ATAND = alborz_slope.nc
```
