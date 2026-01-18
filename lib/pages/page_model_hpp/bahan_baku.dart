import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/bahan_baku.dart';
import 'package:mafahim_app/db/models/total_biaya_bahan_baku.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:mafahim_app/session/produk_session.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mafahim_app/pages/page_model_hpp/overhead_pabrik.dart';

enum SatuanBerat {
  gram,
  kg,
  ton,
  pcs
}

class BahanBaku extends StatefulWidget {
  final ModelHppPage currentPage;
  final void Function(ModelHppPage) onPageChanged;

  const BahanBaku(
      {super.key, required this.currentPage, required this.onPageChanged});

  @override
  State<BahanBaku> createState() => _BahanBakuState();
}

class _BahanBakuState extends State<BahanBaku> {
  // Simpan data, bukan Widget
  List<String> bahanBakuData = [];
  late ModelHppPage _page;
  List<SatuanBerat?> _selectedUnits = [];
  final List<TextEditingController> _namaBahanBaku = [];
  final List<TextEditingController> _jumlah = [];
  final List<TextEditingController> _harga = [];
  final List<TextEditingController> _totalHarga = [];
  final dbHelper = DatabaseHelper();

  void addBahanBakuForm() {
    setState(() {
      bahanBakuData.add("");
      _selectedUnits.add(null);

      final jumlahController = TextEditingController();
      final hargaController = TextEditingController();
      final totalController = TextEditingController();

      final currentIndex = _jumlah.length;

      jumlahController.addListener(() {
        if (currentIndex < _jumlah.length) {
          // Pastikan index masih valid
          _calculateTotal(currentIndex);
        }
      });

      hargaController.addListener(() {
        if (currentIndex < _harga.length) {
          // Pastikan index masih valid
          _calculateTotal(currentIndex);
        }
      });

      _namaBahanBaku.add(TextEditingController());
      _jumlah.add(jumlahController);
      _harga.add(hargaController);
      _totalHarga.add(totalController);
    });
  }

