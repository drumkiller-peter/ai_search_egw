import 'dart:convert';

import 'package:ai_search/models/quota/free_summary_quota.dart';
import 'package:dio/dio.dart';

/// A summary request the server refused before writing any summary text.
///
/// - 402: a paid tool needs credits ([needsCredits]).
/// - 409: a request sent as a free regeneration would now use a daily slot
///   ([isCostChanged]); refresh the quota and show the new cost.
/// - 429: the free allowance is used up ([isQuotaExhausted]) or briefly held
///   by a summary in progress ([isBusy]). [quota] carries the current counts.
class SummaryDeniedException implements Exception {
  const SummaryDeniedException({
    required this.statusCode,
    this.code,
    this.detail,
    this.quota,
    this.retryAfter,
  });

  static const quotaExhaustedCode = 'free_summary_quota_exhausted';
  static const quotaBusyCode = 'free_summary_quota_busy';

  final int statusCode;

  /// The Problem Details `code`, e.g. [quotaExhaustedCode].
  final String? code;

  /// The server's own sentence for the refusal.
  final String? detail;
  final FreeSummaryQuota? quota;

  /// From the `Retry-After` header: until the daily reset, or a short wait when
  /// [isBusy].
  final Duration? retryAfter;

  bool get needsCredits => statusCode == 402;
  bool get isCostChanged => statusCode == 409;
  bool get isBusy => statusCode == 429 && code == quotaBusyCode;
  bool get isQuotaExhausted => statusCode == 429 && !isBusy;

  static const _handledStatuses = {402, 409, 429};

  /// The refusal carried by [e], or null when [e] is some other failure.
  static SummaryDeniedException? fromDioException(DioException e) {
    final response = e.response;
    final status = response?.statusCode;
    if (response == null || status == null) return null;
    if (!_handledStatuses.contains(status)) return null;

    final body = _bodyAsMap(response.data);
    final quotaJson = body?['quota'];
    FreeSummaryQuota? quota;
    if (quotaJson is Map) {
      try {
        quota = FreeSummaryQuota.fromJson(Map<String, dynamic>.from(quotaJson));
      } catch (_) {
        quota = null;
      }
    }
    final retrySeconds = int.tryParse(
      response.headers.value('retry-after')?.trim() ?? '',
    );

    return SummaryDeniedException(
      statusCode: status,
      code: body?['code'] as String?,
      detail: body?['detail'] as String?,
      quota: quota,
      retryAfter: retrySeconds == null ? null : Duration(seconds: retrySeconds),
    );
  }

  static Map<String, dynamic>? _bodyAsMap(Object? data) {
    if (data is Map) return Map<String, dynamic>.from(data);
    if (data is String && data.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  String toString() =>
      'SummaryDeniedException($statusCode${code == null ? '' : ', $code'})';
}
