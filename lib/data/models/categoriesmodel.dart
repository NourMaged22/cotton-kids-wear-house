class CategoriesModel {
  int? id;
  String? name;
  String? banner;
  String? icon;
  String? slug;

  CategoriesModel({this.id, this.name, this.banner, });

  CategoriesModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    banner = json['banner'];
    icon = json['icon'];
    slug = json['slug'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['banner'] = this.banner;
    data['icon'] = this.icon;
    data['slug'] = this.slug;
    return data;
  }
}