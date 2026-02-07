import 'package:flutter/foundation.dart';

/// Permanent pet statistics for training progression
@immutable
class PetStats {
  final int strength;
  final int intelligence;
  final int agility;

  const PetStats({
    required this.strength,
    required this.intelligence,
    required this.agility,
  });

  /// Create initial stats (all at 0)
  factory PetStats.initial() {
    return const PetStats(
      strength: 0,
      intelligence: 0,
      agility: 0,
    );
  }

  /// Create from JSON
  factory PetStats.fromJson(Map<String, dynamic> json) {
    return PetStats(
      strength: json['strength'] as int? ?? 0,
      intelligence: json['intelligence'] as int? ?? 0,
      agility: json['agility'] as int? ?? 0,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'strength': strength,
      'intelligence': intelligence,
      'agility': agility,
    };
  }

  /// Increase strength
  PetStats increaseStrength(int amount) {
    return copyWith(strength: strength + amount);
  }

  /// Increase intelligence
  PetStats increaseIntelligence(int amount) {
    return copyWith(intelligence: intelligence + amount);
  }

  /// Increase agility
  PetStats increaseAgility(int amount) {
    return copyWith(agility: agility + amount);
  }

  /// Get total stat points
  int get totalStats => strength + intelligence + agility;

  /// Copy with modifications
  PetStats copyWith({
    int? strength,
    int? intelligence,
    int? agility,
  }) {
    return PetStats(
      strength: strength ?? this.strength,
      intelligence: intelligence ?? this.intelligence,
      agility: agility ?? this.agility,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PetStats &&
        other.strength == strength &&
        other.intelligence == intelligence &&
        other.agility == agility;
  }

  @override
  int get hashCode {
    return Object.hash(strength, intelligence, agility);
  }

  @override
  String toString() {
    return 'PetStats(strength: $strength, intelligence: $intelligence, agility: $agility)';
  }
}
