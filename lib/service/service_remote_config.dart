import 'package:firebase_remote_config/firebase_remote_config.dart';


class RemoteConfigService {
  // Step 1: Static instance
  static final RemoteConfigService _instance = RemoteConfigService._internal();

  // Step 2: Private constructor
  RemoteConfigService._internal();

  // Step 3: Public factory
  factory RemoteConfigService() {
    return _instance;
  }

  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;

  Future<void> initialize() async {
    await _remoteConfig.setDefaults({
      'roboflow_api_key': '',
    });
    await _remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(minutes: 1),
      minimumFetchInterval: const Duration(hours: 1),
    ));
    await _remoteConfig.fetchAndActivate();
  }

  String get roboflowApiKey => _remoteConfig.getString('roboflow_api_key');
}
