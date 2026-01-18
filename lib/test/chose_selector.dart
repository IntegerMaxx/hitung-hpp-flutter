import 'package:flutter/material.dart';

enum SatuanWaktuKapasitasProduksi {
  hari,
  minggu,
  bulan,
  tahun,
}


class ChoiceChipSelector extends StatefulWidget {
  @override
  _ChoiceChipSelectorState createState() => _ChoiceChipSelectorState();
}

class _ChoiceChipSelectorState extends State<ChoiceChipSelector> {
  SatuanWaktuKapasitasProduksi? _selectedValue;
  

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      children: SatuanWaktuKapasitasProduksi.values.map((e) {
        return ChoiceChip(
          label: Text(e.name),
          selected: _selectedValue == e,
          onSelected: (selected) {
            setState(() {
              _selectedValue = selected ? e : null;
            });
          },
        );
      }).toList(),
    );
  }
}
