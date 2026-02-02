import 'package:flutter/material.dart';
import 'package:hmif_merch/controller/transaction_controller.dart';

class HalamanRiwayat extends StatefulWidget {
  final bool showAppBar;
  const HalamanRiwayat({super.key, this.showAppBar = true});

  @override
  State<HalamanRiwayat> createState() => _HalamanRiwayatState();
}

class _HalamanRiwayatState extends State<HalamanRiwayat> {
  late Future<List<Map<String, dynamic>>> _transactionsFuture;

  @override
  void initState() {
    super.initState();
    _transactionsFuture = TransactionController.getTransactions();
  }

  @override
  Widget build(BuildContext context) {
    final body = FutureBuilder<List<Map<String, dynamic>>>(
      future: _transactionsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Belum ada transaksi.'));
        }

        final transactions = snapshot.data!;
        return ListView.builder(
          itemCount: transactions.length,
          itemBuilder: (context, index) {
            final t = transactions[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ExpansionTile(
                title: Text('#${t['id']} - ${t['item_name']}'),
                subtitle: Text(
                  'Total: Rp ${t['total_payment']} (${t['status']})',
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Tanggal: ${t['transaction_date']}'),
                        Text('Pembeli: ${t['buyer_name']}'),
                        Text('Alamat: ${t['shipping_address']}'),
                        Text('Qty: ${t['quantity']}'),
                        Text('Metode: ${t['payment_method']}'),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (widget.showAppBar) {
      return Scaffold(
        appBar: AppBar(title: const Text('Riwayat Transaksi')),
        body: body,
      );
    }
    return body;
  }
}
