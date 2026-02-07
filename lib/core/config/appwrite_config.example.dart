/// Appwrite backend configuration
/// 
/// IMPORTANT: This is an example file. Copy this to appwrite_config.dart and fill in your actual values.
/// DO NOT commit appwrite_config.dart to version control!
class AppwriteConfig {
  // Appwrite Server Configuration
  // Get these values from your Appwrite console: https://cloud.appwrite.io/console
  static const String endpoint = 'https://cloud.appwrite.io/v1'; // Your Appwrite endpoint
  static const String projectId = 'YOUR_PROJECT_ID_HERE'; // Your Appwrite project ID
  
  // Database
  static const String databaseId = 'virtual_pet_db'; // Your database ID
  
  // Collections
  // Create these collections in your Appwrite console and replace with actual IDs
  static const String usersCollection = 'users';
  static const String petsCollection = 'pets';
  static const String inventoryCollection = 'inventory';
  static const String gameResultsCollection = 'game_results';
  static const String friendRequestsCollection = 'friend_requests';
  static const String tradesCollection = 'trades';
  static const String leaderboardsCollection = 'leaderboards';
  static const String eventsCollection = 'events';
  static const String challengesCollection = 'challenges';
  
  // Storage
  // Create this bucket in your Appwrite console and replace with actual ID
  static const String assetsBucket = 'assets';
  
  // Functions
  // Create these functions in your Appwrite console and replace with actual IDs
  static const String matchmakingFunction = 'matchmaking';
  static const String leaderboardResetFunction = 'leaderboard_reset';
  static const String notificationTriggerFunction = 'notification_trigger';
  static const String challengeGeneratorFunction = 'daily_challenge_generator';
}
