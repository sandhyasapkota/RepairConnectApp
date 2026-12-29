class CustomerHomeData {
  const CustomerHomeData({
    required this.customer,
    required this.location,
    required this.snapshotAt,
    required this.categories,
    required this.activeRepair,
    required this.quoteSummary,
  });

  final CustomerProfile customer;
  final CustomerLocation location;
  final DateTime snapshotAt;
  final List<RepairCategory> categories;
  final ActiveRepair activeRepair;
  final QuoteSummary quoteSummary;

  factory CustomerHomeData.fromJson(Map<String, Object?> json) {
    return CustomerHomeData(
      customer: CustomerProfile.fromJson(_asJsonMap(json['customer'])),
      location: CustomerLocation.fromJson(_asJsonMap(json['location'])),
      snapshotAt: DateTime.parse(json['snapshot_at'] as String),
      categories: (json['categories'] as List<Object?>)
          .map((item) => RepairCategory.fromJson(_asJsonMap(item)))
          .toList(growable: false),
      activeRepair: ActiveRepair.fromJson(_asJsonMap(json['active_repair'])),
      quoteSummary: QuoteSummary.fromJson(_asJsonMap(json['quote_summary'])),
    );
  }

  Map<String, Object?> toJson() => {
    'customer': customer.toJson(),
    'location': location.toJson(),
    'snapshot_at': snapshotAt.toIso8601String(),
    'categories': categories.map((category) => category.toJson()).toList(),
    'active_repair': activeRepair.toJson(),
    'quote_summary': quoteSummary.toJson(),
  };
}

class CustomerProfile {
  const CustomerProfile({
    required this.id,
    required this.firstName,
    required this.lastName,
  });

  final String id;
  final String firstName;
  final String lastName;

  String get fullName => '$firstName $lastName';

  factory CustomerProfile.fromJson(Map<String, Object?> json) {
    return CustomerProfile(
      id: json['id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'first_name': firstName,
    'last_name': lastName,
  };
}

class CustomerLocation {
  const CustomerLocation({required this.city, required this.country});

  final String city;
  final String country;

  String get label => '$city, $country';

  factory CustomerLocation.fromJson(Map<String, Object?> json) {
    return CustomerLocation(
      city: json['city'] as String,
      country: json['country'] as String,
    );
  }

  Map<String, Object?> toJson() => {'city': city, 'country': country};
}

class RepairCategory {
  const RepairCategory({
    required this.id,
    required this.label,
    required this.iconKey,
  });

  final String id;
  final String label;
  final String iconKey;

  factory RepairCategory.fromJson(Map<String, Object?> json) {
    return RepairCategory(
      id: json['id'] as String,
      label: json['label'] as String,
      iconKey: json['icon_key'] as String,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'label': label,
    'icon_key': iconKey,
  };
}

class RepairTechnician {
  const RepairTechnician({
    required this.id,
    required this.name,
    required this.initials,
    required this.verified,
    this.offerDetails,
    this.warrantyDays,
  });

  final String id;
  final String name;
  final String initials;
  final bool verified;
  final String? offerDetails;
  final int? warrantyDays;

  factory RepairTechnician.fromJson(Map<String, Object?> json) {
    return RepairTechnician(
      id: json['id'] as String,
      name: json['name'] as String,
      initials: json['initials'] as String,
      verified: json['verified'] as bool,
      offerDetails: json['offer_details'] as String?,
      warrantyDays: json['warranty_days'] as int?,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'initials': initials,
    'verified': verified,
    if (offerDetails != null) 'offer_details': offerDetails,
    if (warrantyDays != null) 'warranty_days': warrantyDays,
  };
}

class ActiveRepair {
  const ActiveRepair({
    required this.id,
    required this.deviceName,
    required this.issue,
    required this.service,
    required this.status,
    required this.currentStep,
    required this.totalSteps,
    required this.estimatedCompletionAt,
    required this.technician,
  });

  final String id;
  final String deviceName;
  final String issue;
  final String service;
  final String status;
  final int currentStep;
  final int totalSteps;
  final DateTime estimatedCompletionAt;
  final RepairTechnician technician;

  factory ActiveRepair.fromJson(Map<String, Object?> json) {
    final progress = _asJsonMap(json['progress']);

    return ActiveRepair(
      id: json['id'] as String,
      deviceName: json['device_name'] as String,
      issue: json['issue'] as String,
      service: json['service'] as String,
      status: json['status'] as String,
      currentStep: progress['current_step'] as int,
      totalSteps: progress['total_steps'] as int,
      estimatedCompletionAt: DateTime.parse(
        json['estimated_completion_at'] as String,
      ),
      technician: RepairTechnician.fromJson(_asJsonMap(json['technician'])),
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'device_name': deviceName,
    'issue': issue,
    'service': service,
    'status': status,
    'progress': {'current_step': currentStep, 'total_steps': totalSteps},
    'estimated_completion_at': estimatedCompletionAt.toIso8601String(),
    'technician': technician.toJson(),
  };
}

class QuoteSummary {
  const QuoteSummary({
    required this.requestId,
    required this.receivedCount,
    required this.deviceName,
    required this.issue,
    required this.technician,
    required this.bestValueAmount,
    required this.currency,
    required this.additionalQuoteCount,
    required this.nextQuoteAmount,
  });

  final String requestId;
  final int receivedCount;
  final String deviceName;
  final String issue;
  final RepairTechnician technician;
  final int bestValueAmount;
  final String currency;
  final int additionalQuoteCount;
  final int nextQuoteAmount;

  factory QuoteSummary.fromJson(Map<String, Object?> json) {
    return QuoteSummary(
      requestId: json['request_id'] as String,
      receivedCount: json['received_count'] as int,
      deviceName: json['device_name'] as String,
      issue: json['issue'] as String,
      technician: RepairTechnician.fromJson(_asJsonMap(json['technician'])),
      bestValueAmount: json['best_value_amount'] as int,
      currency: json['currency'] as String,
      additionalQuoteCount: json['additional_quote_count'] as int,
      nextQuoteAmount: json['next_quote_amount'] as int,
    );
  }

  Map<String, Object?> toJson() => {
    'request_id': requestId,
    'received_count': receivedCount,
    'device_name': deviceName,
    'issue': issue,
    'technician': technician.toJson(),
    'best_value_amount': bestValueAmount,
    'currency': currency,
    'additional_quote_count': additionalQuoteCount,
    'next_quote_amount': nextQuoteAmount,
  };
}

Map<String, Object?> _asJsonMap(Object? value) {
  return Map<String, Object?>.from(value as Map);
}
