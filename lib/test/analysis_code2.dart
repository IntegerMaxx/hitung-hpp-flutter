import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/bahan_baku_test.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mafahim_app/pages/page_model_hpp/overhead_pabrik.dart';
import 'package:sqflite/sqflite.dart';

enum ModelHppPage {
  initialPage,
  makeProduct,
  makeRawMaterial,
  employee,
  overheadFactory,
  depreciationExpense,
  fixedCosts,
  expectedProfit,
  resultPage,
  detailResultPage,
}

class AnalysisCode2 extends StatefulWidget {
  const AnalysisCode2({super.key});

  @override
  State<AnalysisCode2> createState() => _AnalysisCode2State();
}

class _AnalysisCode2State extends State<AnalysisCode2> {
  ModelHppPage _currentPage = ModelHppPage.initialPage;
  // List<Widget> _bahanBakuList = [];
  SatuanKapasitasProduksi? _selectedUnit;
  SatuanWaktuKapasitasProduksi? _selectedTimeUnit;

  @override
  Widget build(BuildContext context) {
    switch (_currentPage) {
      case ModelHppPage.initialPage:
      // return _buildInitialPage();
      case ModelHppPage.makeProduct:
      // return _makeProduct();
      case ModelHppPage.makeRawMaterial:
        return _makeRawMaterial();
      default:
        return _makeRawMaterial();
    }
  }

  void changePage(ModelHppPage newPage) {
    setState(() {
      _currentPage = newPage;
    });
  }

  Widget _makeRawMaterial() {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  setState(() {
                    _currentPage = ModelHppPage.makeProduct;
                  });
                },
              ),
            ),
            body: BahanBaku(
              currentPage: _currentPage,
              onPageChanged: changePage,
            )));
  }
}

enum SatuanBerat {
  gram,
  kg,
  ton,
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
  List<String> bahanBakuData = ['a'];
  late ModelHppPage _page;
  SatuanBerat? _selectedUnit;
  List<SatuanBerat?> selectedUnits = [];
  final dbHelper = DatabaseHelper();
  List<TextEditingController> _jumlah = [];
  List<TextEditingController> _harga = [];
  List<TextEditingController> _total = [];
  TextEditingController _satuanBerat = TextEditingController();
  



  void removeBahanBakuForm(int index) {
  setState(() {
    if (bahanBakuData.length > 1) { // Cegah semua terhapus
      bahanBakuData.removeAt(index);
      selectedUnits.removeAt(index);
      _jumlah.removeAt(index);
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
                                  height: 280,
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
                                      Container(
                                        margin: const EdgeInsets.only(left: 5),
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

                        // setState(() {
                        //   widget.onPageChanged(ModelHppPage.employee);
                        // });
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
