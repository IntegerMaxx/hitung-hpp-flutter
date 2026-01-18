class AkunSession {
    // Singleton instance
  static final AkunSession _instance = AkunSession._internal();

  // Factory constructor
  factory AkunSession() => _instance;

  // Private constructor
  AkunSession._internal();

  // Variabel yang ingin disimpan
  int? idAkun;
}