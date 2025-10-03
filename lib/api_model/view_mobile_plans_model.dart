class ViewMobileRechargePlansModel {
  ViewMobileRechargePlansModel({
    required this.status,
    required this.msg,
    required this.data,
  });

  final int? status;
  final String? msg;
  final MobileRechargePlansData? data;

  factory ViewMobileRechargePlansModel.fromJson(Map<String, dynamic> json) {
    return ViewMobileRechargePlansModel(
      status: json["status"],
      msg: json["msg"],
      data: json["data"] == null
          ? null
          : (json["data"] is Map<String, dynamic>)
          ? MobileRechargePlansData.fromJson(json["data"])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };
}

class MobileRechargePlansData {
  MobileRechargePlansData({
    required this.topup,
    required this.the3G4G,
    required this.roaming,
    required this.combo,
  });

  final List<The3G4G> topup;
  final List<The3G4G> the3G4G;
  final List<The3G4G> roaming;
  final List<The3G4G> combo;

  factory MobileRechargePlansData.fromJson(Map<String, dynamic> json) {
    return MobileRechargePlansData(
      topup: json["TOPUP"] == null
          ? []
          : (json["TOPUP"] is List)
          ? List<The3G4G>.from(json["TOPUP"].map((x) => The3G4G.fromJson(x)))
          : [],
      the3G4G: json["3G/4G"] == null
          ? []
          : (json["3G/4G"] is List)
          ? List<The3G4G>.from(json["3G/4G"].map((x) => The3G4G.fromJson(x)))
          : [],
      roaming: json["Roaming"] == null
          ? []
          : (json["Roaming"] is List || json["Romaing"] is List)
          ? List<The3G4G>.from((json["Roaming"] ?? json["Romaing"] ?? []).map((x) => The3G4G.fromJson(x)))
          : [],
      combo: json["COMBO"] == null
          ? []
          : (json["COMBO"] is List)
          ? List<The3G4G>.from(json["COMBO"].map((x) => The3G4G.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
    "TOPUP": topup.map((x) => x.toJson()).toList(),
    "3G/4G": the3G4G.map((x) => x.toJson()).toList(),
    "Roaming": roaming.map((x) => x.toJson()).toList(),
    "COMBO": combo.map((x) => x.toJson()).toList(),
  };
}

class The3G4G {
  The3G4G({
    required this.rs,
    required this.desc,
    required this.validity,
    required this.lastUpdate,
  });

  final String? rs;
  final String? desc;
  final String? validity;
  final String? lastUpdate;

  factory The3G4G.fromJson(Map<String, dynamic> json) {
    return The3G4G(
      rs: json["rs"]?.toString(),
      desc: json["desc"]?.toString(),
      validity: json["validity"]?.toString(),
      lastUpdate: json["last_update"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    "rs": rs,
    "desc": desc,
    "validity": validity,
    "last_update": lastUpdate,
  };
}

// Debug helper function to understand your JSON structure
void debugJsonStructure(dynamic json) {
  print("=== JSON Structure Debug ===");
  print("Type: ${json.runtimeType}");

  if (json is Map) {
    print("Keys: ${json.keys.toList()}");
    json.forEach((key, value) {
      print("$key: ${value.runtimeType} = $value");
    });
  } else if (json is List) {
    print("List length: ${json.length}");
    if (json.isNotEmpty) {
      print("First item type: ${json.first.runtimeType}");
      print("First item: ${json.first}");
    }
  }
  print("========================");
}

// Alternative model structure if your data is actually a List
class ViewMobileRechargePlansModelAlternative {
  ViewMobileRechargePlansModelAlternative({
    required this.status,
    required this.msg,
    required this.data,
  });

  final int? status;
  final String? msg;
  final List<MobileRechargePlansData>? data; // Changed to List

  factory ViewMobileRechargePlansModelAlternative.fromJson(Map<String, dynamic> json) {
    return ViewMobileRechargePlansModelAlternative(
      status: json["status"],
      msg: json["msg"],
      data: json["data"] == null
          ? null
          : (json["data"] is List)
          ? List<MobileRechargePlansData>.from(
          json["data"].map((x) => MobileRechargePlansData.fromJson(x))
      )
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.map((x) => x.toJson()).toList(),
  };
}

// Universal parser that handles both List and Map structures
class ViewMobileRechargePlansModelUniversal {
  ViewMobileRechargePlansModelUniversal({
    required this.status,
    required this.msg,
    required this.data,
  });

  final int? status;
  final String? msg;
  final MobileRechargePlansData? data;

  factory ViewMobileRechargePlansModelUniversal.fromJson(Map<String, dynamic> json) {
    try {
      // Debug the structure first
      print("Parsing JSON data type: ${json["data"].runtimeType}");

      MobileRechargePlansData? parsedData;

      if (json["data"] == null) {
        parsedData = null;
      } else if (json["data"] is Map<String, dynamic>) {
        // Normal case - data is a Map
        parsedData = MobileRechargePlansData.fromJson(json["data"]);
      } else if (json["data"] is List) {
        // Alternative case - data is a List, take first item or create empty structure
        final dataList = json["data"] as List;
        if (dataList.isNotEmpty && dataList.first is Map<String, dynamic>) {
          parsedData = MobileRechargePlansData.fromJson(dataList.first);
        } else {
          // Create empty structure
          parsedData = MobileRechargePlansData(
            topup: [],
            the3G4G: [],
            roaming: [],
            combo: [],
          );
        }
      } else {
        print("Unexpected data type: ${json["data"].runtimeType}");
        parsedData = null;
      }

      return ViewMobileRechargePlansModelUniversal(
        status: json["status"],
        msg: json["msg"],
        data: parsedData,
      );
    } catch (e) {
      print("Error parsing ViewMobileRechargePlansModel: $e");
      return ViewMobileRechargePlansModelUniversal(
        status: null,
        msg: "Error parsing data: $e",
        data: null,
      );
    }
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };
}
class ViewMobileRechargePlansModelSafe {
  ViewMobileRechargePlansModelSafe({
    required this.status,
    required this.msg,
    required this.data,
  });

  final int? status;
  final String? msg;
  final MobileRechargePlansDataSafe? data;

  factory ViewMobileRechargePlansModelSafe.fromJson(Map<String, dynamic> json) {
    try {
      return ViewMobileRechargePlansModelSafe(
        status: json["status"] is int ? json["status"] : int.tryParse(json["status"]?.toString() ?? ""),
        msg: json["msg"]?.toString(),
        data: json["data"] == null ? null : MobileRechargePlansDataSafe.fromJson(json["data"]),
      );
    } catch (e) {
      print("Error parsing ViewMobileRechargePlansModel: $e");
      return ViewMobileRechargePlansModelSafe(
        status: null,
        msg: "Error parsing data",
        data: null,
      );
    }
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };
}

class MobileRechargePlansDataSafe {
  MobileRechargePlansDataSafe({
    required this.topup,
    required this.the3G4G,
    required this.roaming,
    required this.combo,
  });

  final List<The3G4GSafe> topup;
  final List<The3G4GSafe> the3G4G;
  final List<The3G4GSafe> roaming;
  final List<The3G4GSafe> combo;

  factory MobileRechargePlansDataSafe.fromJson(dynamic json) {
    try {
      if (json is! Map<String, dynamic>) {
        throw Exception("Expected Map<String, dynamic> but got ${json.runtimeType}");
      }

      return MobileRechargePlansDataSafe(
        topup: _parseList(json["TOPUP"]),
        the3G4G: _parseList(json["3G/4G"]),
        roaming: _parseList(json["Roaming"] ?? json["Romaing"]),
        combo: _parseList(json["COMBO"]),
      );
    } catch (e) {
      print("Error parsing MobileRechargePlansData: $e");
      return MobileRechargePlansDataSafe(
        topup: [],
        the3G4G: [],
        roaming: [],
        combo: [],
      );
    }
  }

  static List<The3G4GSafe> _parseList(dynamic data) {
    if (data == null) return [];
    if (data is! List) return [];

    return data
        .where((item) => item != null)
        .map((item) {
      try {
        return The3G4GSafe.fromJson(item);
      } catch (e) {
        print("Error parsing individual item: $e");
        return null;
      }
    })
        .where((item) => item != null)
        .cast<The3G4GSafe>()
        .toList();
  }

  Map<String, dynamic> toJson() => {
    "TOPUP": topup.map((x) => x.toJson()).toList(),
    "3G/4G": the3G4G.map((x) => x.toJson()).toList(),
    "Roaming": roaming.map((x) => x.toJson()).toList(),
    "COMBO": combo.map((x) => x.toJson()).toList(),
  };
}

class The3G4GSafe {
  The3G4GSafe({
    required this.rs,
    required this.desc,
    required this.validity,
    required this.lastUpdate,
  });

  final String? rs;
  final String? desc;
  final String? validity;
  final String? lastUpdate;

  factory The3G4GSafe.fromJson(dynamic json) {
    try {
      if (json is! Map<String, dynamic>) {
        throw Exception("Expected Map<String, dynamic> but got ${json.runtimeType}");
      }

      return The3G4GSafe(
        rs: json["rs"]?.toString(),
        desc: json["desc"]?.toString(),
        validity: json["validity"]?.toString(),
        lastUpdate: json["last_update"]?.toString(),
      );
    } catch (e) {
      print("Error parsing The3G4G: $e");
      return The3G4GSafe(
        rs: null,
        desc: null,
        validity: null,
        lastUpdate: null,
      );
    }
  }

  Map<String, dynamic> toJson() => {
    "rs": rs,
    "desc": desc,
    "validity": validity,
    "last_update": lastUpdate,
  };
}