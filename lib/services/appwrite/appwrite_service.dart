import 'package:appwrite/appwrite.dart';
import '../../core/constants/appwrite_config.dart';

class AppwriteService {
  static late Client _client;
  static late Account _account;
  static late TablesDB _tablesDb;
  static late Realtime _realtime;

  static Client get client => _client;
  static Account get account => _account;
  static TablesDB get tablesDb => _tablesDb;
  static Realtime get realtime => _realtime;

  static void init() {
    _client = Client()
      ..setEndpoint(AppwriteConfig.endpoint)
      ..setProject(AppwriteConfig.projectId);

    _account = Account(_client);
    _tablesDb = TablesDB(_client);
    _realtime = Realtime(_client);
  }
}
