import 'package:connectivity_plus/connectivity_plus.dart';

/// Tiny wrapper so the rest of the app never touches the plugin directly.
class ConnectivityService {
  const ConnectivityService();

  Future<bool> isOnline() async {
    try {
      final results = await Connectivity().checkConnectivity();
      return results.any((result) => result != ConnectivityResult.none);
    } on Object {
      // If the plugin is unavailable (e.g. in tests) assume we are online.
      return true;
    }
  }
}
