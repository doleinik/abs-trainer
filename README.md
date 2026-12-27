# Прес щодня

Тижнева програма пресу вдома: ілюстровані вправи, таблиця кіл, таймер, календар і серія днів.

Статичний сайт без збірки: `index.html` і папка `anim/`.
Вхід за поштою і паролем, реєстрації немає: у базі дозволено один підтверджений акаунт (тригер у `supabase/migrations`). Відмітки лежать у Supabase, таблиця `workout_days`, доступ обмежує RLS. Копія є в `localStorage` для роботи без інтернету.

3D-анімації в `anim/`: [free-exercise-3d](https://github.com/webmatehq/free-exercise-3d), CC0. `floor-leg-raise`, `scissor-kick`, `cat-cow` і `cobra-stretch` відрендерено на тій самій моделі.
