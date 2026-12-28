# مرجع فارسی دستورات کلیدی GMT 6

تمامی دستورات زیر در نسخه **GMT `6.8.0`** روی داده‌های ایران بررسی و تأیید شده‌اند.

| ماژول | کاربرد اصلی | مثال کاربردی در اطلس ایران |
| :--- | :--- | :--- |
| `basemap` | ترسیم قاب، درجه‌بندی، مقیاس و جهت شمال | `gmt basemap -R44/64/25/40 -JM15c -Baf -LjBL+w500k` |
| `coast` | خطوط ساحلی، دریاچه‌ها، رودخانه‌ها و مرزها (GSHHG/DCW) | `gmt coast -Dh -S#dbeafe -W1/0.5p -N1/0.8p,--` |
| `grdimage` | نمایش رسترها و شبکه‌های NetCDF/GeoTIFF با سایه‌زنی | `gmt grdimage @earth_relief_02m -Coleron -I+d` |
| `grdview` | نمایش سه‌بعدی توپوگرافی و سطوح | `gmt grdview zagros_dem.nc -JZ2.6c -Qs -p152/28` |
| `grdtrack` | نمونه‌برداری شبکه در امتداد خط/پروفیل یا گسل | `gmt grdtrack faults.gmt -Gzagros_dem.nc` |
| `grdgradient` | محاسبه شیب، جهت شیب و سایه‌زنی (Hillshade) | `gmt grdgradient alborz.nc -D -Sgrad.nc -fg` |
| `grdmath` | جبر ماتریسی و ریاضی روی شبکه‌ها (تبدیل شیب و...) | `gmt grdmath grad.nc ATAND = slope_deg.nc` |
| `grdcut` | برش محدوده محلی از شبکه‌های راه دور یا بزرگ | `gmt grdcut @earth_faa_02m -R44/65/21/41 -Gfaa.nc` |
| `plot` | ترسیم نقاط، خطوط، چندضلعی‌ها، گسل‌ها (`-Sf`) و بردارها | `gmt plot gem_rev.gmt -W1.4p,#b91c1c` |
| `plot3d` | ترسیم خطوط و نقاط سه‌بعدی روی `grdview` | `gmt plot3d zagros_rev_3d.txt -W1.2p,red -p152/28` |
| `meca` | ترسیم توپ ساحلی سازوکار کانونی و تانسور گشتاور | `gmt meca iran_meca.txt -Sa0.52c -Zdepth.cpt` |
| `velo` | بردارهای سرعت GNSS با بیضی اطمینان و محورهای کرنش (`-Sx`) | `gmt velo unr_eu.velo -Se0.075c/0.95/0 -E#fca5a5` |
| `project` | تعریف پروفیل و تصویر کردن زمین‌لرزه‌ها روی نیمرخ | `gmt project eq.txt -C45/34 -E46.7/35.3 -W-55/55 -Fpz -Q` |
| `makecpt` | تولید جدول رنگ علمی (Crameri و...) | `gmt makecpt -Cbatlow -T0/100/5 -I -Z -H > depth.cpt` |
| `colorbar` | ترسیم نوار رنگ افقی یا عمودی | `gmt colorbar -DJBC+w12c/0.35c+h+e -Bxa20f10` |
| `subplot` | چیدمان شکل‌های علمی چندبخشی | `gmt subplot begin 2x1 -Fs15c/9c,4c` |
| `image` | درج تصاویر EPS/PNG (بک‌اند جایگذاری متن برداری فارسی) | `gmt image label.eps -Dg51.4/35.7+jMC+w2.1c` |
| `movie` | ساخت انیمیشن موازی روی تمام هسته‌های پردازنده | `gmt movie main.sh -Niran_anim -T60 -Fmp4` |
