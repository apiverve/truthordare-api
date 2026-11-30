/// Response models for the Truth or Dare API.

/// API Response wrapper.
class TruthordareResponse {
  final String status;
  final dynamic error;
  final TruthordareData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TruthordareResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TruthordareResponse.fromJson(Map<String, dynamic> json) => TruthordareResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TruthordareData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Truth or Dare API.

class TruthordareData {
  String? type;
  String? prompt;

  TruthordareData({
    this.type,
    this.prompt,
  });

  factory TruthordareData.fromJson(Map<String, dynamic> json) => TruthordareData(
      type: json['type'],
      prompt: json['prompt'],
    );
}

class TruthordareRequest {
  String? type;
  bool? adult;

  TruthordareRequest({
    this.type,
    this.adult,
  });

  Map<String, dynamic> toJson() => {
      if (type != null) 'type': type,
      if (adult != null) 'adult': adult,
    };
}
