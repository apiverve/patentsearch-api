/// Response models for the Patent Search API.

/// API Response wrapper.
class PatentsearchResponse {
  final String status;
  final dynamic error;
  final PatentsearchData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  PatentsearchResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory PatentsearchResponse.fromJson(Map<String, dynamic> json) => PatentsearchResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? PatentsearchData.fromJson(json['data']) : null,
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

/// Response data for the Patent Search API.

class PatentsearchData {
  PatentsearchDataQuery? query;
  List<PatentsearchDataAssigneematchesItem>? assigneeMatches;
  List<dynamic>? ignoredTerms;
  num? total;
  num? page;
  num? limit;
  num? pages;
  List<PatentsearchDataResultsItem>? results;
  PatentsearchDataDataasof? dataAsOf;

  PatentsearchData({
    this.query,
    this.assigneeMatches,
    this.ignoredTerms,
    this.total,
    this.page,
    this.limit,
    this.pages,
    this.results,
    this.dataAsOf,
  });

  factory PatentsearchData.fromJson(Map<String, dynamic> json) => PatentsearchData(
      query: json['query'] != null ? PatentsearchDataQuery.fromJson(json['query']) : null,
      assigneeMatches: (json['assigneeMatches'] as List?)?.map((e) => PatentsearchDataAssigneematchesItem.fromJson(e)).toList(),
      ignoredTerms: (json['ignoredTerms'] as List?)?.cast<dynamic>(),
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      pages: json['pages'],
      results: (json['results'] as List?)?.map((e) => PatentsearchDataResultsItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'] != null ? PatentsearchDataDataasof.fromJson(json['dataAsOf']) : null,
    );
}

class PatentsearchDataQuery {
  String? q;
  String? assignee;
  dynamic inventor;
  dynamic cpc;
  dynamic yearFrom;
  dynamic yearTo;

  PatentsearchDataQuery({
    this.q,
    this.assignee,
    this.inventor,
    this.cpc,
    this.yearFrom,
    this.yearTo,
  });

  factory PatentsearchDataQuery.fromJson(Map<String, dynamic> json) => PatentsearchDataQuery(
      q: json['q'],
      assignee: json['assignee'],
      inventor: json['inventor'],
      cpc: json['cpc'],
      yearFrom: json['yearFrom'],
      yearTo: json['yearTo'],
    );
}

class PatentsearchDataAssigneematchesItem {
  String? name;
  num? patents;

  PatentsearchDataAssigneematchesItem({
    this.name,
    this.patents,
  });

  factory PatentsearchDataAssigneematchesItem.fromJson(Map<String, dynamic> json) => PatentsearchDataAssigneematchesItem(
      name: json['name'],
      patents: json['patents'],
    );
}

class PatentsearchDataResultsItem {
  String? patentNumber;
  String? title;
  String? grantDate;
  String? assignee;
  String? primaryCpc;

  PatentsearchDataResultsItem({
    this.patentNumber,
    this.title,
    this.grantDate,
    this.assignee,
    this.primaryCpc,
  });

  factory PatentsearchDataResultsItem.fromJson(Map<String, dynamic> json) => PatentsearchDataResultsItem(
      patentNumber: json['patentNumber'],
      title: json['title'],
      grantDate: json['grantDate'],
      assignee: json['assignee'],
      primaryCpc: json['primaryCpc'],
    );
}

class PatentsearchDataDataasof {
  String? patents;
  String? maintenanceFees;

  PatentsearchDataDataasof({
    this.patents,
    this.maintenanceFees,
  });

  factory PatentsearchDataDataasof.fromJson(Map<String, dynamic> json) => PatentsearchDataDataasof(
      patents: json['patents'],
      maintenanceFees: json['maintenanceFees'],
    );
}

class PatentsearchRequest {
  String? q;
  String? assignee;
  String? inventor;
  String? cpc;
  int? yearFrom;
  int? yearTo;
  int? limit;
  int? page;

  PatentsearchRequest({
    this.q,
    this.assignee,
    this.inventor,
    this.cpc,
    this.yearFrom,
    this.yearTo,
    this.limit,
    this.page,
  });

  Map<String, dynamic> toJson() => {
      if (q != null) 'q': q,
      if (assignee != null) 'assignee': assignee,
      if (inventor != null) 'inventor': inventor,
      if (cpc != null) 'cpc': cpc,
      if (yearFrom != null) 'yearFrom': yearFrom,
      if (yearTo != null) 'yearTo': yearTo,
      if (limit != null) 'limit': limit,
      if (page != null) 'page': page,
    };
}
