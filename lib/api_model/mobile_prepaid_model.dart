
class OperatorResponse {
  final bool status;
  final String message;
  final OperatorData data;

  OperatorResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory OperatorResponse.fromJson(Map<String, dynamic> json) {
    return OperatorResponse(
      status: json['status'],
      message: json['message'],
      data: OperatorData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class OperatorData {
  final List<PrepaidOperator> prepaidOperator;
  final List<Circle> circle;

  OperatorData({
    required this.prepaidOperator,
    required this.circle,
  });

  factory OperatorData.fromJson(Map<String, dynamic> json) {
    return OperatorData(
      prepaidOperator: List<PrepaidOperator>.from(
        json['prepaid_operator'].map((x) => PrepaidOperator.fromJson(x)),
      ),
      circle: List<Circle>.from(
        json['circle'].map((x) => Circle.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'prepaid_operator': prepaidOperator.map((x) => x.toJson()).toList(),
      'circle': circle.map((x) => x.toJson()).toList(),
    };
  }
}

class PrepaidOperator {
  final String? id;
  final String? operatorName;
  final String? operatorCode;
  final String? type;
  final String? commission;
  final String? planCode;
  final String? paysprintId;
  final String? activeApiId;

  PrepaidOperator({
    this.id,
    this.operatorName,
    this.operatorCode,
    this.type,
    this.commission,
    this.planCode,
    this.paysprintId,
    this.activeApiId,
  });

  factory PrepaidOperator.fromJson(Map<String, dynamic> json) {
    return PrepaidOperator(
      id: json['id']?.toString(),
      operatorName: json['operator_name'],
      operatorCode: json['operator_code'],
      type: json['type'],
      commission: json['commission'],
      planCode: json['plan_code'],
      paysprintId: json['paysprint_id'],
      activeApiId: json['active_api_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'operator_name': operatorName,
      'operator_code': operatorCode,
      'type': type,
      'commission': commission,
      'plan_code': planCode,
      'paysprint_id': paysprintId,
      'active_api_id': activeApiId,
    };
  }
}

class Circle {
  final String? id;
  final String? circleName;
  final String? circleCode;

  Circle({
    this.id,
    this.circleName,
    this.circleCode,
  });

  factory Circle.fromJson(Map<String, dynamic> json) {
    return Circle(
      id: json['id']?.toString(),
      circleName: json['circle_name'],
      circleCode: json['circle_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'circle_name': circleName,
      'circle_code': circleCode,
    };
  }
}
