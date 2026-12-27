# Прес щодня

Тижнева програма пресу вдома: ілюстровані вправи, таблиця кіл, таймер, календар і серія днів.

Статичний сайт без збірки: `index.html` і папка `img/`.
Вхід за поштою і паролем, реєстрації немає: у базі дозволено один підтверджений акаунт (тригер у `supabase/migrations`). Відмітки лежать у Supabase, таблиця `workout_days`, доступ обмежує RLS. Копія є в `localStorage` для роботи без інтернету.

3D-анімації в `anim/`: [free-exercise-3d](https://github.com/webmatehq/free-exercise-3d), CC0.

Exercise data by [RepDB](https://repdb.co). Ілюстрації в `img/` не можна поширювати окремо як набір даних, див. [ліцензію](https://github.com/RepDB/exercise-dataset/blob/main/LICENSE-DATA.md).
