import 'package:flutter/material.dart';

enum SatuanWaktuKapasitasProduksi {
  hari,
  minggu,
  bulan,
  tahun,
}


class EnumDropdownExample extends StatefulWidget {
  @override
  _EnumDropdownExampleState createState() => _EnumDropdownExampleState();
}

class _EnumDropdownExampleState extends State<EnumDropdownExample> {
  SatuanWaktuKapasitasProduksi? _selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pilih Satuan Waktu")),
      body: Center(
        child: DropdownButton<SatuanWaktuKapasitasProduksi>(
          value: _selectedValue,
          hint: Text("Pilih satuan waktu"),
          onChanged: (value) {
            setState(() {
              _selectedValue = value;
            });
          },
          items: SatuanWaktuKapasitasProduksi.values.map((e) {
            return DropdownMenuItem(
              value: e,
              child: Text(e.name), // .name untuk ambil nama enum tanpa prefix
            );
          }).toList(),
        ),
      ),
    );
  }
}
