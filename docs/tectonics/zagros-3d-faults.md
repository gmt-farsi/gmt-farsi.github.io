# نقشه سه‌بعدی توپوگرافی و گسل‌های فعال کمربند زاگرس

این آموزش مفهوم بصری‌سازی سه‌بعدی توپوگرافی و گسل‌ها (الهام‌گرفته از ایده مثال‌های سه‌بعدی `grdview` در جامعه GMT، با کدنویسی کاملاً مستقل Clean-room و داده‌های واقعی ایران) را با استفاده از ماژول‌های `grdcut`، `grdtrack`، `grdview` و `plot3d` روی کمربند رانده–چین‌خورده **زاگرس** پیاده‌سازی می‌کند.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig04_zagros_3d_terrain_faults.png" alt="نمای سه‌بعدی توپوگرافی و گسل‌های فعال زاگرس">
  <figcaption><strong>شکل ۴:</strong> نمای پرسپکتیو سه‌بعدی کمربند زاگرس (۴۵° تا ۵۴٫۵° شرقی، ۲۸° تا ۳۵٫۵° شمالی؛ زاویه دید ۱۵۲° و ارتفاع ۲۸°) روی DEM یک دقیقه قوسی SRTM15 همراه با ۸۲ قطعه گسل راندگی و ۳۲ قطعه گسل امتدادلغز راست‌بر پایگاه GEM که با <code>grdtrack</code> روی سطح توپوگرافی خوابانده شده‌اند.</figcaption>
</figure>

## مراحل فنی و اسکریپت (`examples/faults/04_zagros_3d_terrain_faults.sh`)

1. **برش شبکه ارتفاعی** با `gmt grdcut @earth_relief_01m -R45.0/54.5/28.0/35.5 -Gzagros_dem.nc`.
2. **نمونه‌برداری ارتفاع در طول گسل‌ها** با `gmt grdtrack` و افزودن جابه‌جایی عمودی جزئی (`+45 m`) تا خطوط گسل درون مثلث‌های سطح سه‌بعدی پنهان نشوند.
3. **رسم سطح سه‌بعدی** با `gmt grdview -Qs` (سایه‌زنی پیوسته) و `-N-500+g#cbd5e1` (پایه برش‌خورده سه‌بعدی).
4. **رسم خطوط گسلی سه‌بعدی** با `gmt plot3d` با همان زاویه دید `-p152/28`.

```bash
gmt grdcut @earth_relief_01m -R45.0/54.5/28.0/35.5 -Gzagros_dem.nc
gmt grdtrack zagros_gem_reverse_thrust_unoriented.gmt -Gzagros_dem.nc -sa \
  | awk '/^>/{print; next} NF>=3{print $1, $2, $3+45}' > zagros_rev_3d.txt

gmt begin fig04_zagros_3d_terrain_faults png,pdf E300
  gmt makecpt -Coleron -T-1000/4500/250 -Z -H > zagros_oleron.cpt
  gmt grdview zagros_dem.nc -R45.0/54.5/28.0/35.5/-500/4600 -JM14c -JZ2.6c \
    -Czagros_oleron.cpt -Qs -I+a315+nt0.8 -N-500+g#cbd5e1 -Wf0.5p,#475569 \
    -Bxa2f1 -Bya2f1 -Bza2000f1000+l"Elevation (m)" -BWSneZ -p152/28
  gmt plot3d zagros_rev_3d.txt -R45.0/54.5/28.0/35.5/-500/4600 -JM14c -JZ2.6c -W1.2p,#dc2626 -p152/28
gmt end
```
