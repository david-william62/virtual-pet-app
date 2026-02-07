import 'package:appwrite/appwrite.dart';
import '../core/config/appwrite_config.dart';
import '../core/models/pet.dart';
import '../core/models/user_model.dart';
import 'appwrite_service.dart';

/// Database service for CRUD operations
class DatabaseService {
  final AppwriteService _appwrite = AppwriteService();

  // ========== User Operations ==========

  /// Create user document
  Future<UserModel> createUser(UserModel user) async {
    try {
      final doc = await _appwrite.databases.createDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.usersCollection,
        documentId: user.id,
        data: user.toJson(),
      );
      return UserModel.fromJson(doc.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get user by ID
  Future<UserModel?> getUser(String userId) async {
    try {
      final doc = await _appwrite.databases.getDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.usersCollection,
        documentId: userId,
      );
      return UserModel.fromJson(doc.data);
    } catch (e) {
      return null;
    }
  }

  /// Update user
  Future<UserModel> updateUser(UserModel user) async {
    try {
      final doc = await _appwrite.databases.updateDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.usersCollection,
        documentId: user.id,
        data: user.toJson(),
      );
      return UserModel.fromJson(doc.data);
    } catch (e) {
      rethrow;
    }
  }

  // ========== Pet Operations ==========

  /// Create pet document
  Future<Pet> createPet(Pet pet) async {
    try {
      final doc = await _appwrite.databases.createDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.petsCollection,
        documentId: pet.id,
        data: pet.toJson(),
      );
      return Pet.fromJson(doc.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get pet by ID
  Future<Pet?> getPet(String petId) async {
    try {
      final doc = await _appwrite.databases.getDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.petsCollection,
        documentId: petId,
      );
      return Pet.fromJson(doc.data);
    } catch (e) {
      return null;
    }
  }

  /// Get pet by owner ID
  Future<Pet?> getPetByOwner(String ownerId) async {
    try {
      final docs = await _appwrite.databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.petsCollection,
        queries: [
          Query.equal('ownerId', ownerId),
          Query.limit(1),
        ],
      );
      
      if (docs.documents.isEmpty) return null;
      return Pet.fromJson(docs.documents.first.data);
    } catch (e) {
      return null;
    }
  }

  /// Update pet
  Future<Pet> updatePet(Pet pet) async {
    try {
      final doc = await _appwrite.databases.updateDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.petsCollection,
        documentId: pet.id,
        data: pet.toJson(),
      );
      return Pet.fromJson(doc.data);
    } catch (e) {
      rethrow;
    }
  }

  // ========== Game Results ==========

  /// Save game result
  Future<void> saveGameResult({
    required String userId,
    required String gameId,
    required int score,
    required int coinsEarned,
  }) async {
    try {
      await _appwrite.databases.createDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.gameResultsCollection,
        documentId: ID.unique(),
        data: {
          'userId': userId,
          'gameId': gameId,
          'score': score,
          'coinsEarned': coinsEarned,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Get user's game results
  Future<List<Map<String, dynamic>>> getGameResults(String userId) async {
    try {
      final docs = await _appwrite.databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.gameResultsCollection,
        queries: [
          Query.equal('userId', userId),
          Query.orderDesc('timestamp'),
          Query.limit(50),
        ],
      );
      
      return docs.documents.map((doc) => doc.data).toList();
    } catch (e) {
      return [];
    }
  }

  // ========== Leaderboard ==========

  /// Get leaderboard for a specific game
  Future<List<Map<String, dynamic>>> getLeaderboard(String gameId, {int limit = 100}) async {
    try {
      final docs = await _appwrite.databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.gameResultsCollection,
        queries: [
          Query.equal('gameId', gameId),
          Query.orderDesc('score'),
          Query.limit(limit),
        ],
      );
      
      return docs.documents.map((doc) => doc.data).toList();
    } catch (e) {
      return [];
    }
  }
}
