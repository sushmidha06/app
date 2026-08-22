import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

const _tokenKey = 'cts_patient_token';
const _userKey = 'cts_patient_user';

class ApiException implements Exception {
  ApiException(this.message, [this.statusCode]);
  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class Session extends ChangeNotifier {
  Session._();
  static final Session instance = Session._();

  static const _defaultApiBase = 'https://backend-omega-vert-20.vercel.app';

  String? token;
  Map<String, dynamic>? user;
  Map<String, dynamic>? portal;

  bool get isLoggedIn => token != null && token!.isNotEmpty;

  String get displayName =>
      (portal?['member'] as Map?)?['name'] as String? ??
      user?['name'] as String? ??
      'Member';

  Future<void> restore() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString(_tokenKey);
    final raw = prefs.getString(_userKey);
    if (raw != null) {
      user = jsonDecode(raw) as Map<String, dynamic>;
    }
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final body = await postPublic('/api/auth/login', {
      'email': email.trim(),
      'password': password,
    });
    final access =
        body['access_token'] as String? ??
        body['accessToken'] as String? ??
        body['token'] as String?;
    final dynamic profileRaw = body['user'] ?? body['profile'];
    final profile = profileRaw is Map
        ? Map<String, dynamic>.from(profileRaw)
        : <String, dynamic>{
            'email': email.trim(),
            'name': email.trim(),
            'role': 'patient',
          };
    if (access == null || access.isEmpty) {
      throw ApiException('Login did not return a token');
    }
    final role = (profile['role'] ?? profile['roleLabel'] ?? '')
        .toString()
        .toLowerCase();
    final isPatientRole =
        role.isEmpty || role.contains('patient') || role.contains('member');
    if (!isPatientRole) {
      throw ApiException(
        'This login is for plan staff. Use the web app, or sign in as patient@demo.com',
      );
    }
    token = access;
    user = profile;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, access);
    await prefs.setString(_userKey, jsonEncode(profile));
    try {
      await refreshPortal();
    } on ApiException catch (err) {
      if (err.statusCode == 401) {
        rethrow;
      }
      portal = null;
      notifyListeners();
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await postPublic('/api/auth/register', {
      'name': name.trim(),
      'email': email.trim(),
      'password': password,
      'role': 'patient',
      'roleLabel': 'Member / Patient',
      'organization': 'Sunrise Medicare Advantage',
      'department': 'Member Portal',
    });
  }

  Future<void> logout() async {
    token = null;
    user = null;
    portal = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
    notifyListeners();
  }

  Future<Map<String, dynamic>> refreshPortal() async {
    portal = await get('/api/patient/me');
    notifyListeners();
    return portal!;
  }

  Future<void> recordOutcome(String gapId, String outcome) async {
    await post('/api/patient/gaps/$gapId/outcome', {'outcome': outcome});
    await refreshPortal();
  }

  static String get baseUrl {
    const override = String.fromEnvironment('API_BASE', defaultValue: '');
    final chosen = override.isNotEmpty ? override : _defaultApiBase;
    return chosen.endsWith('/')
        ? chosen.substring(0, chosen.length - 1)
        : chosen;
  }

  Future<Map<String, dynamic>> postPublic(
    String path,
    Map<String, dynamic> body,
  ) async {
    final res = await http.post(
      Uri.parse(_url(path)),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    return _decode(res);
  }

  Future<Map<String, dynamic>> get(String path) async {
    final res = await http.get(Uri.parse(_url(path)), headers: _authHeaders());
    return _decode(res);
  }

  Future<Map<String, dynamic>> post(
    String path,
    Map<String, dynamic> body,
  ) async {
    final res = await http.post(
      Uri.parse(_url(path)),
      headers: _authHeaders(),
      body: jsonEncode(body),
    );
    return _decode(res);
  }

  String _url(String path) =>
      path.startsWith('/') ? '$baseUrl$path' : '$baseUrl/$path';

  Map<String, String> _authHeaders() {
    if (token == null) {
      throw ApiException('Not signed in');
    }
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  Map<String, dynamic> _decode(http.Response res) {
    final decoded = res.body.isEmpty
        ? <String, dynamic>{}
        : jsonDecode(res.body);
    if (res.statusCode == 401) {
      logout();
      throw ApiException('Session expired. Please sign in again.', 401);
    }
    if (res.statusCode < 200 || res.statusCode >= 300) {
      var detail = 'Request failed (${res.statusCode})';
      if (decoded is Map && decoded['detail'] != null) {
        detail = decoded['detail'].toString();
      } else if (decoded is Map && decoded['message'] != null) {
        detail = decoded['message'].toString();
      } else if (decoded is Map && decoded['error'] != null) {
        detail = decoded['error'].toString();
      }
      throw ApiException(detail, res.statusCode);
    }
    if (decoded is Map<String, dynamic>) return decoded;
    return {'data': decoded};
  }
}
