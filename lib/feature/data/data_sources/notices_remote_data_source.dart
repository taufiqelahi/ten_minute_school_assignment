import 'package:dio/dio.dart';
import 'package:school_notice/feature/data/dto/notice_dto.dart';

/// Talks to the (mock) HTTP API through Dio.
class NoticesRemoteDataSource {
  NoticesRemoteDataSource(this._dio);

  final Dio _dio;

  Future<NoticesResponseDto> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<void> markRead(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  Future<void> markUnread(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
  }

  Future<int> markAllRead() async {
    final response =
        await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return (response.data?['updated'] as num?)?.toInt() ?? 0;
  }
}
