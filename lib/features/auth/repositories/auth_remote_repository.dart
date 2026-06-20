import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthRemoteRepository {
  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('http://127.0.0.1:8000/auth/signup'),
      //tell that we are sending json type
      headers: {'Content-Type': 'application/json'},
      //convert the map to json
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    print(response.body);
  }

  Future<void> login({required String email, required String password}) async {
    final response = await http.post(
      Uri.parse('http://127.0.0.1:8000/auth/login'),
      //tell that we are sending json type
      headers: {'Content-Type': 'application/json'},

      //convert the map to json
      body: jsonEncode({'email': email, 'password': password}),
    );
  }
}
