# WG → AmneziaWG Config Converter

Tool for batch converting WireGuard configs into AmneziaWG format.
Supports custom obfuscation parameters and provides a simple GUI.

---

## ✨ Features

* Batch convert multiple `.conf` files
* Custom obfuscation parameters:

  * Jc, Jmin, Jmax
  * H1–H4
  * S1–S4 (optional)
  * I1–I5 (optional)
* Editable MTU
* Simple GUI (no terminal needed)
* Automatic folder structure

---

## 📦 How to use

1. Put your WireGuard configs into:

   ```
   STOCK-CFGs
   ```

2. Run:

   ```
   launch_me.bat
   ```

3. In the GUI:

   * Enter your `PrivateKey`
   * Enter output folder name (example: `tablet`)
   * Adjust parameters if needed (optional)

4. Converted configs will appear in:

   ```
   USER-CFGs/<your_folder>
   ```

---

## 📁 Project structure

```
AWG-cfg-maker/
├── STOCK-CFGs      # original WireGuard configs
├── USER-CFGs       # generated AmneziaWG configs
├── launch_me.bat   # run with double click
└── wg2awg-maker.ps1
```

---

## ⚙️ Notes

* You can leave optional fields empty — they will not be added
* Default values are already set
* Works on Windows with PowerShell
* UTF-8 without BOM is used for compatibility
* The STOCK-CFGs folder is empty by default
* Add your own WireGuard config files before using

---

## 🚀 Why this tool?

Creating AmneziaWG configs manually is slow and repetitive.
This tool automates the process and makes it fast and flexible.

---

## 📌 Requirements

* Windows
* PowerShell

---

# 🇷🇺 Русская версия

## WG → AmneziaWG Config Converter

Инструмент для массовой конвертации конфигов WireGuard в формат AmneziaWG.
Поддерживает настройку параметров обфускации и имеет простой графический интерфейс.

---

## ✨ Возможности

* Массовая конвертация `.conf` файлов
* Настраиваемые параметры обфускации:

  * Jc, Jmin, Jmax
  * H1–H4
  * S1–S4 (опционально)
  * I1–I5 (опционально)
* Редактируемый MTU
* Простой графический интерфейс (без терминала)
* Автоматическая структура папок

---

## 📦 Как использовать

1. Поместите WG конфиги в папку:

   ```
   STOCK-CFGs
   ```

2. Запустите:

   ```
   launch_me.bat
   ```

3. В окне программы:

   * Вставьте `PrivateKey`
   * Укажите имя папки (например: `tablet`)
   * При необходимости измените параметры

4. Готовые конфиги появятся в:

   ```
   USER-CFGs/<ваша_папка>
   ```

---

## 📁 Структура проекта

```
AWG-cfg-maker/
├── STOCK-CFGs      # исходные WireGuard конфиги
├── USER-CFGs       # сгенерированные конфиги AmneziaWG
├── launch_me.bat   # запуск двойным кликом
└── wg2awg-maker.ps1
```

---

## ⚙️ Примечания

* Пустые поля не добавляются в конфиг
* Значения по умолчанию уже заданы
* Работает на Windows (PowerShell)
* Используется UTF-8 без BOM
* Папка STOCK-CFGs изначально пустая
* Перед использованием добавьте туда свои WireGuard конфиги

---

## 🚀 Зачем этот инструмент?

Создание конфигов AmneziaWG вручную — долгий и однообразный процесс.
Этот инструмент автоматизирует его и делает быстрым и удобным.

---

## 📌 Требования

* Windows
* PowerShell
