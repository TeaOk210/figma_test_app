# figma_test_app

Тестовое приложение на Flutter с двумя экранами, навигацией через `auto_route`
и кастомным SVG‑логотипом, состоящим из двух независимых частей.

## Функционал

- **Page1**: отображает логотип; по клику на него перекрашивается левая часть,
  а кнопка ведёт на следующий экран.
- **Page2**: повторно показывает логотип, при нажатии на который инкрементиру
  счётчик.
- **Навигация**: реализована через `auto_route`; сгенерированные файлы лежат в
  `lib/common/helpers/route`.

## Makefile

Для ускорения работы добавлен `Makefile` с основными целями:

```bash
make          # flutter pub get
make router   # dart run build_runner build --delete-conflicting-outputs
make run      # flutter run
make clean    # flutter clean && rm -rf .dart_tool build
```

## Ручной запуск

1. Установите Flutter SDK (3.7.2+).
2. В корне проекта выполните `flutter pub get`.
3. При необходимости пересоберите авто‑маршруты:
   `dart run build_runner build --delete-conflicting-outputs`.
4. Запустите приложение: `flutter run`.
