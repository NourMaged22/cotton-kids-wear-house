class ProductModel {
  int? id;
  String? name;
  String? slug;
  String? thumbnailImage;
  int? basePrice;
  int? baseDiscountedPrice;
  int? stock;
  String? unit;
  int? minQty;
  int? maxQty;
  int? rating;
  int? earnPoint;
  int? isVariant;
  bool? isWishlisted;
  List<ProductVariation>? variations;

  ProductModel({
    this.id,
    this.name,
    this.slug,
    this.thumbnailImage,
    this.basePrice,
    this.baseDiscountedPrice,
    this.stock,
    this.unit,
    this.minQty,
    this.maxQty,
    this.rating,
    this.earnPoint,
    this.isVariant,
    this.isWishlisted,
    this.variations,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    thumbnailImage = json['thumbnail_image'];
    basePrice = json['base_price'];
    baseDiscountedPrice = json['base_discounted_price'];
    stock = json['stock'];
    unit = json['unit'];
    minQty = json['min_qty'];
    maxQty = json['max_qty'];
    rating = json['rating'];
    earnPoint = json['earn_point'];
    isVariant = json['is_variant'];
    isWishlisted = json['is_wishlisted'];
    if (json['variations'] != null) {
      variations = <ProductVariation>[];
      json['variations'].forEach((v) {
        variations!.add(ProductVariation.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['slug'] = slug;
    data['thumbnail_image'] = thumbnailImage;
    data['base_price'] = basePrice;
    data['base_discounted_price'] = baseDiscountedPrice;
    data['stock'] = stock;
    data['unit'] = unit;
    data['min_qty'] = minQty;
    data['max_qty'] = maxQty;
    data['rating'] = rating;
    data['earn_point'] = earnPoint;
    data['is_variant'] = isVariant;
    data['is_wishlisted'] = isWishlisted;
    if (variations != null) {
      data['variations'] = variations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductVariation {
  int? id;
  String? code;
  String? img;
  int? price;
  int? stock;

  ProductVariation({this.id, this.code, this.img, this.price, this.stock});

  ProductVariation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    img = json['img'];
    price = json['price'];
    stock = json['stock'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['code'] = code;
    data['img'] = img;
    data['price'] = price;
    data['stock'] = stock;
    return data;
  }
}