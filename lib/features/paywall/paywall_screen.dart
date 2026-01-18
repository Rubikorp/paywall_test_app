import 'package:flutter/material.dart';
import '../../storage/subscription_storage.dart';
import '../home/home_screen.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  String? _selectedPlan; // 'month' или 'year'
  bool _isLoading = false;
  final _subscriptionStorage = SubscriptionStorage();

  void _handleContinue() async {
    // Эмуляция покупки подписки
    if (_selectedPlan == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Сохраняем подписку и тип подписки
      await _subscriptionStorage.setSubscribed(true);
      await _subscriptionStorage.setSubscriptionType(_selectedPlan!);

      // Переход на HomeScreen
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    } catch (e) {
      // В случае ошибки сбрасываем состояние загрузки
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ошибка при оформлении подписки')),
        );
      }
    }
  }

  void _selectPlan(String plan) {
    setState(() {
      _selectedPlan = plan;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Premium'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Заголовок
              const Text(
                'Выберите подписку',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Тариф "Месяц"
              PlanCard(
                title: 'Месяц',
                price: '299 ₽',
                period: '/месяц',
                isSelected: _selectedPlan == 'month',
                onTap: () => _selectPlan('month'),
              ),
              const SizedBox(height: 16),
              // Тариф "Год" со скидкой
              PlanCard(
                title: 'Год',
                price: '1990 ₽',
                period: '/год',
                discount: 'Скидка 45%',
                originalPrice: '3588 ₽',
                isSelected: _selectedPlan == 'year',
                onTap: () => _selectPlan('year'),
              ),
              const Spacer(),
              // Кнопка "Продолжить"
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading || _selectedPlan == null
                      ? null
                      : _handleContinue,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Продолжить'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

/// Виджет карточки тарифного плана
class PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String period;
  final String? discount;
  final String? originalPrice;
  final bool isSelected;
  final VoidCallback onTap;

  const PlanCard({
    super.key,
    required this.title,
    required this.price,
    required this.period,
    this.discount,
    this.originalPrice,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? primaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected
              ? primaryColor.withValues(alpha: 0.05)
              : Colors.transparent,
        ),
        child: Row(
          children: [
            // Радио-кнопка
            _RadioButton(
              isSelected: isSelected,
              primaryColor: primaryColor,
            ),
            const SizedBox(width: 16),
            // Информация о тарифе
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (discount != null) ...[
                        const SizedBox(width: 8),
                        _DiscountBadge(discount: discount!),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      Text(
                        period,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      if (originalPrice != null) ...[
                        const SizedBox(width: 8),
                        Text(
                          originalPrice!,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Виджет радио-кнопки для выбора тарифа
class _RadioButton extends StatelessWidget {
  final bool isSelected;
  final Color primaryColor;

  const _RadioButton({
    required this.isSelected,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? primaryColor : Colors.grey.shade400,
          width: 2,
        ),
        color: isSelected ? primaryColor : Colors.transparent,
      ),
      child: isSelected
          ? const Icon(
              Icons.check,
              size: 16,
              color: Colors.white,
            )
          : null,
    );
  }
}

/// Виджет бейджа со скидкой
class _DiscountBadge extends StatelessWidget {
  final String discount;

  const _DiscountBadge({required this.discount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        discount,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
