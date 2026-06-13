# Задача 2. Infinite oscillator

## Что нужно было сделать

Нужно построить бесконечный процесс с глобальной переменной `sum`. На каждом шаге процесс недетерминированно выбирает `v` из множества `{1, 2, 3}` и меняет `sum` по правилу:

```text
если sum > 0, то sum = sum - v
иначе sum = sum + v
```

После этого нужно проверить несколько LTL-свойств: бесконечно частое попадание в ноль, ограниченность диапазоном `[-3, 3]`, а также переход из положительной области в отрицательную и наоборот.

## Как работает модель

Файл модели: `2026-04-25/models/02_parts1_2_3_infinite_oscillator.pml`.

Процесс `Oscillator` никогда не завершается. Его цикл имеет три ветки:

```promela
:: v = 1; update_sum()
:: v = 2; update_sum()
:: v = 3; update_sum()
```

Spin сам выбирает разные варианты выполнения и проверяет, существуют ли траектории, нарушающие LTL-свойства.

В модели записаны четыре свойства:

```promela
ltl p1_zero_inf { [] <> (sum == 0) }
ltl p2_bounded { [] ((sum >= -3) && (sum <= 3)) }
ltl p3_strict_crossing {
    [] (((sum > 0) -> <> (sum < 0)) && ((sum < 0) -> <> (sum > 0)))
}
ltl p3_fixed_non_strict {
    [] (((sum > 0) -> <> (sum <= 0)) && ((sum < 0) -> <> (sum >= 0)))
}
```

`p1_zero_inf` ложно: можно уйти в цикл `1, -1, 1, -1, ...` и больше никогда не попасть в `0`.

`p2_bounded` истинно: правила обновления не дают `sum` выйти за пределы от `-3` до `3`.

`p3_strict_crossing` ложно. Например, из `sum = 1` можно выбрать `v = 1`, попасть в `0`, потом снова выбрать `v = 1` и вернуться в `1`. Получается цикл `1, 0, 1, 0, ...`, где строго отрицательного значения нет.

`p3_fixed_non_strict` - исправленная версия третьего свойства. В ней ноль считается границей между сторонами, поэтому проверяются переходы к `<= 0` и `>= 0`.

## Как проверить

Из корня репозитория:

```powershell
spin -search -ltl p1_zero_inf .\2026-04-25\models\02_parts1_2_3_infinite_oscillator.pml
spin -search -ltl p2_bounded .\2026-04-25\models\02_parts1_2_3_infinite_oscillator.pml
spin -search -ltl p3_strict_crossing .\2026-04-25\models\02_parts1_2_3_infinite_oscillator.pml
spin -search -ltl p3_fixed_non_strict .\2026-04-25\models\02_parts1_2_3_infinite_oscillator.pml
```

Ожидаемые результаты:

```text
p1_zero_inf          -> ошибка, acceptance cycle
p2_bounded           -> errors: 0
p3_strict_crossing   -> ошибка, acceptance cycle
p3_fixed_non_strict  -> errors: 0
```

После проверки свойства с ошибкой можно посмотреть trail:

```powershell
spin -p -g -l -t .\2026-04-25\models\02_parts1_2_3_infinite_oscillator.pml
```

