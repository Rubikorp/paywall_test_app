import 'package:flutter/material.dart';
import '../../storage/subscription_storage.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subscriptionStorage = SubscriptionStorage();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная'),
        elevation: 0,
      ),
      body: SafeArea(
        child: FutureBuilder<String>(
          future: subscriptionStorage.getSubscriptionType(),
          builder: (context, snapshot) {
            // Определяем тип подписки и количество дней
            final subscriptionType = snapshot.data ?? 'month';
            final days = subscriptionType == 'year' ? '365' : '30';
            final typeLabel = subscriptionType == 'year' ? 'Годовая' : 'Месячная';

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Приветствие
                  const SizedBox(height: 8),
                  const Text(
                    'Добро пожаловать! 👋',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Вы успешно подписаны на Premium',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Статистика
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.rocket_launch,
                          title: 'Дней подписки',
                          value: days,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.star,
                          title: 'Тип подписки',
                          value: typeLabel,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
              const SizedBox(height: 24),
              // Разделитель
              const Text(
                'Возможности',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              // Карточки возможностей
              _buildFeatureCard(
                icon: Icons.speed,
                title: 'Быстрая работа',
                description: 'Доступ ко всем функциям без ограничений',
                color: Colors.green,
              ),
              const SizedBox(height: 12),
              _buildFeatureCard(
                icon: Icons.cloud_done,
                title: 'Синхронизация',
                description: 'Ваши данные синхронизируются в облаке',
                color: Colors.purple,
              ),
              const SizedBox(height: 12),
              _buildFeatureCard(
                icon: Icons.security,
                title: 'Безопасность',
                description: 'Все данные защищены и зашифрованы',
                color: Colors.orange,
              ),
              const SizedBox(height: 24),
              // Кнопка действий
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Функция находится в разработке'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.explore),
                  label: const Text('Начать использование'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    String? subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    '/ $subtitle',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
