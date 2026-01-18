import 'package:flutter/material.dart';

class HitungTotalForm extends StatefulWidget {
  @override
  _HitungTotalFormState createState() => _HitungTotalFormState();
}

class _HitungTotalFormState extends State<HitungTotalForm> {
  int itemCount = 3;

  List<TextEditingController> jumlahController = [];
  List<TextEditingController> hargaController = [];
  List<TextEditingController> totalController = [];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < itemCount; i++) {
      jumlahController.add(TextEditingController());
      hargaController.add(TextEditingController());
      totalController.add(TextEditingController(text: '0'));
    }
  }

  void _updateTotal(int index) {
    final jumlah = double.tryParse(jumlahController[index].text) ?? 0;
    final harga = double.tryParse(hargaController[index].text) ?? 0;
    final total = jumlah * harga;

    totalController[index].text = total.toInt().toString();
  }

  @override
  void dispose() {
    for (var c in [...jumlahController, ...hargaController, ...totalController]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Hitung Total')),
      body: ListView.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text('Item ${index + 1}'),
                TextFormField(
                  controller: jumlahController[index],
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Jumlah'),
                  onChanged: (value) => _updateTotal(index),
                ),
                TextFormField(
                  controller: hargaController[index],
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Harga'),
                  onChanged: (value) => _updateTotal(index),
                ),
                TextFormField(
                  controller: totalController[index],
                  readOnly: true,
                  decoration: InputDecoration(labelText: 'Total'),
                ),
                Divider(),
              ],
            ),
          );
        },
      ),
    );
  }
}
