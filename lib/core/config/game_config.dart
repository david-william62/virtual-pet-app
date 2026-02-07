/// Game balance and configuration
class GameConfig {
  // Pet State Decay Rates (per minute)
  static const int hungerDecayRate = 1;
  static const int energyDecayRate = 1;
  static const int healthDecayRateWhenHungry = 2;
  
  // Decay intervals
  static const Duration decayInterval = Duration(minutes: 1);
  
  // Feeding Rules
  static const int overfeedingThreshold = 90;
  static const int overfeedingHealthPenalty = 5;
  static const int lowHungerThreshold = 30;
  
  // Mood Thresholds
  static const int sickHealthThreshold = 40;
  static const int sadHungerThreshold = 30;
  static const int tiredEnergyThreshold = 20;
  static const int happyHappinessThreshold = 70;
  
  // Interaction Effects
  static const int tapHappinessBonus = 2;
  static const int longPressHappinessBonus = 5;
  static const int swipeHappinessBonus = 3;
  static const int shakeEnergyLoss = 5;
  static const int shakeHappinessBonus = 8;
  
  // Mini-game Cooldowns (seconds)
  static const int defaultGameCooldown = 300; // 5 minutes
  
  // Currency Rewards
  static const int dailyChallengeReward = 100;
  static const int friendVisitReward = 10;
  
  // Notification Limits
  static const int maxNotificationsPerDay = 3;
  
  // Trading
  static const int tradeCooldownSeconds = 3600; // 1 hour
  
  // Leaderboard
  static const Duration leaderboardResetInterval = Duration(days: 7);
  
  // Daily Challenge Reset
  static const Duration challengeResetInterval = Duration(hours: 24);
}
