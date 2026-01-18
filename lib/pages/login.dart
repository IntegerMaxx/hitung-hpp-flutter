import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/pages/menu.dart';
import 'package:mafahim_app/pages/page_daftar/daftar.dart';
import 'package:mafahim_app/session/akun_session.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final dbHelper = DatabaseHelper();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
          child: Scaffold(
              backgroundColor: Color(0xFF005204),
              body: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                        child: Column(
                      children: [
                        const SizedBox(height: 90),
                        Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.only(top: 50.0),
                          // color: Colors.white,
                          height: 350,
                          width: 300,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            // mainAxisAlignment: MainAxisAlignment.center,
                            // crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(left: 30),
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    'Email',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xFF005204),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 250,
                                height: 50,
                                child: TextFormField(
                                  controller: _email,
                                  cursorColor: Colors.black,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                        255, 255, 255, 255),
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
                              const SizedBox(height: 20),
                              Container(
                                margin: const EdgeInsets.only(left: 30),
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    'Password',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xFF005204),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 250,
                                height: 50,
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
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                        255, 255, 255, 255),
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
                              const SizedBox(height: 40),
                              Container(
                                width: 100,
                                height: 45,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    String email = _email.text;
                                    String password = _password.text;

                                    if (email.isEmpty || password.isEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Email Atau Password Tidak Boleh Kosong'),
                                        ),
                                      );
                                      return;
                                    }

                                    var result =
                                        await dbHelper.login(email, password);

                                    if (result != null) {
                                      int akunId = result['id'];
                                      print(akunId);
                                      AkunSession().idAkun = akunId;

                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          duration: Duration(seconds: 3),
                                          backgroundColor: Colors.green,
                                          content: Text('Yey Berhasil Login'),
                                        ),
                                      );

                                      Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                              builder: (builder) =>
                                                  const MenuBottom()),
                                          (Route<dynamic> route) => false);
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          duration: const Duration(seconds: 1),
                                          backgroundColor: Colors.red,
                                          content:
                                              Text('Akun Anda Tidak Terdaftar'),
                                        ),
                                      );

                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          duration: Duration(seconds: 1),
                                          backgroundColor: Colors.blue,
                                          content: Text(
                                              'Silahkan Daftar Terlebih Dahulu'),
                                        ),
                                      );
                                      return;
                                    }


                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF005204),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(35),
                                    ),
                                  ),
                                  child: const Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 70),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Belum Punya Akun? ",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.white,
                                  )),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Daftar()),
                                  );
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size(0, 0),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    Text(
                                      'Daftar Sekarang',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: Colors.white,
                                        decoration: TextDecoration
                                            .none, // Jangan pakai underline bawaan
                                      ),
                                    ),
                                    Positioned(
                                      top:
                                          20, // Atur jarak garis ke bawah (semakin kecil makin dekat teks)
                                      child: Container(
                                        height: 2, // Ketebalan garis
                                        width:
                                            110, // Panjang garis, sesuaikan dengan panjang teks
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ))
                  ],
                ),
              ))),
    );
  }
}
