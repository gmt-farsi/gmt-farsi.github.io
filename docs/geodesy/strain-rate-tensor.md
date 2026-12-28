# تانسور نرخ کرنش افقی پوسته (محاسبه مستقل از GNSS)

در این آموزش، تانسور گرادیان سرعت افقی پوسته به‌طور مستقل از ۱۴۲ ایستگاه پیوسته UNR MIDAS (چارچوب ثابت اوراسیا) با روش **کمترین مربعات وزن‌دار گوسی (Shen et al., 1996)** روی مختصات متریک کروی (متر، **هرگز** بر حسب درجه جغرافیایی خام!) محاسبه و در GMT 6.8 ترسیم شده است.

<figure class="gmt-figure">
  <img src="../../assets/figures/fig07_iran_strain_rate_tensor.png" alt="نقشه تانسور نرخ کرنش افقی پوسته ایران و غرب آسیا">
  <figcaption><strong>شکل ۷:</strong> نامتغیر دوم تانسور نرخ کرنش افقی (نانوکرنش بر سال، طیف Crameri <code>lajolla</code>) همراه با محورهای اصلی کوتاه‌شدگی (قرمز) و کشش (آبی) و نقاط سفید ایستگاه‌های GNSS. نواحی شرق ایران به دلیل وزن مؤثر ناکافی ایستگاه‌ها (W &lt; 2.2) به صورت علمی ماسک شده‌اند.</figcaption>
</figure>

## فرمول‌بندی ریاضی (`data_processing/compute_gnss_strain_and_euler.py`)

در همسایگی هر نقطه شبکه $(\lambda_0, \phi_0)$، مختصات محلی متریک مماس بر کره زمین برابر است با:

$$\Delta x = R_\oplus \cos(\phi_0)(\lambda - \lambda_0), \qquad \Delta y = R_\oplus (\phi - \phi_0)$$

تانسور گرادیان سرعت افقی $\mathbf{L}$ به بخش متقارن (تانسور نرخ کرنش $\dot{\boldsymbol{\varepsilon}}$) و بخش پادمتقارن (نرخ چرخش صلب $\dot{\omega}_z$) تجزیه می‌شود:

$$\mathbf{L} = \begin{bmatrix} \frac{\partial u}{\partial x} & \frac{\partial u}{\partial y} \\ \frac{\partial v}{\partial x} & \frac{\partial v}{\partial y} \end{bmatrix}, \qquad \dot{\boldsymbol{\varepsilon}} = \frac{1}{2}(\mathbf{L} + \mathbf{L}^T) = \begin{bmatrix} \dot{\varepsilon}_{xx} & \dot{\varepsilon}_{xy} \\ \dot{\varepsilon}_{xy} & \dot{\varepsilon}_{yy} \end{bmatrix}, \qquad \dot{\omega}_z = \frac{1}{2}\left(\frac{\partial v}{\partial x} - \frac{\partial u}{\partial y}\right)$$

نامتغیر دوم، نرخ اتساع (Dilatation) و بیشینه نرخ کرنش برشی (بر حسب $\text{nanostrain/yr} = 10^{-9}\,\text{yr}^{-1}$) عبارت‌اند از:

$$\dot{\varepsilon}_{\text{2nd}} = \sqrt{\dot{\varepsilon}_{xx}^2 + \dot{\varepsilon}_{yy}^2 + 2\dot{\varepsilon}_{xy}^2}, \qquad \Delta = \dot{\varepsilon}_{xx} + \dot{\varepsilon}_{yy}, \qquad \dot{\gamma}_{\max} = \sqrt{\left(\frac{\dot{\varepsilon}_{xx}-\dot{\varepsilon}_{yy}}{2}\right)^2 + \dot{\varepsilon}_{xy}^2}$$

## خلاصه نتایج عددی مستقل (شعاع هموارسازی گوسی ۱۸۰ کیلومتر)

- تعداد گره‌های شبکه معتبر (پس از ماسک‌گذاری $W \ge 2.2$): **۷۸۱ گره** (۷۷ نقطه محور اصلی کرنش).
- میانه نامتغیر دوم نرخ کرنش: **`16.65` نانوکرنش بر سال**؛ صدک ۹۰ ام: **`34.43` نانوکرنش بر سال**.
- الگوی غالب در زاگرس و قفقاز کوتاه‌شدگی شمال‌شرقی–جنوب‌غربی (هم‌راستا با همگرایی عربستان–اوراسیا) و در آناتولی شرقی برش و کشش شرق–غرب است.
