import 'dart:convert';

class ClothesCategoriesModel {
  final bool status;
  final List<CategoryMessage> message;

  ClothesCategoriesModel({
    required this.status,
    required this.message,
  });

  factory ClothesCategoriesModel.fromJson(Map<String, dynamic> json) {
    return ClothesCategoriesModel(
      status: json['status'] ?? false,
      message: (json['message'] as List<dynamic>?)
          ?.map((e) => CategoryMessage.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message.map((e) => e.toJson()).toList(),
    };
  }

  static ClothesCategoriesModel fromRawJson(String str) =>
      ClothesCategoriesModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
}

class CategoryMessage {
  final String id;
  final String title;
  final String slug;
  final String parentId;
  final String? menuStatus;
  final String status;
  final String isCranesChoice;
  final String categoryIcon;
  final String orderNumber;
  final String created;
  final String updated;

  CategoryMessage({
    required this.id,
    required this.title,
    required this.slug,
    required this.parentId,
    this.menuStatus,
    required this.status,
    required this.isCranesChoice,
    required this.categoryIcon,
    required this.orderNumber,
    required this.created,
    required this.updated,
  });

  factory CategoryMessage.fromJson(Map<String, dynamic> json) {
    return CategoryMessage(
      id: json['id'] ?? "",
      title: json['title'] ?? "",
      slug: json['slug'] ?? "",
      parentId: json['parent_id'] ?? "",
      menuStatus: json['menu_status'],
      status: json['status'] ?? "",
      isCranesChoice: json['is_cranes_choice'] ?? "",
      categoryIcon: json['category_icon'] ?? "",
      orderNumber: json['order_number'] ?? "",
      created: json['created'] ?? "",
      updated: json['updated'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "slug": slug,
      "parent_id": parentId,
      "menu_status": menuStatus,
      "status": status,
      "is_cranes_choice": isCranesChoice,
      "category_icon": categoryIcon,
      "order_number": orderNumber,
      "created": created,
      "updated": updated,
    };
  }
}
