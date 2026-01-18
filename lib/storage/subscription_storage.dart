import 'package:shared_preferences/shared_preferences.dart';

// MVP-хранилище состояния подписки
// Эмуляция подписки без реального биллинга

/// Класс для хранения информации о подписке пользователя.
/// Использует SharedPreferences для персистентного хранения данных.
class SubscriptionStorage {
  // Ключ для хранения статуса подписки в SharedPreferences
  static const String _subscriptionKey = 'is_subscribed';
  // Ключ для хранения типа подписки: 'month' или 'year'
  static const String _subscriptionTypeKey = 'subscription_type';

  /// Проверяет, есть ли у пользователя активная подписка.
  ///
  /// Возвращает `true`, если пользователь подписан, иначе `false`.
  /// По умолчанию возвращает `false`, если статус подписки не установлен.
  ///
  /// Пример использования:
  /// ```dart
  /// final storage = SubscriptionStorage();
  /// if (await storage.isSubscribed()) {
  ///   // Пользователь имеет подписку
  /// }
  /// ```
  Future<bool> isSubscribed() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_subscriptionKey) ?? false;
    } catch (e) {
      // В случае ошибки возвращаем false
      return false;
    }
  }

  /// Устанавливает статус подписки пользователя.
  ///
  /// [value] - `true` если пользователь подписан, `false` если нет.
  ///
  /// Возвращает `true` если операция сохранения прошла успешно,
  /// `false` в случае ошибки.
  ///
  /// Пример использования:
  /// ```dart
  /// final storage = SubscriptionStorage();
  /// await storage.setSubscribed(true);  // Активировать подписку
  /// await storage.setSubscribed(false); // Отключить подписку
  /// ```
  Future<bool> setSubscribed(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setBool(_subscriptionKey, value);
    } catch (e) {
      // В случае ошибки возвращаем false
      return false;
    }
  }

  /// Сохраняет тип подписки пользователя.
  ///
  /// [type] - тип подписки: 'month' (месяц) или 'year' (год).
  ///
  /// Возвращает `true` если операция сохранения прошла успешно,
  /// `false` в случае ошибки.
  ///
  /// Пример использования:
  /// ```dart
  /// final storage = SubscriptionStorage();
  /// await storage.setSubscriptionType('month'); // Месячная подписка
  /// await storage.setSubscriptionType('year');  // Годовая подписка
  /// ```
  Future<bool> setSubscriptionType(String type) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(_subscriptionTypeKey, type);
    } catch (e) {
      return false;
    }
  }

  /// Получает тип подписки пользователя.
  ///
  /// Возвращает тип подписки: 'month' (месяц) или 'year' (год).
  /// По умолчанию возвращает 'month', если тип подписки не установлен.
  ///
  /// Пример использования:
  /// ```dart
  /// final storage = SubscriptionStorage();
  /// final type = await storage.getSubscriptionType();
  /// if (type == 'year') {
  ///   // Годовая подписка
  /// }
  /// ```
  Future<String> getSubscriptionType() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_subscriptionTypeKey) ?? 'month';
    } catch (e) {
      return 'month';
    }
  }
}
