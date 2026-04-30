# AI Chat Flutter

Многостраничное мобильное приложение для общения с AI-моделями через OpenRouter с поддержкой статистики использования токенов и визуализацией расходов.

## Возможности

Приложение имеет 4 страницы с нижней навигацией: Чат — общение с AI моделями через OpenRouter API с сохранением истории сообщений. Статистика — просмотр общего количества токенов, расходов и использования по моделям. График расходов — визуализация ежедневных расходов за последние 7 дней с помощью диаграмм. Настройки — выбор провайдера (OpenRouter/VSEGPT) и ввод API ключей.

## Быстрый старт

Требования: Flutter SDK 3.1.0 или выше, Dart 3.0 или выше. Установка и запуск: git clone https://github.com/NikolaTesla461/AIChatFlutter.git, cd AIChatFlutter, flutter pub get, flutter run -d chrome. Настройка API ключа: зарегистрируйтесь на OpenRouter, получите API ключ в разделе Keys, откройте приложение и перейдите на вкладку Настройки, выберите провайдер OpenRouter, вставьте API ключ и нажмите сохранить. Для работы из России рекомендуется модель mistralai/mistral-7b-instruct-v0.1.

## Зависимости

provider 6.1.1 для управления состоянием, http 1.1.0 для HTTP запросов, shared_preferences 2.2.2 для локального хранения данных, fl_chart 0.65.0 для графиков и диаграмм, intl 0.19.0 для интернационализации.

## Структура проекта

lib/main.dart — главный файл с навигацией, models/chat_message.dart — модель сообщения чата, models/token_usage.dart — модель использования токенов, providers/chat_provider.dart — провайдер чата, providers/settings_provider.dart — провайдер настроек, providers/statistics_provider.dart — провайдер статистики, screens/home_screen.dart — главный экран чата, screens/settings_screen.dart — экран настроек, screens/statistics_screen.dart — экран статистики, screens/expenses_chart_screen.dart — экран графиков расходов, services/api_service.dart — сервис API запросов, services/storage_service.dart — сервис локального хранения.


