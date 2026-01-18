import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:mafahim_app/session/produk2_session.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class DetailHasil extends StatefulWidget {
  final ModelHppPage currentPage;
  final void Function(ModelHppPage) onPageChanged;

  const DetailHasil(
      {super.key, required this.currentPage, required this.onPageChanged});

  @override
  State<DetailHasil> createState() => _DetailHasilState();
}

class _DetailHasilState extends State<DetailHasil> {
  final dbHelper = DatabaseHelper();
  int? idProduk = Produk2Session().idProduk;
  
  @override
  Widget build(BuildContext context) {
    
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: dbHelper.getHppLabaHargaJual(idProduk: idProduk),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Terjadi error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Data tidak tersedia'));
        } else if (
          !snapshot.hasData || 
          snapshot.data == null || 
          snapshot.data!.isEmpty ||
          snapshot.data!.first['hpp'] == null ||
          snapshot.data!.first['laba'] == null ||
          snapshot.data!.first['h'] == null) {
            return Center(
              child: Container(
              padding: EdgeInsets.all(16),
              child: Text("Input Anda tidak lengkap, data tidak tersedia"),
            ),
            );
        }

        // Data tersedia
        final data = snapshot.data!;
        final hpp = (data.first['hpp'] as num).toInt();
        final laba = (data.first['laba'] as num).toInt();
        final hargaJual = (data.first['h'] as num).toInt();

        return Scaffold(
        resizeToAvoidBottomInset: true,
        body: Align(
          alignment: Alignment.center,
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 70), // Atur seberapa jauh ke bawah
              Container(
                height: 200,
                width: 320,
                // color: Colors.green[400],
                decoration: BoxDecoration(
                  color: Colors.green[400],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 320 / 3,
                          // color: Colors.white,
                          decoration: BoxDecoration(
                            color: Color(0xFF005204),
                            border: Border.all(
                              color: Colors.black,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'HPP',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        Container(
                          // margin: EdgeInsets.only(left: 10),
                          height: 50,
                          width: 320 / 3,
                          // color: Colors.white,
                          decoration: BoxDecoration(
                            color: Color(0xFF005204),
                            border: Border.all(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'LABA',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        Container(
                          height: 50,
                          width: 320 / 3,
                          // color: Colors.white,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black,
                              width: 2,
                            ),
                            color: Color(0xFF005204),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(20),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'HARGA',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          height: 150,
                          width: 320 / 3,
                          child: Center(
                            child: Text(
                              'Rp. ${hpp}',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.white),
                            ),
                          ),
                          // color: Colors.white,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black,
                              width: 2,
                            ),
                            color: Colors.green[400],
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                            ),
                          ),
                        ),
                        Container(
                          height: 150,
                          width: 320 / 3,
                          child: Center(
                            child: Text(
                              'Rp. ${laba}',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.white),
                            ),
                          ),
                          // color: Colors.white,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black,
                              width: 2,
                            ),
                            color: Colors.green[400],
                          ),
                        ),
                        Container(
                          height: 150,
                          // padding: EdgeInsets.only(left: 2, right: 2),
                          width: 320 / 3,
                          child: Center(
                            child: Text(
                              'Rp. ${hargaJual}',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.white),
                            ),
                          ),
                          // color: Colors.white,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black,
                              width: 2,
                            ),
                            color: Colors.green[400],
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    // _currentPage = ModelHppPage.overheadFactory;
                  });
                },
                child: Text('Unduh PDF', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF005204),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
              )
            ],
          ),
        ));
      }
    );
  }
}
