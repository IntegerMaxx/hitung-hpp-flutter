import 'package:flutter/material.dart';

enum SatuanWaktuKapasitasProduksi {
  hari,
  minggu,
  bulan,
  tahun,
}

class RadioListTileSelector extends StatefulWidget {
  @override
  _RadioListTileSelectorState createState() => _RadioListTileSelectorState();
}

class _RadioListTileSelectorState extends State<RadioListTileSelector> {
  SatuanWaktuKapasitasProduksi? _selectedValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: SatuanWaktuKapasitasProduksi.values.map((e) {
        return RadioListTile<SatuanWaktuKapasitasProduksi>(
          title: Text(e.name),
          value: e,
          groupValue: _selectedValue,
          onChanged: (value) {
            setState(() {
              _selectedValue = value;
            });
          },
        );
      }).toList(),
    );
  }
}
