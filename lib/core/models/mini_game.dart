import 'package:flutter/foundation.dart';

/// Mini-game difficulty levels
enum GameDifficulty {
  easy,
  medium,
  hard,
  expert;
}

/// Unified mini-game definition
@immutable
class MiniGame {
  final String id;
  final String name;
  final int durationSeconds;
  final GameDifficulty difficultyLevel;
  final int energyCost;
  final int cooldownSeconds;
  final String description;

  const MiniGame({
    required this.id,
    required this.name,
    required this.durationSeconds,
    required this.difficultyLevel,
    required this.energyCost,
    required this.cooldownSeconds,
    required this.description,
  });

  /// Calculate reward based on performance (0.0 - 1.0)
  int calculateReward(double performance) {
    final baseReward = switch (difficultyLevel) {
      GameDifficulty.easy => 10,
      GameDifficulty.medium => 20,
      GameDifficulty.hard => 35,
      GameDifficulty.expert => 50,
    };
    return (baseReward * performance).round();
  }

  /// Calculate happiness bonus based on performance
  int calculateHappinessBonus(double performance) {
    final baseHappiness = switch (difficultyLevel) {
      GameDifficulty.easy => 5,
      GameDifficulty.medium => 10,
      GameDifficulty.hard => 15,
      GameDifficulty.expert => 20,
    };
    return (baseHappiness * performance).round();
  }

  /// Create from JSON
  factory MiniGame.fromJson(Map<String, dynamic> json) {
    return MiniGame(
      id: json['id'] as String,
      name: json['name'] as String,
      durationSeconds: json['durationSeconds'] as int,
      difficultyLevel: GameDifficulty.values.firstWhere(
        (d) => d.name == json['difficultyLevel'],
        orElse: () => GameDifficulty.medium,
      ),
      energyCost: json['energyCost'] as int,
      cooldownSeconds: json['cooldownSeconds'] as int,
      description: json['description'] as String,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'durationSeconds': durationSeconds,
      'difficultyLevel': difficultyLevel.name,
      'energyCost': energyCost,
      'cooldownSeconds': cooldownSeconds,
      'description': description,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MiniGame && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

/// Predefined mini-games
class MiniGames {
  static const reactionGame = MiniGame(
    id: 'reaction',
    name: 'Reaction Game',
    durationSeconds: 30,
    difficultyLevel: GameDifficulty.easy,
    energyCost: 10,
    cooldownSeconds: 300, // 5 minutes
    description: 'Tap highlighted zones before timeout!',
  );

  static const memoryMatch = MiniGame(
    id: 'memory_match',
    name: 'Memory Match',
    durationSeconds: 60,
    difficultyLevel: GameDifficulty.medium,
    energyCost: 15,
    cooldownSeconds: 600, // 10 minutes
    description: 'Match pairs of cards!',
  );

  static const obstacleDodge = MiniGame(
    id: 'obstacle_dodge',
    name: 'Obstacle Dodge',
    durationSeconds: 45,
    difficultyLevel: GameDifficulty.medium,
    energyCost: 20,
    cooldownSeconds: 600,
    description: 'Swipe to avoid falling objects!',
  );

  static const tugGame = MiniGame(
    id: 'tug_game',
    name: 'Tug of War',
    durationSeconds: 20,
    difficultyLevel: GameDifficulty.easy,
    energyCost: 15,
    cooldownSeconds: 900, // 15 minutes
    description: 'Tap rapidly to increase strength!',
  );

  static const logicPuzzle = MiniGame(
    id: 'logic_puzzle',
    name: 'Logic Puzzle',
    durationSeconds: 90,
    difficultyLevel: GameDifficulty.hard,
    energyCost: 10,
    cooldownSeconds: 900,
    description: 'Solve the puzzle to boost intelligence!',
  );

  static const jumpTiming = MiniGame(
    id: 'jump_timing',
    name: 'Jump Timing',
    durationSeconds: 40,
    difficultyLevel: GameDifficulty.medium,
    energyCost: 20,
    cooldownSeconds: 900,
    description: 'Time your jumps perfectly for agility!',
  );

  static List<MiniGame> get all => [
        reactionGame,
        memoryMatch,
        obstacleDodge,
        tugGame,
        logicPuzzle,
        jumpTiming,
      ];

  static List<MiniGame> get trainingGames => [
        tugGame,
        logicPuzzle,
        jumpTiming,
      ];

  static List<MiniGame> get casualGames => [
        reactionGame,
        memoryMatch,
        obstacleDodge,
      ];
}
