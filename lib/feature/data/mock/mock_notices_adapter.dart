import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:school_notice/core/config/app_config.dart';

/// A fake backend plugged into Dio. It answers after a delay, keeps the read
/// flags in memory, and can be told to fail once (see the debug switch).
///
/// GET  /notices[?filter=unread]  -> { server_time, notices: [...] }
/// POST /notices/{id}/read        -> { id, is_read: true }
/// POST /notices/{id}/unread      -> { id, is_read: false }   (extra, for swipe)
/// POST /notices/read-all         -> { updated: <count> }
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({
    required this.isOnline,
    required this.consumeLoadFailure,
    required this.consumeSaveFailure,
    this.loadLatency = AppConfig.loadLatency,
    this.saveLatency = AppConfig.saveLatency,
  });

  final Future<bool> Function() isOnline;
  final bool Function() consumeLoadFailure;
  final bool Function() consumeSaveFailure;
  final Duration loadLatency;
  final Duration saveLatency;

  static final _singleReadPath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  List<Map<String, dynamic>>? _store;
  String _serverTime = DateTime.now().toUtc().toIso8601String();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method.toUpperCase() == 'GET';
    await Future<void>.delayed(isGet ? loadLatency : saveLatency);

    if (AppConfig.simulateOfflineFailure && !await isOnline()) {
      throw _connectionError(options);
    }

    final path = options.uri.path;

    if (isGet) {
      if (consumeLoadFailure()) throw _connectionError(options);
      if (path == '/notices') return _list(options);
      return _json(404, {'error': 'not_found'});
    }

    if (consumeSaveFailure()) return _json(500, {'error': 'save_failed'});
    if (path == '/notices/read-all') return _readAll();

    final match = _singleReadPath.firstMatch(path);
    if (match != null) {
      return _setRead(match.group(1)!, isRead: match.group(2) == 'read');
    }
    return _json(404, {'error': 'not_found'});
  }

  Future<ResponseBody> _list(RequestOptions options) async {
    final store = await _ensureStore();
    final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
    final items = [
      for (final notice in store)
        if (!unreadOnly || notice['is_read'] == false) notice,
    ];
    return _json(200, {'server_time': _serverTime, 'notices': items});
  }

  Future<ResponseBody> _setRead(String id, {required bool isRead}) async {
    final store = await _ensureStore();
    for (final notice in store) {
      if (notice['id'] == id) {
        notice['is_read'] = isRead;
        return _json(200, {'id': id, 'is_read': isRead});
      }
    }
    return _json(404, {'error': 'not_found'});
  }

  Future<ResponseBody> _readAll() async {
    final store = await _ensureStore();
    var updated = 0;
    for (final notice in store) {
      if (notice['is_read'] != true) {
        notice['is_read'] = true;
        updated++;
      }
    }
    return _json(200, {'updated': updated});
  }

  Future<List<Map<String, dynamic>>> _ensureStore() async {
    final cached = _store;
    if (cached != null) return cached;

    final raw = await rootBundle.loadString(AppConfig.mockAssetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    _serverTime = decoded['server_time'] as String? ?? _serverTime;
    final seed = [
      for (final item in decoded['notices'] as List<dynamic>)
        Map<String, dynamic>.from(item as Map<String, dynamic>),
    ];

    // EMPTY STATE: comment out the next line (or set
    // AppConfig.mockReturnsNotices = false) to make the API return nothing.
    return _store = AppConfig.mockReturnsNotices ? seed : <Map<String, dynamic>>[];
  }

  ResponseBody _json(int status, Object body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  DioException _connectionError(RequestOptions options) {
    return DioException.connectionError(
      requestOptions: options,
      reason: 'No connection (mock)',
    );
  }

  @override
  void close({bool force = false}) {}
}
