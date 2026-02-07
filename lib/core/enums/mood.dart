/// Mood states derived from pet's current state values
enum Mood {
  happy,
  sad,
  sick,
  tired,
  neutral;

  /// Get mood from pet state values
  static Mood fromPetState({
    required int hunger,
    required int happiness,
    required int health,
    required int energy,
  }) {
    // Priority order: sick > sad > tired > happy > neutral
    if (health < 40) return Mood.sick;
    if (hunger < 30) return Mood.sad;
    if (energy < 20) return Mood.tired;
    if (happiness > 70) return Mood.happy;
    return Mood.neutral;
  }

  /// Get animation speed multiplier based on mood
  double get animationSpeed {
    switch (this) {
      case Mood.happy:
        return 1.2;
      case Mood.sick:
        return 0.6;
      case Mood.tired:
        return 0.7;
      case Mood.sad:
        return 0.8;
      case Mood.neutral:
        return 1.0;
    }
  }

  /// Get animation file path for this mood
  String get animationPath {
    switch (this) {
      case Mood.happy:
        return 'assets/animations/pet_happy.json';
      case Mood.sad:
        return 'assets/animations/pet_sad.json';
      case Mood.sick:
        return 'assets/animations/pet_sick.json';
      case Mood.tired:
        return 'assets/animations/pet_tired.json';
      case Mood.neutral:
        return 'assets/animations/pet_neutral.json';
    }
  }
}
