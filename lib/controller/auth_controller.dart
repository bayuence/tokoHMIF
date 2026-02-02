import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  // URL API Backend PHP
  // Untuk Web/Chrome: http://localhost/api_toko_hmif
  // Untuk Android Emulator: http://10.0.2.2/api_toko_hmif
  // Untuk Device Fisik: http://[IP_KOMPUTER]/api_toko_hmif
  static const String baseUrl = 'http://localhost/api_toko_hmif';

  // Login - Menggunakan API Backend
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/login.php'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'email': email, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'success') {
          // Simpan user data ke SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user_id', data['data']['id'].toString());
          await prefs.setString('user_name', data['data']['nama']);
          await prefs.setString('user_email', data['data']['email']);

          return {
            'success': true,
            'message': data['message'],
            'data': data['data'],
          };
        } else {
          return {'success': false, 'message': data['message']};
        }
      } else {
        return {
          'success': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message':
            'Koneksi gagal. Pastikan XAMPP Apache dan MySQL sudah running.',
      };
    }
  }

  // Register - Menggunakan API Backend
  static Future<Map<String, dynamic>> register(
    String nama,
    String email,
    String password,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/register.php'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'nama': nama,
              'email': email,
              'password': password,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'success') {
          return {'success': true, 'message': data['message']};
        } else {
          return {'success': false, 'message': data['message']};
        }
      } else {
        return {
          'success': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message':
            'Koneksi gagal. Pastikan XAMPP Apache dan MySQL sudah running.',
      };
    }
  }

  // Logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    String userId = prefs.getString("user_id") ?? '';
    return userId.isNotEmpty;
  }

  // Get current user data
  static Future<Map<String, String>> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'id': prefs.getString('user_id') ?? '',
      'name': prefs.getString('user_name') ?? 'Pengguna',
      'email': prefs.getString('user_email') ?? '',
    };
  }
}
