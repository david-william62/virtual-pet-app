import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/food_item.dart';
import '../../providers/pet_state_provider.dart';

class FeedingScreen extends ConsumerWidget {
  const FeedingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed Your Pet'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: FoodItems.all.length,
        itemBuilder: (context, index) {
          final food = FoodItems.all[index];
          return _FoodCard(
            food: food,
            onFeed: () async {
              final petNotifier = ref.read(currentPetProvider.notifier);
              final currentPet = ref.read(currentPetProvider).value;
              
              if (currentPet == null) return;

              // Check if it's favorite food
              final isFavorite = currentPet.favoriteFoodId == food.id;

              // Feed the pet
              await petNotifier.feedPet(
                hungerRestore: food.hungerRestoreValue,
                healthEffect: food.healthEffect,
                happinessEffect: food.happinessEffect,
                isFavorite: isFavorite,
              );

              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isFavorite
                          ? '${food.name} is ${currentPet.name}\'s favorite! 💕'
                          : 'Fed ${food.name} to ${currentPet.name}!',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final FoodItem food;
  final VoidCallback onFeed;

  const _FoodCard({
    required this.food,
    required this.onFeed,
  });

  Color _getRarityColor() {
    switch (food.rarity) {
      case FoodRarity.common:
        return Colors.grey;
      case FoodRarity.uncommon:
        return Colors.green;
      case FoodRarity.rare:
        return Colors.blue;
      case FoodRarity.epic:
        return Colors.purple;
      case FoodRarity.legendary:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: InkWell(
        onTap: onFeed,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Food icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: _getRarityColor().withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.restaurant,
                  size: 32,
                  color: _getRarityColor(),
                ),
              ),
              const SizedBox(width: 16),
              // Food details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          food.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Chip(
                          label: Text(
                            food.rarity.name.toUpperCase(),
                            style: const TextStyle(fontSize: 10),
                          ),
                          backgroundColor: _getRarityColor().withOpacity(0.2),
                          padding: EdgeInsets.zero,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _StatChip(
                          icon: Icons.restaurant,
                          value: '+${food.hungerRestoreValue}',
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        if (food.healthEffect != 0)
                          _StatChip(
                            icon: Icons.favorite,
                            value: '${food.healthEffect > 0 ? '+' : ''}${food.healthEffect}',
                            color: food.healthEffect > 0 ? Colors.green : Colors.red,
                          ),
                        const SizedBox(width: 8),
                        if (food.happinessEffect != 0)
                          _StatChip(
                            icon: Icons.sentiment_satisfied,
                            value: '+${food.happinessEffect}',
                            color: Colors.pink,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              // Feed button
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
