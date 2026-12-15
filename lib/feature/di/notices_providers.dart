import 'package:dio/dio.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:school_notice/core/config/app_config.dart';
import 'package:school_notice/core/debug/debug_switch.dart';
import 'package:school_notice/core/network/connectivity_service.dart';
import 'package:school_notice/core/storage/shared_preferences_provider.dart';
import 'package:school_notice/feature/data/data_sources/notices_remote_data_source.dart';
import 'package:school_notice/feature/data/data_sources/read_state_local_data_source.dart';
import 'package:school_notice/feature/data/mock/mock_notices_adapter.dart';
import 'package:school_notice/feature/data/repositories/notices_repository_impl.dart';
import 'package:school_notice/feature/domain/repositories/notices_repository.dart';

part 'notices_providers.g.dart';

/// Composition root for the notices feature. This is the only place where the
/// data layer is wired up; screens only see the domain `NoticesRepository`.

@Riverpod(keepAlive: true)
Dio noticesDio(Ref ref) {
  final debugSwitch = ref.read(debugSwitchProvider.notifier);
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.mockBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.httpClientAdapter = MockNoticesAdapter(
    isOnline: const ConnectivityService().isOnline,
    consumeLoadFailure: debugSwitch.consumeLoadFailure,
    consumeSaveFailure: debugSwitch.consumeSaveFailure,
  );
  return dio;
}

@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) {
  return NoticesRepositoryImpl(
    remote: NoticesRemoteDataSource(ref.watch(noticesDioProvider)),
    local: ReadStateLocalDataSource(ref.watch(sharedPreferencesProvider)),
  );
}
