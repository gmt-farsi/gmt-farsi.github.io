# نصب و راه‌اندازی GMT 6.8 و PyGMT

این راهنما نحوه نصب و تنظیم **GMT 6** (حالت مدرن — Modern Mode) و **PyGMT** را به همراه پیش‌نیازهای رندر برداری فارسی توضیح می‌دهد.

## ۱. نصب سریع از طریق Conda / Mamba (پیشنهادی برای کاربران)

```bash
mamba create -n gmt-farsi -c conda-forge gmt pygmt numpy scipy pandas geopandas xarray netcdf4
conda activate gmt-farsi
gmt --version
```

## ۲. ساخت نسخه توسعه‌ای GMT 6.8 از کد منبع (مورد استفاده در این اطلس)

در این پروژه تمامی نقشه‌ها با **GMT `6.8.0_1279fa3_2026.12.27`** (ساخته‌شده با OpenMP، GDAL، NetCDF4، GEOS، CURL، FFTW3، GSHHG و DCW) تولید شده‌اند:

```bash
git clone https://github.com/GenericMappingTools/gmt.git
cd gmt && mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_PREFIX=$HOME/opt/gmt-6.8 \
      -DGMT_ENABLE_OPENMP=ON ..
cmake --build . -j $(nproc)
cmake --install .
```

برای اتصال **PyGMT** به نسخه کامپایل‌شده خود:

```bash
export GMT_LIBRARY_PATH="$HOME/opt/gmt-6.8/lib"
python -c "import pygmt; pygmt.show_versions()"
```

## ۳. نصب پیش‌نیازهای نگارش فارسی در اوبونتو / دبیان

```bash
sudo apt install fontconfig ghostscript gir1.2-pango-1.0 python3-cairo python3-gi python3-gi-cairo
```

## ۴. اجرای یک‌خطی بازتولید محلی پروژه

```bash
make setup           # بررسی نسخه‌های GMT، Python و MkDocs
make download-data   # دریافت داده‌های باز (GEM، USGS، UNR MIDAS، Cliopatria)
make validate-data   # نرمال‌سازی، محاسبه تانسور کرنش و بررسی طرح‌واره
make test            # اجرای آزمون‌های خودکار علمی و فراداده
make docs            # ساخت مستندات MkDocs Material با --strict
```
