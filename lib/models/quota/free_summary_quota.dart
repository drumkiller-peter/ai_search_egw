import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'free_summary_quota.freezed.dart';
part 'free_summary_quota.g.dart';

/// The signed-in account's free summary allowance, from
/// `GET account/free-summary-quota`.
///
/// Every account gets a few free summaries a day with tools marked
/// `isFree`; the count goes back to zero at midnight UTC ([resetsAt]). When the
/// request names a saved search and a tool, [regeneration] also says how many
/// free regenerations are left for that search and tool.
@freezed
abstract class FreeSummaryQuota with _$FreeSummaryQuota {
  const FreeSummaryQuota._();

  const factory FreeSummaryQuota({
    @IntOrStringConverter() @Default(0) int dailyLimit,
    @IntOrStringConverter() @Default(0) int used,

    /// Summaries generating right now; each one holds a slot until it ends.
    @IntOrStringConverter() @Default(0) int reserved,

    /// Daily slots that can be started now, as the server counts them.
    @NullableIntOrStringConverter() int? remaining,
    DateTime? resetsAt,
    RegenerationQuota? regeneration,
  }) = _FreeSummaryQuota;

  factory FreeSummaryQuota.fromJson(Map<String, dynamic> json) =>
      _$FreeSummaryQuotaFromJson(json);

  /// Daily slots left now: the server's [remaining], or worked out from the
  /// other counts when an older server leaves it out.
  int get slotsLeft => remaining ?? math.max(0, dailyLimit - used - reserved);

  /// Whether a summary can be made now for the search this quota was read
  /// for: the regeneration answer when there is one, else a free daily slot.
  bool get canGenerate => regeneration?.canGenerate ?? slotsLeft > 0;
}

/// Free regenerations for one saved search and the current free tool
/// configuration.
@freezed
abstract class RegenerationQuota with _$RegenerationQuota {
  const RegenerationQuota._();

  const factory RegenerationQuota({
    @IntOrStringConverter() @Default(0) int limit,
    @IntOrStringConverter() @Default(0) int used,
    @IntOrStringConverter() @Default(0) int reserved,
    @IntOrStringConverter() @Default(0) int remaining,

    /// Whether this search already has a summary from this tool.
    @Default(false) bool hasOriginal,

    /// Which allowance the next generation uses: `regeneration` or `daily`.
    @Default('') String nextAllowance,
    @Default(false) bool canGenerate,
  }) = _RegenerationQuota;

  factory RegenerationQuota.fromJson(Map<String, dynamic> json) =>
      _$RegenerationQuotaFromJson(json);

  /// The next generation is a free regeneration (it does not use a daily
  /// slot). Send `regenerationOnly: true` with it.
  bool get usesFreeRegeneration => nextAllowance == 'regeneration';
}

/// Reads an int the server may send as a number or a numeric string.
class IntOrStringConverter implements JsonConverter<int, Object?> {
  const IntOrStringConverter();

  @override
  int fromJson(Object? json) => _parseInt(json) ?? 0;

  @override
  Object? toJson(int object) => object;
}

/// [IntOrStringConverter] for a field that may be missing.
class NullableIntOrStringConverter implements JsonConverter<int?, Object?> {
  const NullableIntOrStringConverter();

  @override
  int? fromJson(Object? json) => _parseInt(json);

  @override
  Object? toJson(int? object) => object;
}

int? _parseInt(Object? json) {
  if (json is int) return json;
  if (json is num) return json.toInt();
  if (json is String) return int.tryParse(json.trim());
  return null;
}
