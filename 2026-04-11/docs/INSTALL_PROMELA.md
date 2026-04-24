# Установка и начало работы с Promela и Spin на Windows

## Что это такое

`Promela` не устанавливается отдельно: это язык моделирования.
Для работы с моделями Promela нужен `Spin` — интерпретатор и верификатор моделей.

На этом компьютере окружение уже подготовлено:

- рабочая папка: `E:\Promela`
- исполняемый файл: `E:\Promela\spin.exe`
- пример модели: `E:\Promela\calculator.pml`
- исходники `Spin`: `E:\Promela\Spin`
- компилятор `gcc` уже установлен и работает

---

## Как установить с нуля на Windows

### 1. Создать рабочую папку

Например:

```powershell
mkdir E:\Promela
cd E:\Promela
```

### 2. Установить MSYS2

`MSYS2` нужен для получения `gcc`, `make`, `bison`, `flex`.

После установки `MSYS2` можно ставить необходимые пакеты.

### 3. Установить gcc и инструменты сборки

```powershell
C:\msys64\usr\bin\pacman.exe -S --needed mingw-w64-ucrt-x86_64-gcc make bison flex
```

### 4. Скачать исходники Spin

```powershell
git clone https://github.com/nimble-code/Spin.git E:\Promela\Spin
```

### 5. Собрать spin.exe

Сборка выполняется из `MSYS2 bash` с Windows-флагом `-DPC`:

```powershell
C:\msys64\usr\bin\bash.exe -lc "export PATH=/ucrt64/bin:/usr/bin:$PATH; cd /e/Promela/Spin/Src && make clean && make CC=gcc YACC='bison -y' CFLAGS='-O2 -DNXT -DPC -Wall -pedantic'"
```

После сборки готовый файл будет находиться здесь:

```text
E:\Promela\Spin\Src\spin.exe
```

### 6. Положить spin.exe в рабочую папку

```powershell
Copy-Item E:\Promela\Spin\Src\spin.exe E:\Promela\spin.exe -Force
```

### 7. Сделать команду spin доступной из терминала

Если хотите вызывать `spin` из любого терминала, скопируйте файл в папку, которая уже входит в `PATH`.

Например:

```powershell
Copy-Item E:\Promela\Spin\Src\spin.exe C:\Users\GF62\.local\bin\spin.exe -Force
```

---

## Что уже настроено в текущем окружении

В вашем случае уже готовы:

- `spin.exe` в папке `E:\Promela`
- команда `spin` из терминала
- пример модели `calculator.pml`
- `gcc` для сборки верификатора `pan.exe`

---

## Как начать работать

### 1. Перейти в рабочую папку

```powershell
cd E:\Promela
```

### 2. Проверить версию Spin

```powershell
spin -V
```

Ожидаемый результат:

```text
Spin Version 6.5.2 -- 18 September 2025
```

Важно:

- `-V` — показать версию и выйти
- `-v` — verbose-режим, а не отдельная команда для показа версии

Если выполнить:

```powershell
spin -v
```

то `Spin` включит режим подробного вывода, но без имени файла модели завершится сообщением:

```text
spin: error, no filename specified
```

### 3. Запустить пример модели

```powershell
.\spin.exe -p .\calculator.pml
```

Ожидаемый результат:

- будет выведен пошаговый протокол выполнения
- в конце появится строка `result: 66`

---

## Как запускать свои модели

Пусть у вас есть файл:

```text
my_model.pml
```

Тогда основные команды такие:

### Обычная симуляция

```powershell
.\spin.exe .\my_model.pml
```

### Пошаговый протокол выполнения

```powershell
.\spin.exe -p .\my_model.pml
```

### Вывод с глобальными и локальными переменными

```powershell
.\spin.exe -g -l -p .\my_model.pml
```

Полезные ключи:

- `-p` — печатать выполняемые шаги
- `-g` — показывать глобальные переменные
- `-l` — показывать локальные переменные
- `-s` — показывать операции отправки в каналы
- `-r` — показывать операции чтения из каналов

Пример:

```powershell
.\spin.exe -p -g -l -s -r .\my_model.pml
```

---

## Как выполнять формальную проверку модели

Для полной верификации обычно используется `pan.c`, который генерирует `Spin`.

### 1. Сгенерировать верификатор

```powershell
.\spin.exe -a .\my_model.pml
```

После этого появятся файлы вроде:

- `pan.c`
- `pan.h`
- `pan.m`
- `pan.b`

### 2. Скомпилировать верификатор

```powershell
gcc -o pan.exe pan.c
```

### 3. Запустить проверку

```powershell
.\pan.exe
```

Обычно в результате вы увидите:

- число состояний
- глубину обхода
- количество ошибок
- статистику по памяти

Если всё корректно, будет что-то вроде:

```text
errors: 0
```

---

## Проверка на текущем примере

Для `calculator.pml` у вас уже работает полный цикл:

```powershell
cd E:\Promela
.\spin.exe -a .\calculator.pml
gcc -o pan.exe pan.c
.\pan.exe
```

Ожидаемый результат:

- `pan.exe` успешно собирается
- при запуске сообщает, что ошибок нет

---

## Минимальный набор команд на каждый день

Если нужен самый короткий сценарий работы, достаточно помнить:

```powershell
cd E:\Promela
spin -V
.\spin.exe -p .\имя_модели.pml
```

Для формальной проверки:

```powershell
.\spin.exe -a .\имя_модели.pml
gcc -o pan.exe pan.c
.\pan.exe
```

---

## Какие файлы лежат в E:\Promela

- `spin.exe` — основной исполняемый файл Spin
- `calculator.pml` — пример модели Promela
- `pan.c`, `pan.h`, `pan.m`, `pan.b`, `pan.t`, `pan.p` — файлы, созданные Spin при генерации верификатора
- `pan.exe` — скомпилированный верификатор для конкретной модели
- `Spin\` — исходный код проекта Spin

---

## Частые ошибки и пояснения

### Ошибка: `spin: error, no filename specified`

Причина:

- команда запущена без файла модели
- либо был использован не тот ключ

Пример:

```powershell
spin -v
```

Это не команда "показать версию".
Правильная команда для версии:

```powershell
spin -V
```

### Ошибка при проверке, если не найден gcc

Проверьте:

```powershell
gcc --version
```

Если команда не найдена, значит `gcc` не попал в `PATH`, и нужно либо добавить `C:\msys64\ucrt64\bin`, либо запускать полный путь к `gcc.exe`.

### Ошибка при запуске модели

Убедитесь, что:

- вы находитесь в правильной папке
- файл `.pml` существует
- команда запускается так:

```powershell
.\spin.exe -p .\model.pml
```

---

## Итог

На текущем компьютере всё уже готово для работы с Promela:

- `Spin` установлен и работает
- `gcc` установлен и работает
- пример модели запускается
- генерация и сборка `pan.exe` работают

Основные команды для вас сейчас:

```powershell
cd E:\Promela
spin -V
.\spin.exe -p .\calculator.pml
.\spin.exe -a .\calculator.pml
gcc -o pan.exe pan.c
.\pan.exe
```
