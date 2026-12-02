import 'package:ai_search/ai_search.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FreeSummaryQuota.fromJson', () {
    test('reads the documented response with regeneration', () {
      final quota = FreeSummaryQuota.fromJson({
        'dailyLimit': 5,
        'used': 5,
        'reserved': 0,
        'remaining': 0,
        'resetsAt': '2026-11-24T00:00:00Z',
        'regeneration': {
          'limit': 5,
          'used': 2,
          'reserved': 0,
          'remaining': 3,
          'hasOriginal': true,
          'nextAllowance': 'regeneration',
          'canGenerate': true,
        },
      });

      expect(quota.dailyLimit, 5);
      expect(quota.slotsLeft, 0);
      expect(quota.resetsAt, DateTime.utc(2026, 11, 24));
      expect(quota.regeneration?.remaining, 3);
      expect(quota.regeneration?.usesFreeRegeneration, isTrue);
      // Daily slots are gone, but a free regeneration is still possible.
      expect(quota.canGenerate, isTrue);
    });

    test('accepts numbers sent as strings', () {
      final quota = FreeSummaryQuota.fromJson({
        'dailyLimit': '5',
        'used': '1',
        'reserved': '1',
        'remaining': '3',
        'resetsAt': '2026-11-24T00:00:00Z',
      });

      expect(quota.dailyLimit, 5);
      expect(quota.used, 1);
      expect(quota.slotsLeft, 3);
      expect(quota.regeneration, isNull);
    });

    test('works out the slots left when remaining is missing', () {
      final quota = FreeSummaryQuota.fromJson({
        'dailyLimit': 5,
        'used': 3,
        'reserved': 1,
        'resetsAt': '2026-11-24T00:00:00Z',
      });

      expect(quota.remaining, isNull);
      expect(quota.slotsLeft, 1);
      expect(quota.canGenerate, isTrue);
    });

    test('never reports negative slots', () {
      final quota = FreeSummaryQuota.fromJson({
        'dailyLimit': 5,
        'used': 5,
        'reserved': 2,
        'resetsAt': '2026-11-24T00:00:00Z',
      });

      expect(quota.slotsLeft, 0);
      expect(quota.canGenerate, isFalse);
    });

    test('the regeneration answer wins over daily slots', () {
      final quota = FreeSummaryQuota.fromJson({
        'dailyLimit': 5,
        'used': 0,
        'reserved': 0,
        'remaining': 5,
        'resetsAt': '2026-11-24T00:00:00Z',
        'regeneration': {
          'limit': 5,
          'used': 5,
          'reserved': 0,
          'remaining': 0,
          'hasOriginal': true,
          'nextAllowance': 'daily',
          'canGenerate': true,
        },
      });

      expect(quota.regeneration?.usesFreeRegeneration, isFalse);
      expect(quota.canGenerate, isTrue);
    });
  });

  group('SummaryDeniedException.fromDioException', () {
    DioException errorWith(int status, Object? data, {String? retryAfter}) {
      final options = RequestOptions(path: 'search-history/X/summary');
      return DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: options,
          statusCode: status,
          data: data,
          headers: Headers.fromMap({
            if (retryAfter != null) 'retry-after': [retryAfter],
          }),
        ),
      );
    }

    test('reads the documented 429 Problem Details', () {
      final e = SummaryDeniedException.fromDioException(
        errorWith(429, {
          'status': 429,
          'detail': 'Your daily free summary allowance is exhausted.',
          'code': 'free_summary_quota_exhausted',
          'quota': {
            'dailyLimit': 5,
            'used': 5,
            'reserved': 0,
            'remaining': 0,
            'resetsAt': '2026-11-24T00:00:00Z',
            'regeneration': {
              'limit': 5,
              'used': 5,
              'reserved': 0,
              'remaining': 0,
              'hasOriginal': true,
              'nextAllowance': 'daily',
              'canGenerate': false,
            },
          },
        }, retryAfter: '3600'),
      );

      expect(e, isNotNull);
      expect(e!.isQuotaExhausted, isTrue);
      expect(e.isBusy, isFalse);
      expect(e.code, SummaryDeniedException.quotaExhaustedCode);
      expect(e.quota?.canGenerate, isFalse);
      expect(e.retryAfter, const Duration(hours: 1));
    });

    test('reads a body that arrived as a string', () {
      final e = SummaryDeniedException.fromDioException(
        errorWith(
          429,
          '{"status":429,"code":"free_summary_quota_busy"}',
          retryAfter: '5',
        ),
      );

      expect(e?.isBusy, isTrue);
      expect(e?.isQuotaExhausted, isFalse);
      expect(e?.retryAfter, const Duration(seconds: 5));
    });

    test('tells 402 and 409 apart', () {
      expect(
        SummaryDeniedException.fromDioException(
          errorWith(402, null),
        )?.needsCredits,
        isTrue,
      );
      expect(
        SummaryDeniedException.fromDioException(
          errorWith(409, ''),
        )?.isCostChanged,
        isTrue,
      );
    });

    test('ignores other failures', () {
      expect(
        SummaryDeniedException.fromDioException(errorWith(500, null)),
        isNull,
      );
      expect(
        SummaryDeniedException.fromDioException(errorWith(503, null)),
        isNull,
      );
      expect(
        SummaryDeniedException.fromDioException(
          DioException(
            requestOptions: RequestOptions(path: 'x'),
            type: DioExceptionType.connectionTimeout,
          ),
        ),
        isNull,
      );
    });
  });
}
