# WG → AmneziaWG Converter
## ⬇ Download

👉 **[Download latest version](../../releases/latest)**

<p align="center">
  <a href="../../releases/latest">
    <img src="https://img.shields.io/badge/Download-Windows%20EXE-green?style=for-the-badge">
  </a>
</p>

---

##  Русский. Описание

Простой графический инструмент для преобразования конфигураций WireGuard (WG) в формат AmneziaWG (AWG).

Может быть полезен, если:

* у вас есть готовые WG-конфиги
* нужно быстро адаптировать их под AmneziaWG
* требуется массовая конвертация

---

## ⚙️ Возможности

* Графический интерфейс (без консоли)
* Пакетная обработка `.conf` файлов
* Настройка параметров (J, H, S, I, MTU)
* Автоматическое создание выходных конфигов

---

## 🚀 Как использовать

1. Запустите программу:

   * `wg2awg.exe` (рекомендуется)
   * или `run.bat` / `.ps1`

2. При первом запуске создаются папки:

   * `STOCK-CFGs` — исходные конфиги (WG)
   * `USER-CFGs` — готовые конфиги (AWG)

3. Поместите `.conf` файлы в:

   ```
   STOCK-CFGs
   ```

4. Вставьте ваш **PrivateKey**

5. Укажите имя выходной папки (внутри USER-CFGs)

6. При необходимости измените параметры:

   * J / H / S / I / MTU
     (можно оставить по умолчанию)

7. Нажмите **Start**

8. Готовые конфиги появятся в:

   ```
   USER-CFGs/<ваша_папка>
   ```

---

## ⚠️ Примечания

* Значения по умолчанию работают стабильно,
  но могут потребовать настройки
* Если `.exe` не запускается — используйте `.bat` или `.ps1`
* Антивирус может предупреждать о `.exe` (это нормально для ps2exe)

---

## 🖼 Интерфейс

![UI](RU-info.png)

---

## 📦 Файлы

* `wg2awg.exe` — основная программа
* `wg2awg-maker.ps1` — исходный скрипт
* `run.bat` — альтернативный запуск

---

## English. Description

A simple GUI tool for converting WireGuard (WG) configurations into AmneziaWG (AWG) format.

Useful if you:

* already have WG configs
* need to adapt them for AmneziaWG
* want to batch convert configs

---

## ⚙️ Features

* GUI (no console)
* Batch processing of `.conf` files
* Adjustable parameters (J, H, S, I, MTU)
* Automatic config generation

---

## 🚀 Usage

1. Run the program:

   * `wg2awg.exe` (recommended)
   * or `run.bat` / `.ps1`

2. On first launch, folders will be created:

   * `STOCK-CFGs` — source configs (WG)
   * `USER-CFGs` — output configs (AWG)

3. Put your `.conf` files into:

   ```
   STOCK-CFGs
   ```

4. Enter your **PrivateKey**

5. Specify output folder name (inside USER-CFGs)

6. Adjust parameters if needed:

   * J / H / S / I / MTU
     (can be left as default)

7. Click **Start**

8. Converted configs will appear in:

   ```
   USER-CFGs/<your_folder>
   ```

---

## ⚠️ Notes

* Default values work reliably, but may require adjustment
* If `.exe` does not run — use `.bat` or `.ps1`
* Antivirus warnings are possible (common for ps2exe builds)

---

## 🖼 Interface

![UI](ENG-info.png)

---

## 📦 Files

* `wg2awg.exe` — main program
* `wg2awg-maker.ps1` — source script
* `run.bat` — fallback launcher
