import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/owners.dart';
import 'package:mafahim_app/pages/page_daftar/buat_akun.dart';
import 'package:mafahim_app/session/owner_session.dart';

class Daftar extends StatefulWidget {
  const Daftar({super.key});

  @override
  State<Daftar> createState() => _DaftarState();
}

class _DaftarState extends State<Daftar> {
  final dbHelper = DatabaseHelper();

  void showData() async {
    List<Map<String, dynamic>> owners = await dbHelper.getOwners();
    print('Data pengguna:');
    for (var owner in owners) {
      print(owner);
    }
  }

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _lokasiController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _kontakController = TextEditingController();
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  @override
  void dispose() {
    _namaController.dispose();
    _lokasiController.dispose();
    _emailController.dispose();
    _kontakController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                    color: Color(0xFF005204),
                    height: 200,
                    width: screenWidth,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        margin:
                            const EdgeInsets.only(top: 50, left: 20, right: 20),
                        child: const Column(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                "Daftar",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 40,
                                  height: 1,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Text(
                                "Tolong isi formulir dibawah ini untuk membuat akun agar bisa menggunakan aplikasi",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    )),
                Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    margin: EdgeInsets.only(left: 10, top: 20),
                    // color: Colors.red,
                    height: 400,
                    width: screenWidth / 1.2,
                    child: Column(
                      children: [
                        Container(
                          width: 290,
                          height: 80,
                          child: TextFormField(
                            controller: _namaController,
                            cursorColor: Colors.black,
                            decoration: InputDecoration(
                              hintText: 'Nama Lengkap',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                fontWeight: FontWeight.w400, // Warna teks hint
                                fontSize: 14, // Ukuran font hint
                              ),
                              filled: true,
                              fillColor:
                                  const Color.fromARGB(255, 255, 255, 255),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sudut persegi panjang (0 berarti tidak ada lengkungan)
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: const Color(
                                      0xFF005204), // Warna border saat tidak fokus
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: Color(
                                      0xFF005204), // Warna border saat fokus
                                  width: 2.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 290,
                          height: 80,
                          child: TextFormField(
                            controller: _lokasiController,
                            cursorColor: Colors.black,
                            decoration: InputDecoration(
                              hintText: 'Lokasi Usaha',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                fontWeight: FontWeight.w400, // Warna teks hint
                                fontSize: 14, // Ukuran font hint
                              ),
                              filled: true,
                              fillColor:
                                  const Color.fromARGB(255, 255, 255, 255),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sudut persegi panjang (0 berarti tidak ada lengkungan)
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: const Color(
                                      0xFF005204), // Warna border saat tidak fokus
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: Color(
                                      0xFF005204), // Warna border saat fokus
                                  width: 2.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 290,
                          height: 80,
                          child: TextFormField(
                            controller: _emailController,
                            cursorColor: Colors.black,
                            decoration: InputDecoration(
                              hintText: 'Email',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                fontWeight: FontWeight.w400, // Warna teks hint
                                fontSize: 14, // Ukuran font hint
                              ),
                              filled: true,
                              fillColor:
                                  const Color.fromARGB(255, 255, 255, 255),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sudut persegi panjang (0 berarti tidak ada lengkungan)
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: const Color(
                                      0xFF005204), // Warna border saat tidak fokus
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: Color(
                                      0xFF005204), // Warna border saat fokus
                                  width: 2.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 290,
                          height: 80,
                          child: TextFormField(
                            controller: _kontakController,
                            cursorColor: Colors.black,
                            decoration: InputDecoration(
                              hintText: 'Kontak / Nomor WhatsApp',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                fontWeight: FontWeight.w400, // Warna teks hint
                                fontSize: 14, // Ukuran font hint
                              ),
                              filled: true,
                              fillColor:
                                  const Color.fromARGB(255, 255, 255, 255),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sudut persegi panjang (0 berarti tidak ada lengkungan)
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: const Color(
                                      0xFF005204), // Warna border saat tidak fokus
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    10), // Sama dengan border utama
                                borderSide: BorderSide(
                                  color: Color(
                                      0xFF005204), // Warna border saat fokus
                                  width: 2.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Container(
                            margin: EdgeInsets.only(left: 5),
                            width: 100,
                            height: 45,
                            child: ElevatedButton(
                              onPressed: () async {
                                print('Button pressed');

                                String nama = _namaController.text.trim();
                                String lokasi = _lokasiController.text.trim();
                                String email = _emailController.text.trim();
                                String kontak = _kontakController.text.trim();

                                if (nama.isEmpty ||
                                    lokasi.isEmpty ||
                                    email.isEmpty ||
                                    kontak.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Colors.blue,
                                      duration: Duration(seconds: 2),
                                      content: Text('Semua field harus diisi!'),
                                    ),
                                  );
                                  return;
                                }

                                if (!emailRegex.hasMatch(email)) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        backgroundColor: Colors.blue,
                                        duration: Duration(seconds: 3),
                                        content:
                                            Text('Format email tidak valid')),
                                  );
                                  return;
                                }

                                var ownerBaru = Owners(
                                  namaPemilik: nama,
                                  lokasiUsaha: lokasi,
                                  email: email,
                                  kontak: kontak,
                                );

                                int id = await DatabaseHelper()
                                    .insertOwner(ownerBaru);

                                List<Map<String, dynamic>> owners =
                                    await dbHelper.getOwners();
                                print('Data pengguna:');
                                for (var owner in owners) {
                                  print(owner);
                                }

                                OwnerSession().idOwner = id;

                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        backgroundColor: Colors.green,
                                        duration: Duration(seconds: 3),
                                        content:
                                            Text('Anda Berhasil Daftar')),
                                  );

                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                      builder: (builder) =>
                                          BuatAkun(idOwner: id)),
                                  (Route<dynamic> route) => false,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF005204),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(35),
                                ),
                              ),
                              child: const Text(
                                'Daftar',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
