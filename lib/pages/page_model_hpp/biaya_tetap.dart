import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/biaya_tetap.dart';
import 'package:mafahim_app/db/models/harga_pokok_produksi.dart';
import 'package:mafahim_app/db/models/total_biaya.dart';
import 'package:mafahim_app/db/models/total_biaya_tetap.dart';
import 'package:mafahim_app/db/seeder/all_seeder.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:mafahim_app/session/produk_session.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mafahim_app/pages/page_model_hpp/overhead_pabrik.dart';

class BiayaTetap extends StatefulWidget {
  final ModelHppPage currentPage;
  final void Function(ModelHppPage) onPageChanged;
  
  const BiayaTetap({super.key, required this.currentPage, required this.onPageChanged});

  @override
  State<BiayaTetap> createState() => _BiayaTetapState();
}

class _BiayaTetapState extends State<BiayaTetap> {
  // Simpan data, bukan Widget
  List<String> biayaTetapData = [];
  late ModelHppPage _page;
  final List<TextEditingController> _namaBiaya = [];
  final List<TextEditingController> _jumlah = [];
  final List<TextEditingController> _harga = [];
  final List<TextEditingController> _total = [];
  final dbHelper = DatabaseHelper();



  void addBiayaTetapForm() {
    setState(() {
      biayaTetapData.add(""); // Tambahkan data kosong untuk item baru

      final jumlahController = TextEditingController();
      final hargaController = TextEditingController();
      final totalController = TextEditingController();

      final currentIndex = _jumlah.length;

      jumlahController.addListener((){
        if(currentIndex < _jumlah.length){
          _calculateTotal(currentIndex);
        }
      });

      hargaController.addListener((){
        if(currentIndex < _harga.length){
          _calculateTotal(currentIndex);
        }
      });

      _namaBiaya.add(TextEditingController());
      _jumlah.add(jumlahController);
      _harga.add(hargaController);
      _total.add(totalController);
    });
  }

  // void addBahanBakuForm() {
  //   setState(() {
  //     bahanBakuData.add("");
  //     _selectedUnits.add(null);

  //     final jumlahController = TextEditingController();
  //     final hargaController = TextEditingController();
  //     final totalController = TextEditingController();

  //     final currentIndex = _jumlah.length;

  //     jumlahController.addListener(() {
  //       if (currentIndex < _jumlah.length) {
  //         // Pastikan index masih valid
  //         _calculateTotal(currentIndex);
  //       }
  //     });

  //     hargaController.addListener(() {
  //       if (currentIndex < _harga.length) {
  //         // Pastikan index masih valid
  //         _calculateTotal(currentIndex);
  //       }
  //     });

  //     _namaBahanBaku.add(TextEditingController());
  //     _jumlah.add(jumlahController);
  //     _harga.add(hargaController);
  //     _totalHarga.add(totalController);
  //   });
  // }

