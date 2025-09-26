class Comments {
  int? id;
  String? post_id;
  String? user_id;
  String? comment;
  String? createdAt;
  String? updatedAt;

  Comments({
    this.id,
    this.post_id,
    this.user_id,
    this.comment,
    this.createdAt,
    this.updatedAt,
  });

  Comments.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    post_id = json['post_id'];
    user_id = json['user_id'];
    comment = json['comment'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['post_id'] = post_id;
    data['user_id'] = user_id;
    data['comment'] = comment;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
