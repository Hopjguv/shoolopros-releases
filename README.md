# Школьный опрос

Официальные сборки Android-приложения «Школьный опрос» для учащихся и сотрудников ГБОУ СОШ с. Екатериновка.

[![Latest release](https://img.shields.io/github/v/release/Hopjguv/shoolopros-releases?label=release&color=2f5ad4)](https://github.com/Hopjguv/shoolopros-releases/releases/latest)
[![Android](https://img.shields.io/badge/Android-6.0%2B-3ddc84)](https://github.com/Hopjguv/shoolopros-releases/releases/latest)
[![Source code](https://img.shields.io/badge/source-source%2F-2f5ad4)](https://github.com/Hopjguv/shoolopros-releases/tree/main/source)

<p align="center">
  <img src="assets/languages.svg" alt="Языки кода: Smali 98.2%, XML 1.6%, YAML 0.2%" width="520">
</p>

«Школьный опрос» — приложение для прохождения школьных анкет и просмотра расписания мероприятий. Онлайн-режим открывает официальный сайт школы, а офлайн-режим позволяет пользоваться основными разделами без подключения к интернету.

## Возможности

- **Онлайн-режим** — открывает сайт «Школьные опросы» с переходом по разделам: главная страница, расписание, итоги, игровая и обратная связь.
- **Офлайн-режим** — встроенные страницы «Главная», «Учительская (итоги)», «Расписание» и «Обратная связь», доступные без интернета.
- **Вход по кодам доступа** — отдельные коды для учителей и директора, просмотр итогов и обратный отсчёт до публикации результатов.
- **Офлайн-игра** — мини-игры «Динозаврик», «Башня», «Крестики-нолики», «2048» и «Слово дня».
- **Обновления** — проверка новых версий через GitHub Releases и загрузка APK.

## Установка

1. Откройте раздел [Releases](https://github.com/Hopjguv/shoolopros-releases/releases/latest).
2. Скачайте APK последней версии.
3. Установите файл на устройство Android 6.0 или новее, разрешив установку из выбранного источника.

## Исходный код

В папке [`source/`](https://github.com/Hopjguv/shoolopros-releases/tree/main/source) опубликован декомпилированный проект приложения (`apktool`):

- 35 `.smali`-файлов с кодом приложения;
- `AndroidManifest.xml`, ресурсы `res/` и `apktool.yml`;
- HTML-ассеты, служебные файлы сборки и ключи подписи в репозиторий не включены.

## Безопасность и ограничения

Приложение распространяется напрямую через GitHub Releases и не опубликовано в Google Play. При установке APK вручную Google Play Protect может показать предупреждение — это связано с установкой из неизвестного источника и проверкой обновлений внутри приложения.

Дополнительно APK можно проверить с помощью статического анализа APK Risk Checker (Filero): [compross.ru/proverka-na-virusy](https://compross.ru/proverka-na-virusy/). Сервис не заменяет антивирусную проверку и не загружает файл на сервер.

Приложение предназначено для учащихся и сотрудников школы. Если вы не относитесь к школе, пожалуйста, не устанавливайте его.

## Ссылки

- [Официальный сайт](https://sites.google.com/view/shoolopros)
- [Релизы и APK](https://github.com/Hopjguv/shoolopros-releases/releases/latest)
- [Исходный код](https://github.com/Hopjguv/shoolopros-releases/tree/main/source)
