import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/akuns.dart';
import 'package:mafahim_app/pages/login.dart';
import 'package:mafahim_app/session/owner_session.dart';

class BuatAkun extends StatefulWidget {
  final int idOwner;
  const BuatAkun({super.key, required this.idOwner});

  @override
  State<BuatAkun> createState() => _BuatAkunState();
}

class _BuatAkunState extends State<BuatAkun> {
  final dbHelper = DatabaseHelper();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _passwordCheck = TextEditingController();
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  bool _obscurePassword = true;
  bool _obscurePassword2 = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _passwordCheck.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print(" Ini adalah id owner == ${widget.idOwner}");
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 100),
                Text(
                  "Buat Akun",
                  style: TextStyle(
                    color: Color(0xFF005204),
                    fontSize: 25,
                    height: 1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 290,
                  height: 80,
                  child: TextFormField(
                    controller: _email,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      hintText: 'Email',
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w400, // Warna teks hint
                        fontSize: 14, // Ukuran font hint
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(255, 255, 255, 255),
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
                          color: Color(0xFF005204), // Warna border saat fokus
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
                // SizedBox(height: 20),
                Container(
                  width: 290,
                  height: 80,
                  child: TextFormField(
                    obscureText: _obscurePassword,
                    controller: _password,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                      hintText: 'Password',
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w400, // Warna teks hint
                        fontSize: 14, // Ukuran font hint
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(255, 255, 255, 255),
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
                          color: Color(0xFF005204), // Warna border saat fokus
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
                // SizedBox(height: 20),
                Container(
                  width: 290,
                  height: 80,
                  child: TextFormField(
                    obscureText: _obscurePassword2,
                    controller: _passwordCheck,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword2
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword2 = !_obscurePassword2;
                          });
                        },
                      ),
                      hintText: 'Konfirmasi Password',
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w400, // Warna teks hint
                        fontSize: 14, // Ukuran font hint
                      ),
                      filled: true,
                      fillColor: const Color.fromARGB(255, 255, 255, 255),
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
                          color: Color(0xFF005204), // Warna border saat fokus
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    String email = _email.text;
                    String password = _password.text;
                    String passwordCheck = _passwordCheck.text;

                    if (email.isEmpty ||
                        password.isEmpty ||
                        passwordCheck.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.blue,
                          duration: Duration(seconds: 2),
                          content: Text('Semua field harus diisi!'),
                        ),
                      );
                      return;
                    }

                    if (password != passwordCheck) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                          content: Text('Password Tidak Konsisten'),
                        ),
                      );
                      return;
                    }

                    if (!emailRegex.hasMatch(email)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            backgroundColor: Colors.blue,
                            duration: Duration(seconds: 3),
                            content: Text('Format email tidak valid')),
                      );
                      return;
                    }

                    int? idOwner = OwnerSession().idOwner;
                    var akunBaru = Akuns(
                        idOwner: idOwner, email: email, password: password);

                    var idAkun = await DatabaseHelper().insertAkun(akunBaru);
                    List<Map<String, dynamic>> akuns = await dbHelper.getAkun();
                    print('Data pengguna:');
                    for (var akun in akuns) {
                      print(akun);
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 3),
                        content: Text('Berhasil Buat Akun'),
                      ),
                    );
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (builder) => const Login()),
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
                    'Buat Akun',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