  void removeBiayaTetapForm(int index) {
    setState(() {
      if (biayaTetapData.length > 1) {
        // Cegah semua terhapus
        biayaTetapData.removeAt(index);
        _namaBiaya.removeAt(index);
        _jumlah.removeAt(index);
        _harga.removeAt(index);
        _total.removeAt(index);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Minimal harus ada satu entri overhead pabrik.'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    });
  }

  void _calculateTotal(int index) {
    if (index < 0 || index >= _jumlah.length || index >= _harga.length) return;

    final jumlah = int.tryParse(_jumlah[index].text) ?? 0;
    final harga = int.tryParse(_harga[index].text) ?? 0;
    final total = jumlah * harga;

    if (index < _total.length) {
      _total[index].text = total.toString();
    }
  }

  @override
  void dispose() {
    for (var controller in _namaBiaya) {
      controller.dispose();
    }
    for (var controller in _jumlah) {
      controller.dispose();
    }
    for (var controller in _harga) {
      controller.dispose();
    }
    for (var controller in _total) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _page = widget.currentPage;
    addBiayaTetapForm();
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
                // crossAxisAlignment: CrossAxisAlignment.stretch,
                // mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 20),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Text("BIAYA TETAP",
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
                    child: SingleChildScrollView(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom +
                              20, // Tambah padding bawah saat keyboard muncul
                          top: 20,
                          left: 16,
                          right: 16,
                        ),
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Column(children: [
                          ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: biayaTetapData.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  height: 410,
                                  width: 350,
                                  padding: const EdgeInsets.only(
                                      top: 20, right: 20, left: 20),
                                  decoration: BoxDecoration(
                                    color: Colors.green[400],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.only(left: 12),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Nama Biaya',
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 280,
                                        height: 50,
                                        child: TextFormField(
                                          controller: _namaBiaya[index],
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
                                      SizedBox(height: 15),
                                      Container(
                                        margin: const EdgeInsets.only(left: 12),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Jumlah',
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 280,
                                        height: 50,
                                        child: TextFormField(
                                          controller: _jumlah[index],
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
                                      SizedBox(height: 15),
                                      Container(
                                        margin: const EdgeInsets.only(left: 12),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Harga',
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 280,
                                        height: 50,
                                        child: TextFormField(
                                          controller: _harga[index],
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
                                      SizedBox(height: 15),
                                      Container(
                                        margin: const EdgeInsets.only(left: 12),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Total',
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 280,
                                        height: 50,
                                        child: TextFormField(
                                          enabled: false,
                                          readOnly: true,
                                          controller: _total[index],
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
                                      

                                      Container(
                                          margin: const EdgeInsets.only(top: 5),
                                          child: Align(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                children: [
                                                  IconButton(
                                                    onPressed: () {
                                                      addBiayaTetapForm();
                                                    },
                                                    icon: Icon(
                                                        Symbols.library_add,
                                                        color: Colors.white,
                                                        // fill: 1,
                                                        size: 25),
                                                  ),
                                                  IconButton(
                                                      onPressed: () {
                                                        removeBiayaTetapForm(index);
                                                      },
                                                      icon: Icon(
                                                        Symbols
                                                            .do_not_disturb_on,
                                                        // fill: 1,
                                                        color: Colors.white,
                                                        size: 28,
                                                      ))
                                                ],
                                              )))
                                    ],
                                  ),
                                );
                              }),
                        ])),
                  ),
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
                        

                        for (int i = 0; i < _harga.length; i++) {
                          String namaBiayaText = _namaBiaya[i].text.trim();
                          String jumlahText = _jumlah[i].text.trim();
                          String hargaText = _harga[i].text.trim();
                          String totalText = _total[i].text.trim();


                          if (namaBiayaText.isEmpty || jumlahText.isEmpty ||
                          hargaText.isEmpty || totalText.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Data pada entri ke-${i + 1} belum lengkap."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return; // Hentikan proses jika ada yang tidak valid
                          }

                          if (int.tryParse(jumlahText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Jumlah harus berupa angka pada entri ke-${i + 1}."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          if(int.tryParse(hargaText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Harga harus berupa angka pada entri ke-${i +1}"),
                                backgroundColor: Colors.red,)
                            );
                            return;
                          }

                          if(int.tryParse(totalText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Total harus berupa angka pada entri ke-${i + 1}"),
                                backgroundColor: Colors.red,),
                            );
                            return;
                          }

                        }

                        // ini insert semua hal yang harus ada
                        // await AllSeeder().insertAll();

                        // dibawah ini biaya tetap pada page saat ini
                        int? idProduk = ProdukSession().idProduk;
                        // Tahap 2: Semua valid, baru simpan ke database
                        for (int i = 0; i < _jumlah.length; i++) {
                          String namaBiaya = _namaBiaya[i].text.trim();
                          int jumlah = int.parse(_jumlah[i].text.trim());
                          int harga = int.parse(_harga[i].text.trim());
                          int total = int.parse(_total[i].text.trim());

                          var biayaTetap = BiayaTetaps(idProduk: idProduk, 
                          namaBiaya: namaBiaya, jumlah: jumlah, harga: harga, total: total);

                          int idBiayaTetap = await dbHelper.insertBiayaTetap(biayaTetap);
                          print("Data Biaya Tetap berhasil dimasukkan dengan ID: $idBiayaTetap"); 
                        }

                        // dibawah ini biaya tetap yang constant
                        const String NAMA_BIAYA = "TOTAL BIAYA PENYUSUTAN";
                        const int JUMLAH = 1;
                        final int harga = await dbHelper.getTotalBiayaPenyusutanBerdasarkanIdProduk(idProduk: idProduk);
                        final int total = harga;
                        
                        var biayaTetap2 = BiayaTetaps(
                          idProduk: idProduk,
                          namaBiaya: NAMA_BIAYA,
                          jumlah: JUMLAH,
                          harga: harga,
                          total: total);
                        
                        int idBiayaTetap2 = await dbHelper.insertBiayaTetap(biayaTetap2);
                        print("Data Biaya Tetap2 berhasil dimasukkan dengan ID: $idBiayaTetap2"); 

                        // dibawah ini menampikan semua data biaya tetap
                        print("Biaya Tetap Data Adalah");
                        var biayaTetapData = await dbHelper.getBiayaTetap();
                        for(var btd in biayaTetapData){
                          print(btd);
                        }

                        // dibawah ini total biaya tetap
                        int tbt = await dbHelper.getSumBiayaTetap(idProduk: idProduk);
                        print("TOTAL BIAYA TETAP ADALAH $tbt");

                        var totalBiayaTetap = TotalBiayaTetap(idProduk: idProduk, totalBiayaTetap: tbt);

                        int idTotalBiayaTetap = await dbHelper.insertTotalBiayaTetap(totalBiayaTetap);
                        print("ID TOTAL BIAYA TETAP ADALAH === $idTotalBiayaTetap");

                        print("TOTAL BIAYA TETAP ADALAH === ");
                        var totalBiayaTetapData = await dbHelper.getTotalBiayaTetap();
                        for (var tbtd in totalBiayaTetapData){
                          print(tbtd);
                        }

                        // dibawah ini total biaya
                        int data1 = await dbHelper.getTotalBiayaVariabelData(idProduk: idProduk);
                        int data2 = await dbHelper.getJumlahHariKerjaPerbulanOnProduks(idProduk: idProduk);
                        int data3 = await dbHelper.getTotalBiayaTetapData(idProduk: idProduk);
                        print("TOTAL BIAYA >>> DATA1 = $data1, DATA2 = $data2, DATA3 = $data3");
                        
                        int hasil = (data1 * data2) + data3;
                        print("HASIL TOTAL BIAYA ADALAH ADALAH $hasil");
                        var totalBiayaBaru = TotalBiaya(
                          idProduk: idProduk,
                          totalBiayaVariabel: data1,
                          jumlahHariKerjaPerbulan: data2,
                          totalBiayaTetap: data3,
                          totalBiaya: hasil);
    
                        int idTotalBiaya = await dbHelper.insertTotalBiaya(totalBiayaBaru);
                        print("ID TOTAL BIAYA ADALAH $idTotalBiaya");

                        var totalBiayaData = await dbHelper.getTotalBiaya();
                        
                        for(var data in totalBiayaData){
                          print("TOTAL BIAYA ADALAH = $data");
                        }

                        // dibawah ini harga pokok produksi
                        int data4 = await dbHelper.getTotalBiayaOnly(idProduk: idProduk);
                        int data5 = await dbHelper.getKapasitasProduksiPerbulan(idProduk: idProduk);

                        double result = data4 / data5;
                        double hasilPembersihanAngka = result .ceilToDouble();
                        print("HARGA POKOK PRODUKSI $hasilPembersihanAngka");

                        var hargaPokokProduksi = HargaPokokProduksi(idProduk: idProduk, hargaPokokProduksi: hasilPembersihanAngka);

                        int idHPP = await dbHelper.insertHargaPokokProduksi(hargaPokokProduksi);
                        print("ID HARGA POKOK PRODUKSI ADALAH $idHPP");

                        // int? idHargaPokokProduksi = idHPP;

                        List<Map<String, dynamic>> hargaPokoProduksiData = await dbHelper.getHargaPokokProduksi();
                        for(var data in hargaPokoProduksiData){
                          print("HARGA POKOK PRODUKSI = $data");
                        }

                        // AllSeeder().insertLabaDiharapkan();
                        // AllSeeder().insertHargaJual();


                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.green,
                            content: Text(
                                'Data berhasil dimasukkan'),
                          ),
                        );

                        setState(() {
                          widget.onPageChanged(ModelHppPage.expectedProfit);
                        });
                      },
                      child: Text(
                        'Submit',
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
