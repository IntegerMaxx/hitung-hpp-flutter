import 'package:flutter/material.dart';
import 'package:mafahim_app/db/db_helper.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';
import 'package:mafahim_app/session/akun_session.dart';
import 'package:mafahim_app/session/produk_session.dart';
import 'package:mafahim_app/session/produk2_session.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class HasilHpp extends StatefulWidget {
  final ModelHppPage currentPage;
  final void Function(ModelHppPage) onPageChanged;

  const HasilHpp(
      {super.key, required this.currentPage, required this.onPageChanged});

  @override
  State<HasilHpp> createState() => _HasilHppState();
}

class _HasilHppState extends State<HasilHpp> {
  // Simpan data, bukan Widget
  List<String> hasilHppData = [];
  late ModelHppPage _page;
  List<Map<String, dynamic>> _produkList = [];
  final dbHelper = DatabaseHelper();

  void addHasilHppForm() {
    setState(() {
      hasilHppData.add(""); // Tambahkan data kosong untuk item baru
    });
  }

  Future<void> fetchProduk() async {
    int? idAkun = AkunSession().idAkun;
    final result = await dbHelper.getProdukBerdasarkanIdAkun(idAkun: idAkun);
    setState(() {
      _produkList = result;
    });
  }

  @override
  void initState() {
    super.initState();
    _page = widget.currentPage;
    addHasilHppForm();
    fetchProduk();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: screenWidth,
        child: Stack(
          children: [
            RefreshIndicator(
              onRefresh: () async {
                await fetchProduk(); // ⬅️ panggil fetch di refresh
              },
              child: Container(
                margin: EdgeInsets.all(10),
                width: 400,
                height: 638,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: _produkList.length,
                  itemBuilder: (context, index) {
                    final produk = _produkList[index];

                    return Container(
                      width: 400,
                      child: Card(
                        margin: EdgeInsets.only(top: 4),
                        elevation: 0,
                        color: Colors.green[400],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: InkWell(
                          onTap: () {
                            Produk2Session().idProduk = produk['id'];
                            int? produkId = Produk2Session().idProduk;
                            print("PRODUK ID ADALAH == $produkId");

                            if (produk['id'] == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.blue,
                                  content: Text('Data kosong'),
                                ),
                              );
                            } else {
                              setState(() {
                                widget.onPageChanged(
                                    ModelHppPage.detailResultPage);
                              });
                            }
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Column(
                            children: [
                              ListTile(
                                title: Text(
                                  produk['nama_produk'] != null
                                      ? '${produk['nama_produk']} - Model'
                                      : 'Produk Tidak Tersedia - Model',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                subtitle: Text(
                                  produk['created_at'] ?? '',
                                  style: const TextStyle(color: Colors.white),
                                ),
                                trailing: PopupMenuButton<String>(
                                  color: Colors.white,
                                  icon: const Icon(
                                    Symbols.more_vert,
                                    color: Colors.white,
                                    size: 32,
                                    fill: 1.0,
                                  ),
                                  onSelected: (value) async {
                                    if (value == 'delete') {
                                      int? idProduk = produk['id'];
                                      await dbHelper.hapusProduk(
                                          idProduk: idProduk);
                                      await fetchProduk(); // ⬅️ panggil ulang agar data update
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          backgroundColor: Colors.green,
                                          content: Text('Item dihapus'),
                                        ),
                                      );
                                    } else if (value == 'edit') {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          backgroundColor: Colors.blue,
                                          content: Text(
                                              'Fungsi edit belum tersedia'),
                                        ),
                                      );
                                    }
                                  },
                                  itemBuilder: (BuildContext context) => const [
                                    PopupMenuItem<String>(
                                      value: 'delete',
                                      child: Text('Hapus'),
                                    ),
                                    PopupMenuItem<String>(
                                      value: 'edit',
                                      child: Text('Edit'),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 2)
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Tombol buat model tetap di bawah
            Positioned(
              top: 610,
              left: 0,
              right: 0,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        widget.onPageChanged(ModelHppPage.makeProduct);
                      });
                    },
                    child: const Text(
                      'Buat Model',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF005204),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
