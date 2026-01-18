import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/products.dart';
import 'package:mafahim_app/db/models/tenaga_kerja_produksi.dart';
import 'package:mafahim_app/pages/page_model_hpp/biaya_penyusutan.dart';
import 'package:mafahim_app/pages/page_model_hpp/biaya_tetap.dart';
import 'package:mafahim_app/pages/page_model_hpp/detail_hasil.dart';
import 'package:mafahim_app/pages/page_model_hpp/hasil.dart';
import 'package:mafahim_app/pages/page_model_hpp/laba_diharapkan.dart';
import 'package:mafahim_app/pages/page_model_hpp/bahan_baku.dart';
import 'package:mafahim_app/pages/page_model_hpp/overhead_pabrik.dart';
import 'package:mafahim_app/session/akun_session.dart';
import 'package:mafahim_app/session/produk2_session.dart';
import 'package:mafahim_app/session/produk_session.dart';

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

enum SatuanKapasitasProduksi {
  pcs,
  lusin,
  gross,
}

enum SatuanWaktuKapasitasProduksi {
  hari,
  minggu,
  bulan,
  tahun,
}

enum SatuanWaktuGaji {
  harian,
  mingguan,
  bulanan,
}

class BuatModelHPP extends StatefulWidget {
  const BuatModelHPP({super.key});

  @override
  State<BuatModelHPP> createState() => _BuatModelHPPState();
}

class _BuatModelHPPState extends State<BuatModelHPP> {
  ModelHppPage _currentPage = ModelHppPage.initialPage;
  // List<Widget> _bahanBakuList = [];
  SatuanKapasitasProduksi? _selectedUnit;
  SatuanWaktuKapasitasProduksi? _selectedTimeUnit;
  SatuanWaktuGaji? _selectedWaktuGaji;
  TextEditingController _namaProduk = TextEditingController();
  TextEditingController _kapasitasProduksi = TextEditingController();
  TextEditingController _satuanKapasitasProduksi = TextEditingController();
  TextEditingController _satuanWaktuKapasitasProduksi = TextEditingController();
  TextEditingController _jumlahHariKerjaPerbulan = TextEditingController();
  final dbHelper = DatabaseHelper();

  TextEditingController _jumlahTenagaKerja = TextEditingController();
  TextEditingController _gaji = TextEditingController();
  TextEditingController _satuanGaji = TextEditingController();
  TextEditingController _totalGajiTenagaKerja = TextEditingController();

  @override
  void initState(){
    super.initState();

    _jumlahTenagaKerja.addListener(_hitungTotalGaji); 
    _gaji.addListener(_hitungTotalGaji);
  }

  @override
  void dispose() {
    _namaProduk.dispose();
    _kapasitasProduksi.dispose();
    _satuanKapasitasProduksi.dispose();
    _satuanWaktuKapasitasProduksi.dispose();
    _jumlahHariKerjaPerbulan.dispose();

    _jumlahTenagaKerja.dispose();
    _gaji.dispose();
    _satuanGaji.dispose();
    _totalGajiTenagaKerja.dispose();
    super.dispose();
  }

  void _resetProductForm() {
    _namaProduk.clear();
    _kapasitasProduksi.clear();
    _satuanKapasitasProduksi.clear();
    _satuanWaktuKapasitasProduksi.clear();
    _jumlahHariKerjaPerbulan.clear();
    _selectedUnit = null;
    _selectedTimeUnit = null;
  }

  void _resetEmployeeForm(){
    _jumlahTenagaKerja.clear();
    _gaji.clear();
    _satuanGaji.clear();
    _totalGajiTenagaKerja.clear();
  }



  void _hitungTotalGaji(){
    final jumlah = int.tryParse(_jumlahTenagaKerja.text) ?? 0;
    final gaji = int.tryParse(_gaji.text) ?? 0;
    final total = jumlah * gaji;

    _totalGajiTenagaKerja.text = total.toString();
  }

