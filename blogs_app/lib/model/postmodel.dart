class Posts {
  int? id;
  String? title;
  String? description;
  String? image;
  String? category_id; // <-- change here
  String? createdAt;
  String? updatedAt;

  Posts({
    this.id,
    this.title,
    this.description,
    this.image,
    this.category_id,
    this.createdAt,
    this.updatedAt,
  });

  Posts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    category_id = json['category_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['image'] = image;
    data['category_id'] = category_id;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
