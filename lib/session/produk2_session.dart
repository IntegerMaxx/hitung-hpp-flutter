class Produk2Session {
    // Singleton instance
  static final Produk2Session _instance = Produk2Session._internal();

  // Factory constructor
  factory Produk2Session() => _instance;

  // Private constructor
  Produk2Session._internal();

  // Variabel yang ingin disimpan
  int? idProduk;
}