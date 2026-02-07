import 'package:flutter/foundation.dart';

/// Pet state model with four core attributes (hunger, happiness, health, energy)
/// All values are clamped between 0-100
@immutable
class PetState {
  final int hunger;
  final int happiness;
  final int health;
  final int energy;
  final DateTime lastUpdated;

  const PetState({
    required this.hunger,
    required this.happiness,
    required this.health,
    required this.energy,
    required this.lastUpdated,
  });

  /// Create initial pet state with all values at 100
  factory PetState.initial() {
    return PetState(
      hunger: 100,
      happiness: 100,
      health: 100,
      energy: 100,
      lastUpdated: DateTime.now(),
    );
  }

  /// Create from JSON (Appwrite document)
  factory PetState.fromJson(Map<String, dynamic> json) {
    return PetState(
      hunger: _clamp(json['hunger'] as int? ?? 100),
      happiness: _clamp(json['happiness'] as int? ?? 100),
      health: _clamp(json['health'] as int? ?? 100),
      energy: _clamp(json['energy'] as int? ?? 100),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String? ?? DateTime.now().toIso8601String()),
    );
  }

  /// Convert to JSON for Appwrite
  Map<String, dynamic> toJson() {
    return {
      'hunger': hunger,
      'happiness': happiness,
      'health': health,
      'energy': energy,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  /// Clamp value between 0 and 100
  static int _clamp(int value) {
    return value.clamp(0, 100);
  }

  /// Update hunger
  PetState updateHunger(int delta) {
    return copyWith(
      hunger: _clamp(hunger + delta),
      lastUpdated: DateTime.now(),
    );
  }

  /// Update happiness
  PetState updateHappiness(int delta) {
    return copyWith(
      happiness: _clamp(happiness + delta),
      lastUpdated: DateTime.now(),
    );
  }

  /// Update health
  PetState updateHealth(int delta) {
    return copyWith(
      health: _clamp(health + delta),
      lastUpdated: DateTime.now(),
    );
  }

  /// Update energy
  PetState updateEnergy(int delta) {
    return copyWith(
      energy: _clamp(energy + delta),
      lastUpdated: DateTime.now(),
    );
  }

  /// Apply natural decay over time
  PetState applyDecay({
    int hungerDecay = 1,
    int energyDecay = 1,
    int healthDecay = 0,
  }) {
    int newHealth = health;
    
    // Health decreases if hunger is low for extended time
    if (hunger < 30) {
      newHealth = _clamp(health - healthDecay);
    }

    return copyWith(
      hunger: _clamp(hunger - hungerDecay),
      energy: _clamp(energy - energyDecay),
      health: newHealth,
      lastUpdated: DateTime.now(),
    );
  }

  /// Copy with modifications
  PetState copyWith({
    int? hunger,
    int? happiness,
    int? health,
    int? energy,
    DateTime? lastUpdated,
  }) {
    return PetState(
      hunger: hunger ?? this.hunger,
      happiness: happiness ?? this.happiness,
      health: health ?? this.health,
      energy: energy ?? this.energy,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PetState &&
        other.hunger == hunger &&
        other.happiness == happiness &&
        other.health == health &&
        other.energy == energy;
  }

  @override
  int get hashCode {
    return Object.hash(hunger, happiness, health, energy);
  }

  @override
  String toString() {
    return 'PetState(hunger: $hunger, happiness: $happiness, health: $health, energy: $energy)';
  }
}
