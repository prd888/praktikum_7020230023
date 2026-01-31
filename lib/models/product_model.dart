class Product {
  final String name;
  final String price;
  final String description;

  Product({
    required this.name,
    required this.price,
    required this.description,
  });
}

List<Product> products = [
  Product(
    name: "Paket Data Telkomsel 5GB",
    price: "Rp 25.000",
    description: "Kuota 5GB, Masa aktif 30 hari",
  ),
  Product(
    name: "Paket Data Telkomsel 10GB",
    price: "Rp 50.000",
    description: "Kuota 10GB, Masa aktif 30 hari",
  ),
  Product(
    name: "Paket Data Telkomsel 25GB",
    price: "Rp 100.000",
    description: "Kuota 25GB, Masa aktif 30 hari",
  ),
];
