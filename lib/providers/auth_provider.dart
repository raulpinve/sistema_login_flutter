import "package:flutter/material.dart";
import "package:http/http.dart" as http;
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthProvider extends ChangeNotifier{
  final storage = FlutterSecureStorage();
  String? _token;
  bool _isLoading = false; 

  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _token != null;

  Future<void> login(String username, String password) async {
    await _authenticate('login', username, password);
  }

  Future<void> signup(String username, String password, String name) async {
    await _authenticate("signup", username, password, name: name);
  }

  // Método interno para login/signup
  Future<void> _authenticate (String type, String username, String password, {String? name}) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse("http://localhost:3000/$type");
    final body = {
      "username": username,
      "password": password,
      if(name != null) "name": name,
    };

    final response = await http.post(
      url,
      headers: {"Content-type": "application/json"},
      body: jsonEncode(body),
    ); 

    _isLoading = false;
    notifyListeners();

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _token = data["token"];
      await storage.write(key: "jwt", value: _token);
      notifyListeners();
    } else {
      print(jsonDecode(response.body)["error"]);
      throw Exception(jsonDecode(response.body));
    }

  }

  Future<void> logout() async {
    _token = null;
    await storage.delete(key: "jwt");
    notifyListeners();
  }

  Future<void> tryAutoLogin() async {
    final storedToken = await storage.read(key: "jwt");
    if(storedToken != null){
      _token = storedToken;
      notifyListeners();
    }
  }
}
