# BookLog

[![Swift](https://img.shields.io/badge/Swift-5-orange)](https://swift.org)
[![iOS](https://img.shields.io/badge/Platform-iOS-blue)](https://developer.apple.com/ios/)
[![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-0A84FF)](https://developer.apple.com/xcode/swiftui/)

BookLog — небольшое iOS-приложение для поиска книг и трекинга чтения.

## Возможности

- Поиск книг через Open Library API
- Просмотр карточки книги (название, автор, год, обложка)
- Сохранение книг по статусам:
  - `📖 Читаю сейчас`
  - `✅ Прочитал`
  - `📚 Хочу прочитать`
- Управление библиотекой в разделе **Мои книги**:
  - свайп влево — перенос в другой статус
  - свайп вправо — удаление (с подтверждением)
- Локальное хранение через `UserDefaults`

## Технологии

- Swift
- SwiftUI
- Async/Await
- URLSession
- UserDefaults

## API

- Open Library API


## Структура проекта

- `BookLog/ContentView.swift` — главные вкладки
- `BookLog/SearchBooksView.swift` — экран поиска
- `BookLog/BookDetailView.swift` — карточка книги + выбор статуса
- `BookLog/MyBooksView.swift` — библиотека и свайп-действия
- `BookLog/BookStorage.swift` — хранение и состояние
- `BookLog/BookAPIClient.swift` — клиент API
- `BookLog/BookModels.swift` — модели
- `BookLog/BookCoverView.swift` — загрузка обложек

## Запуск

1. Открой `BookLog.xcodeproj` в Xcode
2. Выбери симулятор/устройство
3. Нажми `Cmd + R`
