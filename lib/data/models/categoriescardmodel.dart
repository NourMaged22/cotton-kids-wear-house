class CategoriesCardModel {
  int? id;
  String? name;
  String? banner;
  String? icon;
  String? slug;
  List<CategoriesCardModel> children = [];

  CategoriesCardModel({
    this.id,
    this.name,
    this.banner,
    this.icon,
    this.slug,
    this.children = const [],
  });

  CategoriesCardModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    banner = json['banner'];
    icon = json['icon'];
    slug = json['slug'];

    // Parse children if they exist
    if (json['children'] != null && json['children']['data'] != null) {
      children = List<CategoriesCardModel>.from(
        json['children']['data'].map((child) => CategoriesCardModel.fromJson(child)),
      );
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['banner'] = banner;
    data['icon'] = icon;
    data['slug'] = slug;
    if (children.isNotEmpty) {
      data['children'] = {
        'data': children.map((child) => child.toJson()).toList()
      };
    }
    return data;
  }
}
