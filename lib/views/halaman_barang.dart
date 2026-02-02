import 'package:flutter/material.dart';
import 'package:hmif_merch/models/merchandise.dart';
import 'package:hmif_merch/views/halaman_transaksi.dart';
import 'package:hmif_merch/controller/merchandise_controller.dart';

class HalamanBarang extends StatefulWidget {
  final bool showAppBar;
  const HalamanBarang({super.key, this.showAppBar = true});

  @override
  State<HalamanBarang> createState() => _HalamanBarangState();
}

class _HalamanBarangState extends State<HalamanBarang> {
  late Future<List<Merchandise>> _merchandiseFuture;

  @override
  void initState() {
    super.initState();
    _merchandiseFuture = MerchandiseController.getMerchandise();
  }

  @override
  Widget build(BuildContext context) {
    final body = FutureBuilder<List<Merchandise>>(
      future: _merchandiseFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: ${snapshot.error}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _merchandiseFuture =
                          MerchandiseController.getMerchandise();
                    });
                  },
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Tidak ada merchandise tersedia.'));
        }

        final merchandiseList = snapshot.data!;
        return ListView.builder(
          itemCount: merchandiseList.length,
          itemBuilder: (context, index) {
            final item = merchandiseList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: Container(
                  width: 60,
                  height: 60,
                  color: Colors.grey[300],
                  child: item.image.isNotEmpty
                      ? Image.network(
                          item.image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stack) =>
                              const Icon(Icons.image, size: 30),
                        )
                      : const Icon(Icons.image, size: 30),
                ),
                title: Text(
                  item.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.description),
                    const SizedBox(height: 4),
                    Text(
                      'Rp ${item.price}',
                      style: const TextStyle(color: Colors.blue),
                    ),
                    if (item.stok != null)
                      Text(
                        'Stok: ${item.stok}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HalamanTransaksi(item: item),
                      ),
                    );
                  },
                  child: const Text('Beli'),
                ),
              ),
            );
          },
        );
      },
    );

    if (widget.showAppBar) {
      return Scaffold(
        appBar: AppBar(title: const Text('Daftar Merchandise')),
        body: body,
      );
    }
    return body;
  }
}
