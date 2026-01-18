class ProdukSession {
    // Singleton instance
  static final ProdukSession _instance = ProdukSession._internal();

  // Factory constructor
  factory ProdukSession() => _instance;

  // Private constructor
  ProdukSession._internal();

  // Variabel yang ingin disimpan
  int? idProduk;
}