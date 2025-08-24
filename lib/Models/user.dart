class User {
  final String email;
  final String phone;
  final String password;
  final String name;
  final DateTime signupDate;

  User({
    required this.email,
    required this.phone,
    required this.password,
    required this.name,
    required this.signupDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'phone': phone,
      'password': password,
      'name': name,
      'signupDate': signupDate.toIso8601String(),
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      email: map['email'],
      phone: map['phone'],
      password: map['password'],
      name: map['name'],
      signupDate: DateTime.parse(map['signupDate']),
    );
  }
}
