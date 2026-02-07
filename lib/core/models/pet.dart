import 'package:flutter/foundation.dart';
import 'pet_state.dart';
import 'pet_stats.dart';

/// Complete pet model combining state and stats
@immutable
class Pet {
  final String id;
  final String ownerId;
  final String name;
  final PetState state;
  final PetStats stats;
  final String? favoriteFoodId;
  final DateTime createdAt;

  const Pet({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.state,
    required this.stats,
    this.favoriteFoodId,
    required this.createdAt,
  });

  /// Create new pet
  factory Pet.create({
    required String id,
    required String ownerId,
    required String name,
  }) {
    return Pet(
      id: id,
      ownerId: ownerId,
      name: name,
      state: PetState.initial(),
      stats: PetStats.initial(),
      createdAt: DateTime.now(),
    );
  }

  /// Create from JSON (Appwrite document)
  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json['\$id'] as String? ?? json['id'] as String,
      ownerId: json['ownerId'] as String,
      name: json['name'] as String,
      state: PetState.fromJson(json['state'] as Map<String, dynamic>? ?? {}),
      stats: PetStats.fromJson(json['stats'] as Map<String, dynamic>? ?? {}),
      favoriteFoodId: json['favoriteFoodId'] as String?,
      createdAt: DateTime.parse(
        json['createdAt'] as String? ?? json['\$createdAt'] as String? ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  /// Convert to JSON for Appwrite
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ownerId': ownerId,
      'name': name,
      'state': state.toJson(),
      'stats': stats.toJson(),
      'favoriteFoodId': favoriteFoodId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Update state
  Pet updateState(PetState newState) {
    return copyWith(state: newState);
  }

  /// Update stats
  Pet updateStats(PetStats newStats) {
    return copyWith(stats: newStats);
  }

  /// Copy with modifications
  Pet copyWith({
    String? id,
    String? ownerId,
    String? name,
    PetState? state,
    PetStats? stats,
    String? favoriteFoodId,
    DateTime? createdAt,
  }) {
    return Pet(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      state: state ?? this.state,
      stats: stats ?? this.stats,
      favoriteFoodId: favoriteFoodId ?? this.favoriteFoodId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Pet && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Pet(id: $id, name: $name, owner: $ownerId)';
  }
}
