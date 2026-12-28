# ابزارهای تعاملی GMT (سمت کاربر — Client-Side)

این ابزارها به‌طور کامل با جاوااسکریپت در مرورگر شما اجرا می‌شوند (سازگار با میزبانی ایستا روی GitHub Pages، بدون نیاز به سرور خارجی).

---

## ۱. تولیدگر خودکار اسکریپت GMT برای پهنه‌های ایران

<div class="gmt-tool-card">
  <div class="gmt-tool-row">
    <label>پهنه جغرافیایی ایران:
      <select id="gmt-region-preset">
        <option value="iran">کل فلات ایران (43.5/64.0/24.5/40.5)</option>
        <option value="zagros">کمربند زاگرس (44.5/57.0/26.5/36.0)</option>
        <option value="alborz">البرز مرکزی و تهران (48.5/56.0/35.0/38.5)</option>
        <option value="nw_iran">آذربایجان و شمال‌غرب (43.5/49.5/36.0/40.0)</option>
        <option value="makran">پهنه فرورانش مکران (56.0/67.0/22.0/29.5)</option>
        <option value="kopet_dagh">کپه‌داغ و خراسان (55.0/62.0/35.5/39.5)</option>
        <option value="lut">بلوک لوت و شرق ایران (56.0/61.5/28.0/34.5)</option>
        <option value="west_asia">غرب آسیا و برخورد عربستان–اوراسیا</option>
      </select>
    </label>
    <label>تصویر نقشه (-J):
      <select id="gmt-proj-select">
        <option value="M15c">Mercator (-JM15c)</option>
        <option value="L53/32/28/37/15c">Lambert Conformal (-JL)</option>
        <option value="E51.4/35.7/14c">Azimuthal Equidistant (-JE)</option>
      </select>
    </label>
    <label>پالت رنگی علمی Crameri (-C):
      <select id="gmt-cpt-select">
        <option value="oleron">oleron (توپوگرافی–ژرفا)</option>
        <option value="batlow">batlow (ترتیبی ادراکی)</option>
        <option value="vik">vik (واگرا — گرانی / InSAR)</option>
        <option value="lajolla">lajolla (شیب / نرخ کرنش)</option>
        <option value="roma">roma (واگرای علمی)</option>
      </select>
    </label>
    <label>تفکیک‌پذیری SRTM15:
      <select id="gmt-res-select">
        <option value="02m">02m (~3.5 km)</option>
        <option value="01m">01m (~1.8 km)</option>
        <option value="15s">15s (~450 m)</option>
        <option value="05m">05m (~9 km)</option>
      </select>
    </label>
  </div>
  <div class="gmt-tool-row">
    <label>عنوان فارسی نقشه:
      <input id="gmt-title-input" type="text" value="نقشه توپوگرافی فلات ایران — GMT-Farsi" />
    </label>
  </div>
  <div id="gmt-cmd-output" class="gmt-tool-output"></div>
</div>

---

## ۲. ماشین‌حساب مقیاس بردار و بیضی اطمینان GNSS (`gmt velo -Se`)

<div class="gmt-tool-card">
  <div class="gmt-tool-row">
    <label>سرعت مرجع (mm/yr):
      <input id="gnss-vmax" type="number" value="25" min="1" step="1" />
    </label>
    <label>طول مطلوب پیکان روی نقشه (cm):
      <input id="gnss-lencm" type="number" value="1.5" min="0.2" step="0.1" />
    </label>
    <label>سطح اطمینان بیضی خطا:
      <select id="gnss-conf">
        <option value="0.95">95% (ضریب کای‌دو 2.4477σ)</option>
        <option value="0.68">68% (ضریب کای‌دو 1.5152σ)</option>
      </select>
    </label>
  </div>
  <div id="gnss-calc-output" class="gmt-tool-output"></div>
</div>
