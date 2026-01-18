import 'package:flutter/material.dart';

enum SatuanWaktuKapasitasProduksi {
  hari,
  minggu,
  bulan,
  tahun,
}

class PopupMenuSelector extends StatefulWidget {
  @override
  _PopupMenuSelectorState createState() => _PopupMenuSelectorState();
}

class _PopupMenuSelectorState extends State<PopupMenuSelector> {
  SatuanWaktuKapasitasProduksi? _selectedValue;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<SatuanWaktuKapasitasProduksi>(
      onSelected: (value) {
        setState(() {
          _selectedValue = value;
        });
      },
      itemBuilder: (context) => SatuanWaktuKapasitasProduksi.values.map((e) {
        return PopupMenuItem(
          value: e,
          child: Text(e.name),
        );
      }).toList(),
      child: ElevatedButton(
        onPressed: null, // Hanya pemicu tampilan menu
        child: Text(_selectedValue?.name ?? "Pilih Satuan Waktu"),
      ),
    );
  }
}


