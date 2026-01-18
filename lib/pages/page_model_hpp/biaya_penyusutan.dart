import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/biaya_penyusutans.dart';
import 'package:mafahim_app/db/models/total_biaya_penyusutan.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:mafahim_app/session/produk_session.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mafahim_app/pages/page_model_hpp/overhead_pabrik.dart';

enum SatuanMasaPenyusutan { minggu, bulan }

class BiayaPenyusutan extends StatefulWidget {
  final ModelHppPage currentPage;
  final void Function(ModelHppPage) onPageChanged;

  const BiayaPenyusutan(
      {super.key, required this.currentPage, required this.onPageChanged});

  @override
  State<BiayaPenyusutan> createState() => _BiayaPenyusutanState();
}

class _BiayaPenyusutanState extends State<BiayaPenyusutan> {
  // Simpan data, bukan Widget
  List<String> biayaPenyusutanData = [];
  late ModelHppPage _page;
  final List<SatuanMasaPenyusutan?> _selectedUnits = [];
  final List<TextEditingController> _namaBiaya = [];
  final List<TextEditingController> _jumlah = [];
  final List<TextEditingController> _harga = [];
  final List<TextEditingController> _totalHarga = [];
  final List<TextEditingController> _masaPenyusutan = [];
  final List<TextEditingController> _totalPenyusutan = [];
  final dbHelper = DatabaseHelper();


  void addBiayaPenyusutanForm() {
    setState(() {
      biayaPenyusutanData.add(""); // Tambahkan data kosong untuk item baru
      _selectedUnits.add(null); // Tambahkan unit kosong untuk item baru

      final hargaController = TextEditingController();
      final masaPenyusutanController = TextEditingController();
      final totalPenyusutan = TextEditingController();
      final totalHarga = TextEditingController();

      final currentIndex = _harga.length;

      hargaController.addListener(() {
        if(currentIndex < _harga.length){
          _calculateTotal2(currentIndex);
        }
      });

      totalHarga.addListener(() {
        if(currentIndex < _harga.length){
          _calculateTotal(currentIndex);
        }
      });

      masaPenyusutanController.addListener(() {
        if(currentIndex < _harga.length){
          _calculateTotal(currentIndex);
        }
      });



      _namaBiaya.add(TextEditingController());
      _jumlah.add(TextEditingController());
      _harga.add(hargaController);
      _totalHarga.add(totalHarga);
      _masaPenyusutan.add(masaPenyusutanController);
      _totalPenyusutan.add(totalPenyusutan);



    });
  }

