import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hmif_merch/models/merchandise.dart';

class MerchandiseController {
  // Ganti dengan URL API Anda
  // Untuk Android Emulator gunakan: http://10.0.2.2/api_toko_hmif
  // Untuk Device Fisik gunakan: http://[IP_KOMPUTER]/api_toko_hmif
  static const String baseUrl = 'http://localhost/api_toko_hmif';

  // Get all merchandise - Menggunakan API Backend
  static Future<List<Merchandise>> getMerchandise() async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/getBarang.php'),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'success') {
          List<Merchandise> merchandiseList = (data['data'] as List)
              .map((item) => Merchandise.fromJson(item))
              .toList();
          return merchandiseList;
        } else {
          throw Exception(data['message']);
        }
      } else {
        throw Exception('Failed to load merchandise');
      }
    } catch (e) {
      // Fallback ke dummy data jika API gagal
      print('API Error: $e. Using dummy data as fallback...');
      return _getDummyMerchandise();
    }
  }

  // Dummy data sebagai fallback
  static List<Merchandise> _getDummyMerchandise() {
    return [
      Merchandise(
        id: 1,
        name: 'Kaos HMIF 2024',
        price: 85000,
        image: 'https://picsum.photos/150?random=1',
        description: 'Kaos bahan cotton combed 30s dengan desain HMIF terbaru.',
        stok: 50,
      ),
      Merchandise(
        id: 2,
        name: 'Gantungan Kunci HMIF',
        price: 15000,
        image: 'https://picsum.photos/150?random=2',
        description: 'Gantungan kunci akrilik logo HMIF.',
        stok: 100,
      ),
      Merchandise(
        id: 3,
        name: 'Stiker HMIF Pack',
        price: 10000,
        image: 'https://picsum.photos/150?random=3',
        description: 'Satu paket berisi 5 stiker vinyl anti air.',
        stok: 200,
      ),
      Merchandise(
        id: 4,
        name: 'Tote Bag Programmer',
        price: 45000,
        image: 'https://picsum.photos/150?random=4',
        description: 'Tote bag kanvas muat laptop 14 inch.',
        stok: 30,
      ),
      Merchandise(
        id: 5,
        name: 'Lanyard HMIF',
        price: 25000,
        image: 'https://picsum.photos/150?random=5',
        description: 'Lanyard bahan tisu lembut dengan stopper.',
        stok: 75,
      ),
    ];
  }

  // Get merchandise by ID
  static Future<Merchandise?> getMerchandiseById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/getBarang.php?id=$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'success' && data['data'] != null) {
          return Merchandise.fromJson(data['data']);
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
