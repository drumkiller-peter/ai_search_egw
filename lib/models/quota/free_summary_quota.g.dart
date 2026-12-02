// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'free_summary_quota.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FreeSummaryQuota _$FreeSummaryQuotaFromJson(Map<String, dynamic> json) =>
    _FreeSummaryQuota(
      dailyLimit: json['dailyLimit'] == null
          ? 0
          : const IntOrStringConverter().fromJson(json['dailyLimit']),
      used: json['used'] == null
          ? 0
          : const IntOrStringConverter().fromJson(json['used']),
      reserved: json['reserved'] == null
          ? 0
          : const IntOrStringConverter().fromJson(json['reserved']),
      remaining: const NullableIntOrStringConverter().fromJson(
        json['remaining'],
      ),
      resetsAt: json['resetsAt'] == null
          ? null
          : DateTime.parse(json['resetsAt'] as String),
      regeneration: json['regeneration'] == null
          ? null
          : RegenerationQuota.fromJson(
              json['regeneration'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$FreeSummaryQuotaToJson(
  _FreeSummaryQuota instance,
) => <String, dynamic>{
  'dailyLimit': const IntOrStringConverter().toJson(instance.dailyLimit),
  'used': const IntOrStringConverter().toJson(instance.used),
  'reserved': const IntOrStringConverter().toJson(instance.reserved),
  'remaining': const NullableIntOrStringConverter().toJson(instance.remaining),
  'resetsAt': instance.resetsAt?.toIso8601String(),
  'regeneration': instance.regeneration,
};

_RegenerationQuota _$RegenerationQuotaFromJson(Map<String, dynamic> json) =>
    _RegenerationQuota(
      limit: json['limit'] == null
          ? 0
          : const IntOrStringConverter().fromJson(json['limit']),
      used: json['used'] == null
          ? 0
          : const IntOrStringConverter().fromJson(json['used']),
      reserved: json['reserved'] == null
          ? 0
          : const IntOrStringConverter().fromJson(json['reserved']),
      remaining: json['remaining'] == null
          ? 0
          : const IntOrStringConverter().fromJson(json['remaining']),
      hasOriginal: json['hasOriginal'] as bool? ?? false,
      nextAllowance: json['nextAllowance'] as String? ?? '',
      canGenerate: json['canGenerate'] as bool? ?? false,
    );

Map<String, dynamic> _$RegenerationQuotaToJson(_RegenerationQuota instance) =>
    <String, dynamic>{
      'limit': const IntOrStringConverter().toJson(instance.limit),
      'used': const IntOrStringConverter().toJson(instance.used),
      'reserved': const IntOrStringConverter().toJson(instance.reserved),
      'remaining': const IntOrStringConverter().toJson(instance.remaining),
      'hasOriginal': instance.hasOriginal,
      'nextAllowance': instance.nextAllowance,
      'canGenerate': instance.canGenerate,
    };
