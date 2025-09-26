class Posts {
  int? id;
  String? title;
  String? price;
  String? content;
  String? file; // <-- change here
  String? createdAt;
  String? updatedAt;

  Posts({
    this.id,
    this.title,
    this.price,
    this.content,
    this.file,
  });

  Posts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = json['price'];
    content = json['content'];
    file = json['file']; // can be null or string
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['title'] = title;
    data['price'] = price;
    data['content'] = content;
    data['file'] = file;
    return data;
  }
}
