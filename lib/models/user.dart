class User {
  final String name;
  final String email;
  final String password;
  final String? token;
  final List<String> orders;

  User({
    required this.name,
    required this.email,
    required this.password,
    this.token,
    List<String>? orders,
  }) : orders = orders ?? [];

  factory User.fromJson(Map<String, dynamic> json) => User(
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        password: json['password'] ?? '',
        token: json['token'],
        orders:
            (json['orders'] as List?)?.map((e) => e.toString()).toList() ?? [],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'password': password,
        'token': token,
        'orders': orders,
      };
}
