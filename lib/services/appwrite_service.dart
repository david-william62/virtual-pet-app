import 'package:appwrite/appwrite.dart';
import '../core/config/appwrite_config.dart';

/// Singleton service for Appwrite client initialization
class AppwriteService {
  static final AppwriteService _instance = AppwriteService._internal();
  factory AppwriteService() => _instance;
  AppwriteService._internal();

  late final Client _client;
  late final Account _account;
  late final Databases _databases;
  late final Realtime _realtime;
  late final Functions _functions;
  late final Storage _storage;

  /// Initialize Appwrite client
  void initialize() {
    _client = Client()
        .setEndpoint(AppwriteConfig.endpoint)
        .setProject(AppwriteConfig.projectId)
        .setSelfSigned(status: true); // Only for development

    _account = Account(_client);
    _databases = Databases(_client);
    _realtime = Realtime(_client);
    _functions = Functions(_client);
    _storage = Storage(_client);
  }

  // Getters
  Client get client => _client;
  Account get account => _account;
  Databases get databases => _databases;
  Realtime get realtime => _realtime;
  Functions get functions => _functions;
  Storage get storage => _storage;
}