  void removeBiayaPenyusutanForm(int index) {
    setState(() {
      if (biayaPenyusutanData.length > 1) {
        // Cegah semua terhapus
        biayaPenyusutanData.removeAt(index);
        _selectedUnits.removeAt(index);
        _namaBiaya.removeAt(index);
        _jumlah.removeAt(index);
        _harga.removeAt(index);
        _masaPenyusutan.removeAt(index);
        _totalPenyusutan.removeAt(index);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Minimal harus ada satu entri biaya penyusutan.'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _page = widget.currentPage;
    addBiayaPenyusutanForm();
  }

  void _calculateTotal(int index) {
    if (index < 0 || index >= _harga.length || index >= _masaPenyusutan.length) return;

    final hargaTotal = int.tryParse(_totalHarga[index].text) ?? 0;
    final masaPenyusutan = int.tryParse(_masaPenyusutan[index].text) ?? 1;
  
    // Konversi ke integer setelah pembagian
    final total = masaPenyusutan != 0 ? (hargaTotal / masaPenyusutan).ceil() : 0;

    if (index < _totalPenyusutan.length) {
      _totalPenyusutan[index].text = total.toString();
    }
  }

    void _calculateTotal2(int index) {
    if (index < 0 || index >= _jumlah.length || index >= _harga.length) return;

    final jumlah = int.tryParse(_jumlah[index].text) ?? 0;
    final harga = int.tryParse(_harga[index].text) ?? 1;
  
    // Konversi ke integer setelah pembagian
    final totalHarga = jumlah != 0 ? (jumlah * harga) : 0;

    if (index < _totalHarga.length) {
      _totalHarga[index].text = totalHarga.toString();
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
    for (var controller in _totalHarga){
      controller.dispose();
    }
    for (var controller in _masaPenyusutan) {
      controller.dispose();
    }
    for (var controller in _totalPenyusutan) {
      controller.dispose();
    }
    super.dispose();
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
                      child: Text("BIAYA PENYUSUTAN",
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
                              itemCount: biayaPenyusutanData.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  height: 660,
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
                                            'Total Harga',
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
                                          readOnly: true,
                                          enabled: false,
                                          controller: _totalHarga[index],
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
                                            'Masa Penyusutan',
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
                                          controller: _masaPenyusutan[index],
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
                                      SizedBox(height: 10),
                                      
                                      Container(
                                        margin: const EdgeInsets.only(left: 12),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Satuan Masa Penyusutan',
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        child: Align(
                                          alignment: Alignment.topLeft,
                                          child: Wrap(
                                            spacing: 10.0,
                                            children: SatuanMasaPenyusutan
                                                .values
                                                .map((unit) {
                                              final unitLabel = unit
                                                  .name; // Flutter 2.15+ supports .name on enums
                                              return ChoiceChip(
                                                label: Text(unitLabel),
                                                selected:
                                                    _selectedUnits[index] ==
                                                        unit,
                                                selectedColor: Colors.white,
                                                backgroundColor:
                                                    Colors.green[100],
                                                labelStyle: TextStyle(
                                                  color: _selectedUnits == unit
                                                      ? Color(0xFF005204)
                                                      : Colors.black,
                                                ),
                                                onSelected: (selected) {
                                                  setState(() {
                                                    _selectedUnits[index] = selected ? unit : null;
                                                  });
                                                },
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 15),
                                      Container(
                                        margin: const EdgeInsets.only(left: 12),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Total Penyusutan',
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
                                          readOnly: true,
                                          enabled: false,
                                          controller: _totalPenyusutan[index],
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
                                                      addBiayaPenyusutanForm();
                                                    },
                                                    icon: Icon(
                                                        Symbols.library_add,
                                                        color: Colors.white,
                                                        // fill: 1,
                                                        size: 25),
                                                  ),
                                                  IconButton(
                                                      onPressed: () {
                                                        removeBiayaPenyusutanForm(
                                                            index);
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

                        // Tahap 1: Validasi semua entri terlebih dahulu
                        for (int i = 0; i < _harga.length; i++) {
                          String namaBiayaText = _namaBiaya[i].text.trim();
                          String jumlahText = _jumlah[i].text.trim();
                          String hargaText = _harga[i].text.trim();
                          String hargaTotalText = _totalHarga[i].text.trim();
                          String masaPenyusutanText = _masaPenyusutan[i].text.trim();
                          SatuanMasaPenyusutan? satuanMasaPenyusutan = _selectedUnits[i];
                          String totalPenyusutanText = _totalPenyusutan[i].text.trim();


                          if (namaBiayaText.isEmpty || jumlahText.isEmpty ||
                          hargaText.isEmpty || hargaTotalText.isEmpty ||
                          masaPenyusutanText.isEmpty || 
                          totalPenyusutanText.isEmpty || satuanMasaPenyusutan == null) {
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

                          if(int.tryParse(hargaText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Total Harga harus berupa angka pada entri ke-${i +1}"),
                                backgroundColor: Colors.red,)
                            );
                            return;
                          }

                          if(int.tryParse(masaPenyusutanText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Masa penyusutan harus berupa angka pada entri ke-${i + 1}"),
                                backgroundColor: Colors.red,),
                            );
                            return;
                          }

                          if(int.tryParse(totalPenyusutanText) == null){
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Total penyusutan harus berupa angka pada entri ke-${i + 1}"),
                                backgroundColor: Colors.red,)
                            );
                            return;
                          }

                        }


                        // Tahap 2: Semua valid, baru simpan ke database
                        for (int i = 0; i < _jumlah.length; i++) {
                          String namaBiaya = _namaBiaya[i].text.trim();
                          int jumlah = int.parse(_jumlah[i].text.trim());
                          int harga = int.parse(_harga[i].text.trim());
                          int totalHarga = int.parse(_totalHarga[i].text.trim());
                          int masaPenyusutan = int.parse(_masaPenyusutan[i].text.trim());
                          SatuanMasaPenyusutan? satuan = _selectedUnits[i];
                          int totalPenyusutan = int.parse(_totalPenyusutan[i].text.trim());
                          int? idProduk = ProdukSession().idProduk;



                          var biayaPenyusutan = BiayaPenyusutans(idProduk: idProduk, 
                          namaBiaya: namaBiaya, jumlah: jumlah, harga: harga, totalHarga: totalHarga, masaPenyusutan: masaPenyusutan,
                          satuanMasaPenyusutan: satuan!.name, totalPenyusutan: totalPenyusutan);

                          int idBiayaPenyusutan = await dbHelper.insertBiayaPenyusutan(biayaPenyusutan);
                          print("Data Biaya Penyusutan berhasil dimasukkan dengan ID: $idBiayaPenyusutan"); 

                          
                        }

                        int? idProduk = ProdukSession().idProduk;

                        List<Map<String, dynamic>> biayaPenyusutanData = await dbHelper.getBiayaPenyusutan();
                        print("Biaya Penyusutan Adalah === ");
                        for(var bpd in biayaPenyusutanData){
                          print(bpd);
                        }

                        List<Map<String, dynamic>> produks = await dbHelper.getProduk();
                        
                        print("id = ${idProduk}\nProduks : ");
                        for (var produk in produks) {
                          print(produk);
                        }

                        int countJenisBiaya = await dbHelper.getCountNamaBiayaOnBiayaPenyusutan(idProduk: idProduk);
                        print("JENIS BIAYA ADALAH === ${countJenisBiaya}");

                        int sumTotal = await dbHelper.getSumTotalOnBiayaPenyusutan(idProduk: idProduk);
                        print("TOTAL BIAYA PENYUSUTAN ADALAH === ${sumTotal}");

                        double hasil = sumTotal / countJenisBiaya;

                        var totalBiayaPenyusutan = TotalBiayaPenyusutan(
                          idProduk: idProduk, totalNamaBiaya: countJenisBiaya, totalBiayaPenyusutan: hasil);

                        int idTotalBiayaPenyusutan = await dbHelper.insertTotalBiayaPenyusutan(totalBiayaPenyusutan);
                        print("ID TOTAL BIAYA PENYUSUTAN ADALAH === ${idTotalBiayaPenyusutan}");

                        List<Map<String, dynamic>> getTableTotalBiayaPenyusutan = await dbHelper.getTotalBiayaPenyusutan();
                        for(var tbp in getTableTotalBiayaPenyusutan){
                          print(tbp);
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.green,
                            content: Text(
                                'Data berhasil dimasukkan'),
                          ),
                        );
                        setState(() {
                          widget.onPageChanged(ModelHppPage.fixedCosts);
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
