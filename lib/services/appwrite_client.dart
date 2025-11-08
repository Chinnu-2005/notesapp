import 'package:appwrite/appwrite.dart';
import '../config/environment.dart';

class AppwriteClient {
  static AppwriteClient? _instance;
  late Client _client;
  late Account _account;
  late Databases _databases;

  AppwriteClient._() {
    _client = Client()
        .setEndpoint(Environment.appwritePublicEndpoint)
        .setProject(Environment.appwriteProjectId)
        .setSelfSigned(status: true); // For development
    
    _account = Account(_client);
    _databases = Databases(_client);
  }

  static AppwriteClient get instance {
    _instance ??= AppwriteClient._();
    return _instance!;
  }

  Account get account => _account;
  Databases get databases => _databases;
}