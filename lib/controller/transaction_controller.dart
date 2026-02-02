import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionController {
  static const String _transactionsKey = 'transactions';

  // Save transaction to local storage
  static Future<int> saveTransaction({
    required String transactionDate,
    required String itemName,
    required int itemPrice,
    required int quantity,
    required int totalPayment,
    required String buyerName,
    required String buyerEmail,
    required String buyerPhone,
    required String shippingAddress,
    required String paymentMethod,
    String status = 'pending',
  }) async {
    final prefs = await SharedPreferences.getInstance();

    // Get existing transactions
    List<Map<String, dynamic>> transactions = await getTransactions();

    // Generate new ID
    int newId = transactions.isEmpty ? 1 : (transactions.last['id'] as int) + 1;

    // Create new transaction
    Map<String, dynamic> transaction = {
      'id': newId,
      'transaction_date': transactionDate,
      'item_name': itemName,
      'item_price': itemPrice,
      'quantity': quantity,
      'total_payment': totalPayment,
      'buyer_name': buyerName,
      'buyer_email': buyerEmail,
      'buyer_phone': buyerPhone,
      'shipping_address': shippingAddress,
      'payment_method': paymentMethod,
      'status': status,
    };

    // Add to list
    transactions.add(transaction);

    // Save to SharedPreferences
    String jsonString = jsonEncode(transactions);
    await prefs.setString(_transactionsKey, jsonString);

    return newId;
  }

  // Get all transactions
  static Future<List<Map<String, dynamic>>> getTransactions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? jsonString = prefs.getString(_transactionsKey);

      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      return [];
    }
  }

  // Format currency
  static String formatCurrency(int amount) {
    return 'Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }
}
