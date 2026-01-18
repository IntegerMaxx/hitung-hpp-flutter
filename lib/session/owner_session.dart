class OwnerSession {
    // Singleton instance
  static final OwnerSession _instance = OwnerSession._internal();

  // Factory constructor
  factory OwnerSession() => _instance;

  // Private constructor
  OwnerSession._internal();

  // Variabel yang ingin disimpan
  int? idOwner;
}