  bool isAngkaValid(String value) {
    return int.tryParse(value) != null;
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentPage) {
      case ModelHppPage.initialPage:
        return FutureBuilder<Widget>(
          future: _checkProduct(context),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Terjadi error: ${snapshot.error}'));
            } else {
              return snapshot.data!;
            }
          },
        );
      case ModelHppPage.makeProduct:
        return _makeProduct();
      case ModelHppPage.makeRawMaterial:
        return _makeRawMaterial();
      case ModelHppPage.employee:
        return _employee();
      case ModelHppPage.overheadFactory:
        return _overheadFactory();
      case ModelHppPage.depreciationExpense:
        return _depreciationExpense();
      case ModelHppPage.fixedCosts:
        return _fixedCosts();
      case ModelHppPage.expectedProfit:
        return _expectedProfit();
      case ModelHppPage.resultPage:
        return _resultPage();
      case ModelHppPage.detailResultPage:
        return _detailResultPage();
      default:
        return _resultPage();
    }
  }

  void changePage(ModelHppPage newPage) {
    if (newPage == ModelHppPage.makeProduct) {
      _resetProductForm();
    }

    if (newPage == ModelHppPage.employee){
      _resetEmployeeForm();
    }


    setState(() {
      _currentPage = newPage;
    });
  }

  Widget _buildInitialPage() {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Anda Belum Memiliki Model HPP",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "Silahkan Buat Model",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF005204),
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    onPressed: () {
                      setState(() {
                        _currentPage = ModelHppPage.makeProduct;
                      });
                    },
                    child: Text(
                      "Buat Model HPP",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<String> getFormattedDate() async {
    print("getFormattedDate dijalankan");
    DateTime now = await DateTime.now();
    String formattedDate =
        await DateFormat('EEEE, dd/MM/yyyy', 'id_ID').format(now);
    return formattedDate;
  }

  Widget _makeProduct() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  setState(() {
                    _currentPage = ModelHppPage.initialPage;
                  });
                },
              ),
            ),
            body: Container(
                height: double.infinity,
                margin: const EdgeInsets.only(top: 5, left: 20, right: 20),
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green[400],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const Text("PRODUK",
                          style: TextStyle(
                              fontSize: 28,
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Container(
                        margin: const EdgeInsets.only(left: 5),
                        child: const Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Nama Produk',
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
                          controller: _namaProduk,
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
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
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Kapasitas Produksi',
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
                          controller: _kapasitasProduksi,
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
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
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Satuan Kapasitas Produksi',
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
                                SatuanKapasitasProduksi.values.map((unit) {
                              final unitLabel = unit
                                  .name; // Flutter 2.15+ supports .name on enums
                              return ChoiceChip(
                                label: Text(unitLabel),
                                selected: _selectedUnit == unit,
                                selectedColor: Colors.white,
                                backgroundColor: Colors.green[100],
                                labelStyle: TextStyle(
                                  color: _selectedUnit == unit
                                      ? Color(0xFF005204)
                                      : Colors.black,
                                ),
                                onSelected: (selected) {
                                  setState(() {
                                    _selectedUnit = selected ? unit : null;
                                    _satuanKapasitasProduksi.text =
                                        selected ? unit.name : '';
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Container(
                        margin: const EdgeInsets.only(left: 5),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Satuan Waktu Kapasitas Produksi',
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
                                SatuanWaktuKapasitasProduksi.values.map((unit) {
                              final unitLabel = unit
                                  .name; // Flutter 2.15+ supports .name on enums
                              return ChoiceChip(
                                label: Text(unitLabel),
                                selected: _selectedTimeUnit == unit,
                                selectedColor: Colors.white,
                                backgroundColor: Colors.green[100],
                                labelStyle: TextStyle(
                                  color: _selectedTimeUnit == unit
                                      ? Color(0xFF005204)
                                      : Colors.black,
                                ),
                                onSelected: (selected) {
                                  setState(() {
                                    _selectedTimeUnit = selected ? unit : null;
                                    _satuanWaktuKapasitasProduksi.text =
                                        selected ? unit.name : '';
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Container(
                        margin: const EdgeInsets.only(left: 5),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Jumlah Hari Kerja / Bulan',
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
                          controller: _jumlahHariKerjaPerbulan,
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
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
                                color: Color(
                                    0xFF005204), // Warna border saat fokus
                                width: 2.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () async {
                          String namaProduk = _namaProduk.text.trim();
                          String satuanKapasitasProduksi =
                              _satuanKapasitasProduksi.text.trim();
                          String satuanWaktuKapasitasProduksi =
                              _satuanWaktuKapasitasProduksi.text.trim();

                          String kapasitasProduksi =
                              _kapasitasProduksi.text.trim();
                          String jumlahHariKerjaPerbulan =
                              _jumlahHariKerjaPerbulan.text.trim();

                          if (namaProduk.isEmpty ||
                              satuanKapasitasProduksi.isEmpty ||
                              satuanWaktuKapasitasProduksi.isEmpty ||
                              kapasitasProduksi.isEmpty ||
                              jumlahHariKerjaPerbulan.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                duration: const Duration(seconds: 1),
                                backgroundColor: Colors.blue,
                                content: Text('Semua field harus di isi !'),
                              ),
                            );
                            return;
                          }

                          if (isAngkaValid(kapasitasProduksi) &&
                              isAngkaValid(jumlahHariKerjaPerbulan)) {
                            int kapasitasProduksiTrue =
                                int.parse(kapasitasProduksi);
                            int jumlahHariKerjaPerbulanTrue =
                                int.parse(jumlahHariKerjaPerbulan);
                            print(
                                "KAPASITAS PRODUKSI === ${kapasitasProduksiTrue}");
                            print(
                                "JUMLAH HARI KERJA PERBULAN === ${jumlahHariKerjaPerbulanTrue}");

                            if (jumlahHariKerjaPerbulanTrue >= 31) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  duration: const Duration(seconds: 3),
                                  backgroundColor: Colors.blue,
                                  content: Text(
                                      'Data hari kerja perbulan tidak valid'),
                                ),
                              );
                              return;
                            }

                            int? idAkun = AkunSession().idAkun;
                            // int idAkun = 1;
                            String waktuSekarang = await getFormattedDate();

                            var produk = Products(
                                akunId: idAkun,
                                namaProduk: namaProduk,
                                kapasitasProduksi: kapasitasProduksiTrue,
                                satuanKapasitasProduksi:
                                    satuanKapasitasProduksi,
                                satuanWaktuKapasitasProduksi:
                                    satuanWaktuKapasitasProduksi,
                                jumlahHariKerjaPerbulan:
                                    jumlahHariKerjaPerbulanTrue,
                                createdAt: waktuSekarang);

                            var idProduk =
                                await DatabaseHelper().insertProduk(produk);
                            List<Map<String, dynamic>> produks =
                                await dbHelper.getProduk();
                            ProdukSession().idProduk = idProduk;

                            print("id = ${idProduk}\nProduks : ");
                            for (var produk in produks) {
                              print(produk);
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                duration: const Duration(seconds: 1),
                                backgroundColor: Colors.red,
                                content:
                                    Text('Pastikan input angka sudah benar'),
                              ),
                            );
                            return;
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              duration: const Duration(seconds: 2),
                              backgroundColor: Colors.green,
                              content: Text(
                                  "Berhasil memasukkan produk, dengan nama ${namaProduk}"),
                            ),
                          );

                          setState(() {
                            _currentPage = ModelHppPage.makeRawMaterial;
                          });
                        },
                        child: Text('Buat Produk',
                            style: TextStyle(color: Color(0xFF005204))),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                        ),
                      )
                    ],
                  ),
                ))));
  }

  Widget _makeRawMaterial() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.blue,
                      content: Text('Maaf Anda Tidak Bisa Kembali'),
                    ),
                  );
                  return;
                  // setState(() {
                  //   _currentPage = ModelHppPage.makeProduct;
                  // });
                },
              ),
            ),
            body: BahanBaku(
              currentPage: _currentPage,
              onPageChanged: changePage,
            )));
  }

  Widget _employee() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.blue,
                      content: Text('Maaf Anda Tidak Bisa Kembali'),
                    ),
                  );
                  return;
                  // setState(() {
                  //   _currentPage = ModelHppPage.makeRawMaterial;
                  // });
                },
              ),
            ),
            body: Container(
                height: double.infinity,
                margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green[400],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const Text("TENAGA KERJA",
                          style: TextStyle(
                              fontSize: 28,
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      Container(
                        margin: const EdgeInsets.only(left: 5),
                        child: const Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Jumlah Tenaga Kerja',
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
                          controller: _jumlahTenagaKerja,
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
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
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Gaji',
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
                          controller: _gaji,
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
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
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Satuan Gaji',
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
                            children: SatuanWaktuGaji.values.map((unit) {
                              final unitLabel = unit
                                  .name; // Flutter 2.15+ supports .name on enums
                              return ChoiceChip(
                                label: Text(unitLabel),
                                selected: _selectedWaktuGaji == unit,
                                selectedColor: Colors.white,
                                backgroundColor: Colors.green[100],
                                labelStyle: TextStyle(
                                  color: _selectedWaktuGaji == unit
                                      ? Color(0xFF005204)
                                      : Colors.black,
                                ),
                                onSelected: (selected) {
                                  setState(() {
                                    _selectedWaktuGaji = selected ? unit : null;
                                    _satuanGaji.text =
                                        selected ? unit.name : '';
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Container(
                        margin: const EdgeInsets.only(left: 5),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            'Total Gaji Tenaga Kerja',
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
                          controller: _totalGajiTenagaKerja,
                          readOnly: true,
                          enabled: false,
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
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
                                color: Color(
                                    0xFF005204), // Warna border saat fokus
                                width: 2.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () async {
                          String jumlahTenagaKerjaText =
                              _jumlahTenagaKerja.text.trim();
                          String gajiText = _gaji.text.trim();
                          String satuanGajiText = _satuanGaji.text.trim();
                          String totalGajiText =
                              _totalGajiTenagaKerja.text.trim();

                          if (jumlahTenagaKerjaText.isEmpty ||
                              gajiText.isEmpty ||
                              satuanGajiText.isEmpty ||
                              totalGajiText.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                duration: const Duration(seconds: 1),
                                backgroundColor: Colors.blue,
                                content: Text('Semua field harus di isi !'),
                              ),
                            );
                            return;
                          }

                          if (isAngkaValid(jumlahTenagaKerjaText) &&
                              isAngkaValid(gajiText) &&
                              isAngkaValid(totalGajiText)) {
                            int jumlahTenagaKerjaTrue =
                                int.parse(jumlahTenagaKerjaText);
                            int gajiTrue = int.parse(gajiText);
                            // Satuan Gaji Tidak Perlu
                            int totalGajiTrue = int.parse(totalGajiText);

                            print(
                                "JUMLAH TENAGA KERJA === ${jumlahTenagaKerjaTrue}");
                            print("TOTAL GAJI === ${totalGajiTrue}");

                            if (jumlahTenagaKerjaTrue <= 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  duration: const Duration(seconds: 3),
                                  backgroundColor: Colors.blue,
                                  content: Text(
                                      'Jumlah tenaga kerja tidak boleh kosong'),
                                ),
                              );
                              return;
                            }

                            // int? idAkun = AkunSession().idAkun;
                            int? idProduk = ProdukSession().idProduk;

                            var tenagaKerjaProduksiData = TenagaKerjaProduksi(
                                idProduk: idProduk,
                                jumlahTenagaKerja: jumlahTenagaKerjaTrue,
                                gaji: gajiTrue,
                                satuanGaji: satuanGajiText,
                                totalGajiTenagaKerja: totalGajiTrue);

                            var idTenagaKerjaProduksi = await DatabaseHelper()
                                .insertTenagaKerjaProduksi(
                                    tenagaKerjaProduksiData);
                            List<Map<String, dynamic>> tenagaKerjaProduksi =
                                await dbHelper.getTenagaKerjaProduksi();

                            print(
                                "id = ${idTenagaKerjaProduksi}\nTenaga Kerja : ");
                            for (var tenagaKerja in tenagaKerjaProduksi) {
                              print(tenagaKerja);
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                duration: const Duration(seconds: 1),
                                backgroundColor: Colors.red,
                                content:
                                    Text('Pastikan input angka sudah benar'),
                              ),
                            );
                            return;
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              duration: const Duration(seconds: 2),
                              backgroundColor: Colors.green,
                              content: Text(
                                  "Berhasil memasukkan data tenaga kerja dengan jumlah ${jumlahTenagaKerjaText}"),
                            ),
                          );

                          setState(() {
                            _currentPage = ModelHppPage.overheadFactory;
                          });
                        },
                        child: Text('Submit',
                            style: TextStyle(color: Color(0xFF005204))),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                        ),
                      )
                    ],
                  ),
                ))));
  }

  Widget _overheadFactory() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.blue,
                      content: Text('Maaf Anda Tidak Bisa Kembali'),
                    ),
                  );
                  return;
                  // setState(() {
                  //   _currentPage = ModelHppPage.employee;
                  // });
                },
              ),
            ),
            body: OverheadPabrik(
              currentPage: _currentPage,
              onPageChanged: changePage,
            )));
  }

  Widget _depreciationExpense() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.blue,
                      content: Text('Maaf Anda Tidak Bisa Kembali'),
                    ),
                  );
                  return;
                  // setState(() {
                  //   _currentPage = ModelHppPage.overheadFactory;
                  // });
                },
              ),
            ),
            body: BiayaPenyusutan(
              currentPage: _currentPage,
              onPageChanged: changePage,
            )));
  }

  Widget _fixedCosts() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.blue,
                      content: Text('Maaf Anda Tidak Bisa Kembali'),
                    ),
                  );
                  return;
                  // setState(() {
                  //   _currentPage = ModelHppPage.depreciationExpense;
                  // });
                },
              ),
            ),
            body: BiayaTetap(
              currentPage: _currentPage,
              onPageChanged: changePage,
            )));
  }

  Widget _expectedProfit() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: Text("Kembali", style: TextStyle(color: Colors.white)),
              backgroundColor: Color(0xFF005204),
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.blue,
                      content: Text('Maaf Anda Tidak Bisa Kembali'),
                    ),
                  );
                  return;
                  // setState(() {
                  //   _currentPage = ModelHppPage.fixedCosts;
                  // });
                },
              ),
            ),
            body: LabaDiharapkan(
              currentPage: _currentPage,
              onPageChanged: changePage,
            )));
  }

  Widget _resultPage() {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            body: HasilHpp(
              currentPage: _currentPage,
              onPageChanged: changePage,
            )));
  }

  Widget _detailResultPage() {
    int? idProduk = Produk2Session().idProduk;

    return FutureBuilder(
      future: Future.wait([
        dbHelper.getNamaProduk(idProduk: idProduk),
        dbHelper.getTanggalDibuat(idProduk: idProduk)
      ]),
      builder:
          (context, AsyncSnapshot<List<List<Map<String, dynamic>>>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || snapshot.data == null) {
          return const Text("Terjadi kesalahan mengambil data.");
        }

        final namaProduk = snapshot.data![0].first['n'].toString();
        final tanggalDibuat = snapshot.data![1].first['c'].toString();

        return SafeArea(
            child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  title: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$namaProduk - Model",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        Text(
                          tanggalDibuat,
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        )
                      ],
                    ),
                  ),
                  backgroundColor: Color(0xFF005204),
                  leading: IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      setState(() {
                        _currentPage = ModelHppPage.resultPage;
                      });
                    },
                  ),
                ),
                body: DetailHasil(
                  currentPage: _currentPage,
                  onPageChanged: changePage,
                )));
      },
    );
  }

  Future<Widget> _checkProduct(BuildContext context) async {
    int? idAkun = AkunSession().idAkun; 
    List<Map<String, dynamic>> hasil = await dbHelper.getProdukBerdasarkanIdAkun(idAkun: idAkun);
    print("Fungsi _checkProduct() di eksekusi");

    // Cek apakah hasil adalah data dummy dengan value 0
    if (hasil.length == 1 && hasil.first['value'] == 0) {
      // Alihkan ke halaman jika data tidak ada
      return _buildInitialPage();
    } else {
      // Alihkan ke halaman jika data ada
      return _resultPage();
    }
  }
}
