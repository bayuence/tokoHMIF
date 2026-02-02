class Merchandise {
  final int? id;
  final String name;
  final int price;
  final String image;
  final String description;
  final int? stok;

  Merchandise({
    this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    this.stok,
  });

  // Factory method untuk membuat Merchandise dari JSON
  factory Merchandise.fromJson(Map<String, dynamic> json) {
    return Merchandise(
      id: json['id'] != null ? int.parse(json['id'].toString()) : null,
      name: json['nama_barang'] ?? json['name'] ?? '',
      price: json['harga'] != null ? int.parse(json['harga'].toString()) : 0,
      image: json['gambar'] ?? json['image'] ?? '',
      description: json['deskripsi'] ?? json['description'] ?? '',
      stok: json['stok'] != null ? int.parse(json['stok'].toString()) : null,
    );
  }

  // Method untuk convert Merchandise ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama_barang': name,
      'harga': price,
      'gambar': image,
      'deskripsi': description,
      'stok': stok,
    };
  }
}
