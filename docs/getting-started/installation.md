# نصب و راه‌اندازی GMT 6.8 فارسی، داده‌های پایه و PyGMT

تا پیش از ادغام نهایی به‌روزرسانی‌های فارسی (ابزار برداری `gmt_persian.py`، مستندات فارسی و مثال‌های بومی ایران) در مخزن اصلی `GenericMappingTools/gmt`، **نصب از مخزن توسعه‌ای [mohseniaref/gmt](https://github.com/mohseniaref/gmt/tree/feat/persian-vector-text) (شاخه `feat/persian-vector-text`)** روش رسمی و پیشنهادی برای استفاده کامل از قابلیت‌های فارسی GMT-Farsi است.

!!! note "وضعیت ادغام در مخزن اصلی GMT"
    فایل‌های محلی‌سازی تقویم و زبان فارسی (`gmt_fa.locale` و `gmt_fa_ascii.locale`) پیش‌تر در هسته GMT ادغام شده‌اند. تا زمان ادغام Pull Request جدید (ماژول برداری HarfBuzz/Pango/Cairo برای رندر مستقیم متون و راهنماهای فارسی در GMT 6)، تمامی ابزارهای جدید روی شاخه [`feat/persian-vector-text`](https://github.com/mohseniaref/gmt/tree/feat/persian-vector-text) در مخزن `mohseniaref/gmt` در دسترس هستند.

---

## گام ۱: نصب پیش‌نیازهای سیستم‌عامل (اوبونتو / دبیان)

ابتدا کتابخانه‌های مورد نیاز برای کامپایل GMT 6.8 و همچنین موتور شکل‌دهی متن فارسی (Pango، HarfBuzz، Cairo و Ghostscript) را نصب کنید:

```bash
sudo apt update
sudo apt install -y \
  git cmake build-essential ninja-build curl wget tar \
  libnetcdf-dev libgdal-dev libcurl4-gnutls-dev libfftw3-dev \
  libpcre2-dev liblapack-dev libblas-dev libglib2.0-dev libgeos-dev \
  ghostscript fontconfig \
  pango1.0-tools libharfbuzz-bin python3-cairo python3-gi python3-gi-cairo gir1.2-pango-1.0
```

---

## گام ۲: دریافت داده‌های ضروری پایه GMT (خطوط ساحلی GSHHG و مرزهای DCW)

برای ترسیم دقیق خطوط ساحلی، رودخانه‌ها، دریاچه‌ها و مرزهای کشورها (`gmt coast`)، GMT به دو بسته داده پایه نیاز دارد که باید پیش از کامپایل دانلود و در مسیر دلخواه استخراج شوند:

```bash
mkdir -p $HOME/opt/gmt-data && cd $HOME/opt/gmt-data

# ۱. بسته خطوط ساحلی، رودخانه‌ها و مرزها (GSHHG v2.3.7)
wget https://github.com/GenericMappingTools/gshhg-gmt/releases/download/2.3.7/gshhg-gmt-2.3.7.tar.gz
tar -xzf gshhg-gmt-2.3.7.tar.gz

# ۲. بسته مرزهای سیاسی و استان‌های جهان (DCW v2.1.2)
wget https://github.com/GenericMappingTools/dcw-gmt/releases/download/2.1.2/dcw-gmt-2.1.2.tar.gz
tar -xzf dcw-gmt-2.1.2.tar.gz
```

---

## گام ۳: دانلود و کامپایل GMT 6.8 از مخزن `mohseniaref/gmt`

مخزن شخصی GMT فارسی را مستقیماً از شاخه `feat/persian-vector-text` کلون و با پشتیبانی OpenMP، GDAL، NetCDF4، GEOS، FFTW3، GSHHG و DCW نصب کنید:

```bash
git clone -b feat/persian-vector-text https://github.com/mohseniaref/gmt.git $HOME/src/gmt-farsi-core
cd $HOME/src/gmt-farsi-core
mkdir -p build && cd build

cmake .. \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=$HOME/opt/gmt-6.8 \
  -DGSHHG_ROOT=$HOME/opt/gmt-data/gshhg-gmt-2.3.7 \
  -DDCW_ROOT=$HOME/opt/gmt-data/dcw-gmt-2.1.2 \
  -DGMT_ENABLE_OPENMP=ON \
  -DFLOCK=ON

cmake --build . -j $(nproc)
cmake --install .
```

### افزودن GMT به مسیر اجرایی (`~/.bashrc`)

خطوط زیر را به انتهای فایل `~/.bashrc` اضافه کرده و سپس `source ~/.bashrc` را اجرا کنید:

```bash
export GMT_HOME="$HOME/opt/gmt-6.8"
export PATH="$GMT_HOME/bin:$PATH"
export GMT_LIBRARY_PATH="$GMT_HOME/lib"
export GS_FONTPATH="$HOME/.local/share/fonts/persian"
```

### بررسی صحت نصب

```bash
gmt --version
# خروجی مورد انتظار: 6.8.0_...
```

---

## گام ۴: نصب فونت‌های آزاد فارسی (Vazirmatn و Estedad)

تمامی نقشه‌های علمی و تاریخی این وب‌سایت از فونت‌های آزاد **وزیرمتن (Vazirmatn)** و **استعداد (Estedad)** استفاده می‌کنند:

```bash
mkdir -p ~/.local/share/fonts/persian /tmp/fa-fonts && cd /tmp/fa-fonts

# دانلود وزیرمتن (نسخه رسمی GitHub)
wget -O vazirmatn.zip https://github.com/rastikerdar/vazirmatn/releases/download/v33.003/vazirmatn-v33.003.zip
python3 -m zipfile -e vazirmatn.zip vazirmatn_dir
cp vazirmatn_dir/fonts/ttf/*.ttf ~/.local/share/fonts/persian/

# دانلود استعداد (نسخه رسمی GitHub)
wget -O estedad.zip https://github.com/aminabedi68/Estedad/releases/download/v8.5/Estedad-v8.5.zip
python3 -m zipfile -e estedad.zip estedad_dir
cp estedad_dir/fonts/ttf/static/*.ttf ~/.local/share/fonts/persian/

# بازسازی کش فونت لینوکس و بررسی شناسایی
fc-cache -fv
fc-match Vazirmatn
fc-match Estedad
```

!!! tip "نکته برای سرورهای محاسباتی (HPC)"
    اگر متغیر محیطی `$XDG_CONFIG_HOME` روی سرور شما به مسیری غیر از `~/.config` اشاره می‌کند، مسیر `~/.local/share/fonts/persian` را در فایل `$XDG_CONFIG_HOME/fontconfig/fonts.conf` نیز معرفی کرده و سپس `fc-cache -fv` را اجرا کنید.

برای جزئیات کامل ثبت فونت در `~/.gmt/PSL_custom_fonts.txt` و نحوه کار با `gmt_persian.py`، صفحه [تایپوگرافی و نگارش فارسی](persian-typography.md) را ببینید.

---

## گام ۵: اتصال PyGMT به GMT 6.8 نصب‌شده (اختیاری)

برای استفاده از محیط پایتون علمی در کنار GMT کامپایل‌شده از `mohseniaref/gmt`:

```bash
mamba create -n gmt-farsi -c conda-forge python=3.11 pygmt numpy scipy pandas geopandas xarray netcdf4
conda activate gmt-farsi

# اطمینان از اتصال PyGMT به کتابخانه GMT 6.8 کامپایل‌شده شما
export GMT_LIBRARY_PATH="$HOME/opt/gmt-6.8/lib"
python -c "import pygmt; pygmt.show_versions()"
```

---

## گام ۶: دریافت داده‌های علمی و تاریخی اطلس ایران (GMT-Farsi)

داده‌های مورد استفاده در نقشه‌های این پروژه در دو دسته قرار می‌گیرند:

### الف) شبکه‌های دوردست خودکار GMT (Remote Datasets)

شبکه‌های توپوگرافی و گرانی جهانی (مانند `@earth_relief_02m`، `@earth_relief_15s`، `@earth_relief_05m` و `@earth_faa_02m`) به محض اجرای اولین اسکریپت به صورت خودکار توسط GMT از سرورهای رسمی دانلود و در `~/.gmt/server/` ذخیره (کش) می‌شوند و نیازی به دانلود دستی ندارند.

### ب) داده‌های علمی و تاریخی ایران (گسل‌ها، زلزله‌ها، GNSS، مرزهای تاریخی)

تمامی داده‌های عددی باز (با بررسی اصالت SHA-256 و ثبت مجوز در `dataset_registry/dataset_registry.json`) بیرون از مخزن گیت ذخیره می‌شوند تا حجم مخزن سبک بماند. برای دریافت و پردازش خودکار آن‌ها:

```bash
# دریافت اسکریپت‌های دریافت و پردازش داده از وب‌سایت رسمی پروژه (mohseniaref)
mkdir -p $HOME/gmt-farsi-scripts && cd $HOME/gmt-farsi-scripts
wget https://mohseniaref.github.io/gmt/assets/scripts/fetch_core_datasets.py
wget https://mohseniaref.github.io/gmt/assets/scripts/normalize_core_datasets.py
wget https://mohseniaref.github.io/gmt/assets/scripts/compute_gnss_strain_and_euler.py

# تعیین مسیر ذخیره داده‌های حجیم
export GMT_FARSI_DATA_DIR="$HOME/GMT-Farsi-Data"

# دریافت خودکار داده‌های باز:
# 1) گسل‌های فعال GEM Global Active Faults (CC-BY-SA-4.0)
# 2) مرز صفحات تکتونیکی PB2002 (ODbL-1.0)
# 3) کاتالوگ زلزله‌ها و تانسور گشتاور USGS ComCat (Public Domain)
# 4) میدان سرعت GNSS شبکه UNR MIDAS (مرجع اوراسیا ثابت)
# 5) قلمروهای تاریخی Cliopatria v1.1 (Apache-2.0)
python3 fetch_core_datasets.py

# پردازش داده‌ها (نرمال‌سازی گسل‌ها، محاسبه تانسور کرنش کروی و قطب اویلر)
python3 normalize_core_datasets.py
python3 compute_gnss_strain_and_euler.py
```

---

## گام ۷: تست سریع — تولید اولین نقشه فارسی ایران

پس از اتمام مراحل بالا، می‌توانید بلافاصله اولین نقشه توپوگرافی ایران یا نقشه تاریخی هخامنشی را تولید کنید:

```bash
# مثال ۱: نقشه توپوگرافی پایه ایران (فقط نیازمند GMT و فونت فارسی)
bash examples/basics/01_iran_topography.sh

# مثال ۲: نقشه گسل‌های فعال ایران (پس از اجرای fetch_core_datasets.py)
bash examples/faults/02_iran_active_faults_gem.sh

# اجرای کامل آزمون‌های خودکار صحت پروژه
make test
```

!!! info "دسترسی مستقیم به تمامی اسکریپت‌ها"
    تمامی کدهای اجرایی (بیش از ۲۰ اسکریپت مستقل و تست‌شده) به همراه پیش‌نمایش و دانلود یک‌کلیکی در صفحه **[دانلود کدها و مثال‌ها](../downloads/index.md)** قرار دارند.
