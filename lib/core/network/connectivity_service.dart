import 'dart:io';

import 'package:flutter/foundation.dart';

/// Checks real internet reachability with a DNS lookup instead of trusting the
/// platform's connectivity flag (which can be wrong on emulators/simulators).
class ConnectivityService {
  const ConnectivityService();

  static const _hosts = ['example.com', 'google.com'];

  Future<bool> isOnline() async {
    if (kIsWeb) return true;

    for (final host in _hosts) {
      try {
        final result = await InternetAddress.lookup(host)
            .timeout(const Duration(seconds: 3));
        if (result.isNotEmpty && result.first.rawAddress.isNotEmpty) {
          return true;
        }
      } on Object {
        // Try the next host.
      }
    }
    debugPrint('ConnectivityService: device appears to be offline');
    return false;
  }
}