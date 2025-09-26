class Users {
  final String? firstName;
  final String? lastName;
  final int? age;
  final String? image;

  Users({
    this.firstName,
    this.lastName,
    this.age,
    this.image,
  });

  // Factory constructor to create Users from JSON
  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      age: json['age'] as int?,
      image: json['image'] as String?,
    );
  }
}
