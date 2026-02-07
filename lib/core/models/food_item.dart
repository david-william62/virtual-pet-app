import 'package:flutter/foundation.dart';

/// Food item rarity levels
enum FoodRarity {
  common,
  uncommon,
  rare,
  epic,
  legendary;
}

/// Food item model with restoration values and effects
@immutable
class FoodItem {
  final String id;
  final String name;
  final int hungerRestoreValue;
  final int healthEffect;
  final int happinessEffect;
  final FoodRarity rarity;
  final String? iconPath;

  const FoodItem({
    required this.id,
    required this.name,
    required this.hungerRestoreValue,
    this.healthEffect = 0,
    this.happinessEffect = 0,
    required this.rarity,
    this.iconPath,
  });

  /// Create from JSON
  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'] as String,
      name: json['name'] as String,
      hungerRestoreValue: json['hungerRestoreValue'] as int,
      healthEffect: json['healthEffect'] as int? ?? 0,
      happinessEffect: json['happinessEffect'] as int? ?? 0,
      rarity: FoodRarity.values.firstWhere(
        (r) => r.name == json['rarity'],
        orElse: () => FoodRarity.common,
      ),
      iconPath: json['iconPath'] as String?,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'hungerRestoreValue': hungerRestoreValue,
      'healthEffect': healthEffect,
      'happinessEffect': happinessEffect,
      'rarity': rarity.name,
      'iconPath': iconPath,
    };
  }

  /// Get bonus happiness for favorite food
  int get favoriteBonus => 10;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FoodItem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'FoodItem(id: $id, name: $name, rarity: ${rarity.name})';
  }
}

/// Predefined food items
class FoodItems {
  static const apple = FoodItem(
    id: 'apple',
    name: 'Apple',
    hungerRestoreValue: 15,
    healthEffect: 5,
    happinessEffect: 5,
    rarity: FoodRarity.common,
  );

  static const banana = FoodItem(
    id: 'banana',
    name: 'Banana',
    hungerRestoreValue: 20,
    healthEffect: 3,
    happinessEffect: 8,
    rarity: FoodRarity.common,
  );

  static const steak = FoodItem(
    id: 'steak',
    name: 'Steak',
    hungerRestoreValue: 40,
    healthEffect: 10,
    happinessEffect: 15,
    rarity: FoodRarity.uncommon,
  );

  static const cake = FoodItem(
    id: 'cake',
    name: 'Cake',
    hungerRestoreValue: 30,
    healthEffect: -5,
    happinessEffect: 25,
    rarity: FoodRarity.rare,
  );

  static const goldenApple = FoodItem(
    id: 'golden_apple',
    name: 'Golden Apple',
    hungerRestoreValue: 50,
    healthEffect: 20,
    happinessEffect: 30,
    rarity: FoodRarity.legendary,
  );

  static List<FoodItem> get all => [
        apple,
        banana,
        steak,
        cake,
        goldenApple,
      ];
}
