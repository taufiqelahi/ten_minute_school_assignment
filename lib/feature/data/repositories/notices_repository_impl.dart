import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:school_notice/feature/data/data_sources/notices_remote_data_source.dart';
import 'package:school_notice/feature/data/data_sources/read_state_local_data_source.dart';
import 'package:school_notice/feature/domain/entities/notice_feed.dart';
import 'package:school_notice/feature/domain/failures/notices_failure.dart';
import 'package:school_notice/feature/domain/repositories/notices_repository.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required NoticesRemoteDataSource remote,
    required ReadStateLocalDataSource local,
  })  : _remote = remote,
        _local = local;

  final NoticesRemoteDataSource _remote;
  final ReadStateLocalDataSource _local;

  /// Ids from the last full fetch, used to persist "mark all read" locally.
  List<String> _knownIds = const [];

  @override
  Future<NoticeFeed> fetchNotices({bool unreadOnly = false}) {
    return _guard(() async {
      final response = await _remote.getNotices(unreadOnly: unreadOnly);
      final overrides = _local.load();

      // The server memory resets on every app start, so the locally saved
      // read flags win over what the mock API returns.
      final notices = [
        for (final dto in response.notices)
          dto.toEntity(isRead: overrides[dto.id] ?? dto.isRead),
      ];
      if (!unreadOnly) _knownIds = [for (final n in notices) n.id];

      return NoticeFeed(
        serverTime: response.serverTime,
        notices: [
          for (final notice in notices)
            if (!unreadOnly || !notice.isRead) notice,
        ],
      );
    });
  }

  @override
  Future<void> setRead(String id, {required bool isRead}) {
    return _guard(() async {
      if (isRead) {
        await _remote.markRead(id);
      } else {
        await _remote.markUnread(id);
      }
      await _local.setRead(id, isRead: isRead);
    });
  }

  @override
  Future<int> markAllRead() {
    return _guard(() async {
      final updated = await _remote.markAllRead();
      await _local.setMany(_knownIds, isRead: true);
      return updated;
    });
  }

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on DioException catch (error) {
      throw switch (error.type) {
        DioExceptionType.connectionError ||
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout =>
        const NetworkFailure(),
        DioExceptionType.badResponse => const ServerFailure(),
        _ => const UnknownFailure(),
      };
    } on NoticesFailure {
      rethrow;
    } on Object catch (error, stackTrace) {
      debugPrint('NoticesRepository unexpected error: $error\n$stackTrace');
      throw const UnknownFailure();
    }
  }
}