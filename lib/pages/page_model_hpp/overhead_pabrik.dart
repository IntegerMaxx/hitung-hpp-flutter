import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/db/models/overhead_pabrik.dart';
import 'package:mafahim_app/db/models/total_biaya_variabel.dart';
import 'package:mafahim_app/db/models/total_biaya_variabel_perunit.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mafahim_app/session/produk_session.dart';


enum SatuanWaktu {
  hari,
  minggu,
  bulan,
}

class OverheadPabrik extends StatefulWidget {
  final ModelHppPage currentPage;
  final void Function(ModelHppPage) onPageChanged;

  const OverheadPabrik(
      {super.key, required this.currentPage, required this.onPageChanged});

  @override
  State<OverheadPabrik> createState() => _OverheadPabrikState();
}

class _OverheadPabrikState extends State<OverheadPabrik> {
  // Simpan data, bukan Widget
  List<String> overheadPabrikData = [];
  late ModelHppPage _page;
  List<SatuanWaktu?> _selectedUnits = [];
  final List<TextEditingController> _namaBiaya = [];
  final List<TextEditingController> _harga = [];
  final dbHelper = DatabaseHelper();
  
  void addOverheadPabrikForm() {
    setState(() {
      overheadPabrikData.add(""); // Tambahkan data kosong untuk item baru
      _selectedUnits.add(null);
      _namaBiaya.add(TextEditingController());
      _harga.add(TextEditingController());
    });
  }

  void removeOverheadPabrikForm(int index) {
    setState(() {
      if (overheadPabrikData.length > 1) {
        // Cegah semua terhapus
        overheadPabrikData.removeAt(index);
        _selectedUnits.removeAt(index);
        _namaBiaya.removeAt(index);
        _harga.removeAt(index);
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

  @override
  void initState() {
    super.initState();
    _page = widget.currentPage;
    addOverheadPabrikForm();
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
                      child: Text("OVERHEAD PABRIK",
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
                              itemCount: overheadPabrikData.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  height: 320,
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
                                            'Satuan waktu',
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
                                                SatuanWaktu.values.map((unit) {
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
                                      // SizedBox(height: 15),

                                      Container(
                                          margin: const EdgeInsets.only(top: 5),
                                          child: Align(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                children: [
                                                  IconButton(
                                                    onPressed: () {
                                                      addOverheadPabrikForm();
                                                    },
                                                    icon: Icon(
                                                        Symbols.library_add,
                                                        color: Colors.white,
                                                        // fill: 1,
                                                        size: 25),
                                                  ),
                                                  IconButton(
                                                      onPressed: () {
                                                        removeOverheadPabrikForm(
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
                          String hargaText = _harga[i].text.trim();
                          SatuanWaktu? satuanWaktu = _selectedUnits[i];


                          if (namaBiayaText.isEmpty || hargaText.isEmpty || 
                          satuanWaktu == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Data pada entri ke-${i + 1} belum lengkap."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return; // Hentikan proses jika ada yang tidak valid
                          }

                          if (int.tryParse(hargaText) == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Jumlah harus berupa angka pada entri ke-${i + 1}."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                        }

                        int totalSemuaHarga = 0;
                        for (var controller in _harga) {
                          totalSemuaHarga += int.parse(controller.text.trim());
                        }
                        print( "Total semua harga overhead pabrik adalah: $totalSemuaHarga");

                        // Tahap 2: Semua valid, baru simpan ke database
                        for (int i = 0; i < _harga.length; i++) {
                          String namaBiaya = _namaBiaya[i].text.trim();
                          int harga = int.parse(_harga[i].text.trim());
                          SatuanWaktu? satuan = _selectedUnits[i];
                          int? idProduk = ProdukSession().idProduk;

                          

                          var overheadPabrik = OverheadPabriks(idProduk: idProduk, 
                          namaBiaya: namaBiaya, satuanWaktu: satuan!.name, harga: harga);

                          var idOverheadPabrik = await dbHelper.insertOverheadPabrik(overheadPabrik);
                          print("Data Overhead Pabrik berhasil dimasukkan dengan ID: $idOverheadPabrik"); 
                        }

                        List<Map<String, dynamic>> overheadPabrikData = await dbHelper.getOverheadPabrik();
                        print('Overhead Pabrik adalah == ');
                        for (var overhead in overheadPabrikData) {
                          print(overhead);
                        }

                        int? idProduk = ProdukSession().idProduk;
                        print("ID PRODUK ADALAH == ${idProduk}");

                        var data1 = await dbHelper.getTotalBiayaBahanBakuData(idProduk);
                        var data2 = await dbHelper.getTotalGajiTenagaKerja(idProduk);
                        var data3 = await dbHelper.getTotalHargaOverheadPabrik(idProduk);

                        if(data1 != null && data2 != null && data3 != 0){
                          int? totalBiayaBahanBaku = data1['total_biaya_bahan_baku'] as int?;
                          int? totalGajiTenagaKerja = data2['total_gaji_tenaga_kerja'] as int?;
                          int totalHargaOverheadPabrik = data3;
                          
                          print("TOTAL BIAYA BAHAN BAKU == ${totalBiayaBahanBaku}");
                          print("TOTAL GAJI TENAGA KERJA == ${totalGajiTenagaKerja}");
                          print("TOTAL HARGA OVERHEAD PABRIK == ${totalHargaOverheadPabrik}");

                          int? result2 = totalBiayaBahanBaku! + totalGajiTenagaKerja! + totalHargaOverheadPabrik;
                          var totalBiayaVariabel = TotalBiayaVariabel(idProduk: idProduk,
                          totalBiayaVariabel: result2);

                          var idTotalBiayaVariabel = await dbHelper.insertTotalBiayaVariabel(totalBiayaVariabel);
                          print("Data Total Biaya Variabel berhasil dimasukkan dengan ID: ${idTotalBiayaVariabel}");
                          List<Map<String, dynamic>> totalBiayaVariabelData = await dbHelper.getTotalBiayaVariabel();
                          
                          print('Total Biaya Variabel adalah == ');
                          for (var tbv in totalBiayaVariabelData) {
                            print(tbv);
                          }

                          int biayaVariabelPerunitData = await dbHelper.getBiayaVariabelPerunit(idProduk, idTotalBiayaVariabel);
                          print("BIAYA VARIABEL PERUNIT ADALAH === ${biayaVariabelPerunitData}");
                          


                          var biayaVariabelPerunit = TotalBiayaVariabelPerunit(
                            idProduk: idProduk, idTotalBiayaVariabel: idTotalBiayaVariabel,
                            biayaVariabelPerunit: biayaVariabelPerunitData);

                          var idBiayaVariabelPerunit = await dbHelper.insertBiayaVariabelPerunit(biayaVariabelPerunit);
                          print("Data Total Biaya Variabel berhasil dimasukkan dengan ID: ${idBiayaVariabelPerunit}");


                          var biayaVariabelPerunitData2 = await dbHelper.getBiayaVariabelPerunits();
                          print("BIAYA VARIABEL PERUNIT ADALAH == ");
                          for(var bvp in biayaVariabelPerunitData2){
                            print(bvp);
                          }

                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Maaf pada data1 atau data2 atau data3 terdapat null"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                        }


                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.green,
                            content: Text(
                                'Data berhasil tersimpan'),
                          ),




                        );

                        setState(() {
                          widget.onPageChanged(ModelHppPage.depreciationExpense);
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
