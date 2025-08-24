import 'user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  final List<User> _users = [];
  User? _currentUser;

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  bool signUp(String email, String phone, String password, String name) {
    if (_users.any((user) => user.email == email)) {
      return false;
    }

    final newUser = User(
      email: email,
      phone: phone,
      password: password,
      name: name,
      signupDate: DateTime.now(),
    );

    _users.add(newUser);
    return true;
  }

  bool login(String email, String password) {
    try {
      final user = _users.firstWhere(
        (user) => user.email == email && user.password == password,
      );
      _currentUser = user;
      return true;
    } catch (e) {
      return false;
    }
  }

  void logout() {
    _currentUser = null;
  }

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  List<User> get allUsers => List.from(_users);
}
