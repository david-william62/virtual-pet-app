import 'package:flutter/foundation.dart';

/// User account model
@immutable
class UserModel {
  final String id;
  final String email;
  final String? displayName;
  final List<String> friends;
  final int currency;
  final String? petId;
  final DateTime createdAt;

  const UserModel({
    required this.id,
    required this.email,
    this.displayName,
    required this.friends,
    required this.currency,
    this.petId,
    required this.createdAt,
  });

  /// Create from JSON (Appwrite document)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['\$id'] as String? ?? json['id'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      friends: (json['friends'] as List<dynamic>?)?.cast<String>() ?? [],
      currency: json['currency'] as int? ?? 0,
      petId: json['petId'] as String?,
      createdAt: DateTime.parse(
        json['createdAt'] as String? ?? json['\$createdAt'] as String? ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  /// Convert to JSON for Appwrite
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'friends': friends,
      'currency': currency,
      'petId': petId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Add friend
  UserModel addFriend(String friendId) {
    if (friends.contains(friendId)) return this;
    return copyWith(friends: [...friends, friendId]);
  }

  /// Remove friend
  UserModel removeFriend(String friendId) {
    return copyWith(friends: friends.where((id) => id != friendId).toList());
  }

  /// Add currency
  UserModel addCurrency(int amount) {
    return copyWith(currency: currency + amount);
  }

  /// Spend currency
  UserModel spendCurrency(int amount) {
    if (currency < amount) {
      throw Exception('Insufficient currency');
    }
    return copyWith(currency: currency - amount);
  }

  /// Copy with modifications
  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    List<String>? friends,
    int? currency,
    String? petId,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      friends: friends ?? this.friends,
      currency: currency ?? this.currency,
      petId: petId ?? this.petId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, currency: $currency)';
  }
}
