/// App-wide switches for the mock backend. Everything here is mock-only.
abstract final class AppConfig {
  /// Base URL of the fake API. Never reached: the Dio mock adapter answers.
  static const String mockBaseUrl = 'https://mock.notice101.app';

  /// Local JSON file that backs the mock API.
  static const String mockAssetPath = 'assets/mock/notices.json';

  /// How long GET /notices takes. 5 s so the skeleton is clearly visible.
  static const Duration loadLatency = Duration(seconds: 5);

  /// How long POST calls (mark read / mark all read) take.
  static const Duration saveLatency = Duration(milliseconds: 600);

  /// Set to `false` to make the mock API return no notices (Empty state).
  static const bool mockReturnsNotices = true;

  /// When `true` the mock API fails like a real one while the device is
  /// offline, so switching on airplane mode shows the Error state.
  static const bool simulateOfflineFailure = true;
}