  void removeBahanBakuForm(int index) {
    setState(() {
      if (bahanBakuData.length > 1) {
        // Cegah semua terhapus
        bahanBakuData.removeAt(index);
        _selectedUnits.removeAt(index);
        _jumlah.removeAt(index);
        _namaBahanBaku.removeAt(index);
        _harga.removeAt(index);
        _totalHarga.removeAt(index);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Minimal harus ada satu entri bahan baku.'),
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
    addBahanBakuForm();
  }

  void _calculateTotal(int index) {
  if (index < 0 || index >= _jumlah.length || index >= _harga.length) return;

  final jumlah = int.tryParse(_jumlah[index].text) ?? 0;
  final harga = int.tryParse(_harga[index].text) ?? 0;
  final total = jumlah * harga;

  if (index < _totalHarga.length) {
    _totalHarga[index].text = total.toString();
  }
}

  @override
  void dispose() {
    for (var controller in _namaBahanBaku) {
      controller.dispose();
    }
    for (var controller in _jumlah) {
      controller.dispose();
    }
    for (var controller in _harga) {
      controller.dispose();
    }
    for (var controller in _totalHarga) {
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
                      child: Text("BAHAN BAKU",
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
                              itemCount: bahanBakuData.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  height: 498,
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
                                        margin: const EdgeInsets.only(left: 5),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Nama Bahan Baku',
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
                                          controller: _namaBahanBaku[index],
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
                                        margin: const EdgeInsets.only(left: 5),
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
                                        margin: const EdgeInsets.only(left: 5),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Satuan',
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
                                            children:
                                                SatuanBerat.values.map((unit) {
                                              final unitLabel = unit
                                                  .name; // Flutter 2.15+ supports .name on enums
                                              return ChipTheme(
                                                data: ChipTheme.of(context).copyWith(
                                                  labelPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                                  padding: EdgeInsets.all(0)
                                                ),
                                              
                                              child: ChoiceChip(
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
                                                    _selectedUnits[index] =
                                                        selected ? unit : null;
                                                  });
                                                },
                                              ));
                                            }).toList(),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 15),
                                      Container(
                                        margin: const EdgeInsets.only(left: 5),
                                        child: const Align(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            'Harga Satuan',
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
                                        margin: const EdgeInsets.only(left: 5),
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
                                      // SizedBox(height: 15),

                                      Container(
                                          margin: const EdgeInsets.only(top: 5),
                                          child: Align(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                children: [
                                                  IconButton(
                                                    onPressed: () {
                                                      addBahanBakuForm();
                                                    },
                                                    icon: Icon(
                                                        Symbols.library_add,
                                                        color: Colors.white,
                                                        // fill: 1,
                                                        size: 25),
                                                  ),
                                                  IconButton(
                                                      onPressed: () {
                                                        removeBahanBakuForm(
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
                        for (int i = 0; i < _jumlah.length; i++) {
                          String namaBahanBakuText =
                              _namaBahanBaku[i].text.trim();
                          String jumlahText = _jumlah[i].text.trim();
                          SatuanBerat? satuan = _selectedUnits[i];
                          String hargaText = _harga[i].text.trim();
                          String totalHargaText = _totalHarga[i].text.trim();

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

                          if (int.tryParse(hargaText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Harga harus berupa angka pada entri ke-${i + 1}."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          if (int.tryParse(totalHargaText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Total harga harus berupa angka pada entri ke-${i + 1}."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          if (jumlahText.isEmpty ||
                              satuan == null ||
                              namaBahanBakuText.isEmpty ||
                              hargaText.isEmpty ||
                              totalHargaText.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Data pada entri ke-${i + 1} belum lengkap."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return; // Hentikan proses jika ada yang tidak valid
                          }
                        }

                        int totalSemuaHarga = 0;
                        for (var controller in _totalHarga) {
                          totalSemuaHarga += int.parse(controller.text.trim());
                        }
                        print(
                            "Total semua harga bahan baku adalah: $totalSemuaHarga");

                        // Tahap 2: Semua valid, baru simpan ke database
                        for (int i = 0; i < _jumlah.length; i++) {
                          String namaBahanBakuText =
                              _namaBahanBaku[i].text.trim();
                          int jumlah = int.parse(_jumlah[i].text.trim());
                          SatuanBerat? satuan = _selectedUnits[i];
                          int harga = int.parse(_harga[i].text.trim());
                          int totalHarga =
                              int.parse(_totalHarga[i].text.trim());
                          int? idProduk = ProdukSession().idProduk;

                          var bahanBaku = BahanBakus(
                            idProduk: idProduk,
                            namaBahanBaku: namaBahanBakuText,
                            jumlah: jumlah,
                            satuanBerat: satuan!.name,
                            harga: harga,
                            totalHarga: totalHarga,
                          );

                          var idBahanBaku =
                              await dbHelper.insertBahanBaku(bahanBaku);
                          print(
                              "Data berhasil dimasukkan dengan ID: $idBahanBaku");
                        }
                        int? idProduk = ProdukSession().idProduk;
                        var totalBiayaBahanBaku2 = TotalBiayaBahanBakus(
                            idProduk: idProduk,
                            totalBiayaBahanBaku: totalSemuaHarga);
                        var idTotalBiayaBahanBaku = await dbHelper
                            .insertTotalBiayaBahanBAku(totalBiayaBahanBaku2);
                        print(
                            "Data totalBiayaBahanBaku berhasil dimasukkan dengan ID: $idTotalBiayaBahanBaku");

                        List<Map<String, dynamic>> bahanBakuData =
                            await dbHelper.getBahanBaku();
                        print('Bahan Baku adalah == ');
                        for (var bahanBaku in bahanBakuData) {
                          print(bahanBaku);
                        }

                        List<Map<String, dynamic>> totalBiayaBahanBakuData =
                            await dbHelper.getTotalBiayaBahanBaku();
                        print("Total Biaya Bahan Baku adalah == ");
                        for (var totalBiayaBahanBaku3
                            in totalBiayaBahanBakuData) {
                          print(totalBiayaBahanBaku3);
                        }

                        // Tampilkan snackBar sukses setelah semua disimpan
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.green,
                            content: Text(
                                'Semua data berhasil disimpan'),
                          ),
                        );

                        // Pindah halaman jika perlu
                        widget.onPageChanged(ModelHppPage.employee);
                      },
                      child: Text(
                        'Masukkan Bahan',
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
