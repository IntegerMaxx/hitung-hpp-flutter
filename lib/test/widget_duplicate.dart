import 'package:flutter/material.dart';

class BahanBakuPage extends StatefulWidget {
  @override
  _BahanBakuPageState createState() => _BahanBakuPageState();
}

class _BahanBakuPageState extends State<BahanBakuPage> {
  // Simpan data, bukan Widget
  List<String> bahanBakuData = [];

  void addBahanBakuForm() {
    setState(() {
      bahanBakuData.add(""); // Tambahkan data kosong untuk item baru
    });
  }

  @override
  void initState() {
    super.initState();
    addBahanBakuForm();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Bahan Baku'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: addBahanBakuForm,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: bahanBakuData.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: Colors.green[100],
            child: ListTile(
              title: Text('Form Bahan Baku #${index + 1}'),
              subtitle: TextField(
                decoration: InputDecoration(labelText: 'Nama Bahan Baku'),
                onChanged: (value) {
                  bahanBakuData[index] = value;
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
