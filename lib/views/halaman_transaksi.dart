import 'package:flutter/material.dart';
import 'package:hmif_merch/models/merchandise.dart';
import 'package:hmif_merch/controller/auth_controller.dart';
import 'package:hmif_merch/controller/transaction_controller.dart';

// Halaman Form Transaksi
class HalamanTransaksi extends StatefulWidget {
  final Merchandise item;
  const HalamanTransaksi({super.key, required this.item});

  @override
  State<HalamanTransaksi> createState() => _HalamanTransaksiState();
}

class _HalamanTransaksiState extends State<HalamanTransaksi> {
  final _formKey = GlobalKey<FormState>();

  int _quantity = 1;
  int _totalPayment = 0;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  String? _selectedPaymentMethod;

  final List<String> _paymentMethods = ['Transfer Bank', 'E-Wallet', 'COD'];

  @override
  void initState() {
    super.initState();
    _totalPayment = widget.item.price * _quantity;
    _loadUserData();
  }

  void _loadUserData() async {
    var userData = await AuthController.getCurrentUser();
    setState(() {
      _nameController.text = userData['name'] ?? '';
      _emailController.text = userData['email'] ?? '';
    });
  }

  void _updateTotal() {
    setState(() {
      _totalPayment = widget.item.price * _quantity;
    });
  }

  void _submitTransaction() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedPaymentMethod == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih Metode Pembayaran')),
        );
        return;
      }

      int id = await TransactionController.saveTransaction(
        transactionDate: DateTime.now().toString(),
        itemName: widget.item.name,
        itemPrice: widget.item.price,
        quantity: _quantity,
        totalPayment: _totalPayment,
        buyerName: _nameController.text,
        buyerEmail: _emailController.text,
        buyerPhone: _phoneController.text,
        shippingAddress: _addressController.text,
        paymentMethod: _selectedPaymentMethod!,
        status: 'LUNAS',
      );

      Map<String, dynamic> transactionData = {
        'id': id,
        'transaction_date': DateTime.now().toString(),
        'item_name': widget.item.name,
        'item_price': widget.item.price,
        'quantity': _quantity,
        'total_payment': _totalPayment,
        'buyer_name': _nameController.text,
        'buyer_email': _emailController.text,
        'buyer_phone': _phoneController.text,
        'shipping_address': _addressController.text,
        'payment_method': _selectedPaymentMethod,
        'status': 'LUNAS',
      };

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              HalamanRingkasanTransaksi(transactionData: transactionData),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Transaksi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Informasi Barang',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(widget.item.name),
                subtitle: Text('Harga Satuan: Rp ${widget.item.price}'),
              ),
              Row(
                children: [
                  const Text('Jumlah (Qty): '),
                  SizedBox(
                    width: 100,
                    child: TextFormField(
                      initialValue: '1',
                      keyboardType: TextInputType.number,
                      onChanged: (val) {
                        int? qty = int.tryParse(val);
                        if (qty != null && qty > 0) {
                          _quantity = qty;
                          _updateTotal();
                        }
                      },
                      validator: (val) {
                        int? qty = int.tryParse(val ?? '');
                        if (qty == null || qty < 1) return 'Min 1';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Total Pembayaran: Rp $_totalPayment',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Data Pembeli',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Nama Pembeli'),
                validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email Pembeli'),
                validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Nomor Telepon'),
                keyboardType: TextInputType.phone,
                validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: 'Alamat Pengiriman',
                ),
                maxLines: 2,
                validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Metode Pembayaran',
                ),
                value: _selectedPaymentMethod,
                items: _paymentMethods.map((String method) {
                  return DropdownMenuItem<String>(
                    value: method,
                    child: Text(method),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedPaymentMethod = newValue;
                  });
                },
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    child: const Text('Batal'),
                  ),
                  ElevatedButton(
                    onPressed: _submitTransaction,
                    child: const Text('Simpan & Bayar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Halaman Ringkasan Transaksi
class HalamanRingkasanTransaksi extends StatelessWidget {
  final Map<String, dynamic> transactionData;
  const HalamanRingkasanTransaksi({super.key, required this.transactionData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan Transaksi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(Icons.check_circle, color: Colors.green, size: 80),
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'Transaksi Berhasil!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            _buildSectionTitle('Informasi Transaksi'),
            _buildDetailRow('Nomor Transaksi', '#${transactionData['id']}'),
            _buildDetailRow('Tanggal', transactionData['transaction_date']),
            _buildDetailRow(
              'Metode Pembayaran',
              transactionData['payment_method'],
            ),
            _buildDetailRow('Status', transactionData['status']),
            const SizedBox(height: 20),
            _buildSectionTitle('Data Pembeli'),
            _buildDetailRow('Nama', transactionData['buyer_name']),
            _buildDetailRow('Email', transactionData['buyer_email']),
            _buildDetailRow('Telepon', transactionData['buyer_phone']),
            _buildDetailRow('Alamat', transactionData['shipping_address']),
            const SizedBox(height: 20),
            _buildSectionTitle('Detail Barang'),
            _buildDetailRow('Barang', transactionData['item_name']),
            _buildDetailRow(
              'Harga Satuan',
              'Rp ${transactionData['item_price']}',
            ),
            _buildDetailRow('Qty', '${transactionData['quantity']}'),
            const Divider(),
            _buildDetailRow(
              'Total Pembayaran',
              'Rp ${transactionData['total_payment']}',
              isBold: true,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text('Selesai / Kembali ke Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
