import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/harga_jual.dart';
import 'package:mafahim_app/db/models/laba_diharapkan.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:mafahim_app/session/produk_session.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class LabaDiharapkan extends StatefulWidget {
  final ModelHppPage currentPage;
  final void Function(ModelHppPage) onPageChanged;

  const LabaDiharapkan(
      {super.key, required this.currentPage, required this.onPageChanged});

  @override
  State<LabaDiharapkan> createState() => _LabaDiharapkanState();
}

class _LabaDiharapkanState extends State<LabaDiharapkan> {
  // Simpan data, bukan Widget
  List<String> labaDiharapkanData = [];
  late ModelHppPage _page;
  TextEditingController _laba = TextEditingController();
  final dbHelper = DatabaseHelper();

  void addLabaDiharapkanForm() {
    setState(() {
      labaDiharapkanData.add(""); // Tambahkan data kosong untuk item baru
    });
  }

  @override
  void initState() {
    super.initState();
    _page = widget.currentPage;
    addLabaDiharapkanForm();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: Container(
          width: screenWidth,
          color: Colors.white,
          child: Stack(
            children: [
              Column(
                // mainAxisAlignment: MainAxisAlignment.start,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 20),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Text("LABA DIHARAPKAN",
                          style: TextStyle(
                              fontSize: 25,
                              color: Colors.black,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                      height: 470,
                      width: 340,
                      // color: Colors.amber,
                      child: Column(
                        children: [
                          SizedBox(height: 10),
                          Container(
                            margin: const EdgeInsets.only(left: 30),
                            child: const Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'KEUNTUNGAN (1 - 100)',
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          Container(
                            width: 280,
                            height: 50,
                            child: TextFormField(
                              controller: _laba,
                              cursorColor: Colors.black,
                              decoration: InputDecoration(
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
                        ],
                      )),
                ],
              ),
              Positioned(
                bottom: 40, // Jarak dari bawah
                left: 0,
                right: 0,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 30), // Jarak dari bawah
                    child: ElevatedButton(
                      onPressed: () async {
                        String labaText = _laba.text.trim();

                        int? labaCheck = int.tryParse(labaText);

                        if (labaCheck == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Keuntungan harus berupa angka"),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        if (labaCheck > 100) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Keuntungan tidak boleh lebih dari seratus"),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        // dibawah ini kodingan laba_diharapkan
                        int labaFinal = int.parse(labaText);

                        int? idProduk = ProdukSession().idProduk;
                        double laba = labaFinal / 100;
                        var hargaPokokProduksi = await dbHelper.getHargaPokokProduksiAngka(idProduk: idProduk);
                        double keuntungan = laba * hargaPokokProduksi;
                        double keuntunganPembersihanAngka = keuntungan.ceilToDouble();
                        print("KEUNTUNGAN ADALAH = $keuntunganPembersihanAngka");
                        
                        var labaDiharapkanBaru = LabaDiharapkans(
                          idProduk: idProduk,
                          laba: laba,
                          hargaPokokProduksi: hargaPokokProduksi,
                          keuntungan: keuntunganPembersihanAngka);
                          
                        int idLabaDiharapkan = await dbHelper.insertLabaDiharapkan(labaDiharapkanBaru);
                        print("ID LABA DIHARAPKAN ADALAH $idLabaDiharapkan");
                        
                        var labaDiharapkanData = await dbHelper.getLabaDiharapkan();
                        for(var data in labaDiharapkanData){
                          print("LABA DIHARAPKAN = $data");
                        }

                        // dibawah ini kodingan harga_jual
                        int? idProduk2 = ProdukSession().idProduk;
                        double hpp = await dbHelper.getHargaPokokProduksiAngka(idProduk: idProduk2);
                        double laba2 = await dbHelper.getLabaDiharapkanAngka(idProduk: idProduk2);
                        double hasil = hpp + laba2;
                        double hasilPembersihanAngka = hasil.ceilToDouble();
                        
                        var hargaJualBaru = HargaJual(
                          idProduk: idProduk,
                          hargaPokokProduksi: hpp,
                          keuntungan: laba2,
                          hargaJual: hasilPembersihanAngka
                        );
                        
                        int idHargaJual = await dbHelper.insertHargaJual(hargaJualBaru);
                        var hargaJualData = await dbHelper.getHargaJual();
                        for(var data in hargaJualData){
                          print("HARGA JUAL = $data");
                        }


                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Data berhasil dimasukkan"),
                              backgroundColor: Colors.green,
                            ),
                          );

                        setState(() {
                          widget.onPageChanged(ModelHppPage.resultPage);
                        });
                      },
                      child: Text(
                        'Buat Model',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF005204),
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
