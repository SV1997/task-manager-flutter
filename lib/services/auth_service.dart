import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class AuthService {
  Future<ParseResponse> registerUser({
    required String email,
    required String password,
  }) async {
    final user = ParseUser(email, password, email)..emailAddress = email;
    return user.signUp();
  }

  Future<ParseResponse> loginUser({
    required String email,
    required String password,
  }) async {
    final user = ParseUser(email, password, null);
    return user.login();
  }

  Future<void> logoutUser() async {
    final user = await ParseUser.currentUser() as ParseUser?;
    await user?.logout();
  }

  Future<ParseUser?> getCurrentUser() async {
    final user = await ParseUser.currentUser();
    return user as ParseUser?;
  }
}
