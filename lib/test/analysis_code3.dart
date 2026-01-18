import 'package:flutter/material.dart';

class BahanBakuInput extends StatefulWidget {
  const BahanBakuInput({Key? key}) : super(key: key);

  @override
  State<BahanBakuInput> createState() => _BahanBakuInputState();
}

class _BahanBakuInputState extends State<BahanBakuInput> {
  List<TextEditingController> _jumlahControllers = [];
  List<TextEditingController> _hargaControllers = [];
  List<TextEditingController> _totalControllers = [];

  @override
  void initState() {
    super.initState();
    _addNewForm();
  }

  @override
  void dispose() {
    for (var controller in _jumlahControllers) {
      controller.dispose();
    }
    for (var controller in _hargaControllers) {
      controller.dispose();
    }
    for (var controller in _totalControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addNewForm() {
    setState(() {
      var jumlahController = TextEditingController();
      var hargaController = TextEditingController();
      var totalController = TextEditingController();

      jumlahController.addListener(() => _updateTotal(_jumlahControllers.length - 1));
      hargaController.addListener(() => _updateTotal(_hargaControllers.length - 1));

      _jumlahControllers.add(jumlahController);
      _hargaControllers.add(hargaController);
      _totalControllers.add(totalController);
    });
  }

  void _removeForm(int index) {
    if (_jumlahControllers.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Minimal harus ada satu entri bahan baku.')),
      );
      return;
    }

    setState(() {
      _jumlahControllers[index].dispose();
      _hargaControllers[index].dispose();
      _totalControllers[index].dispose();

      _jumlahControllers.removeAt(index);
      _hargaControllers.removeAt(index);
      _totalControllers.removeAt(index);
    });
  }

  // Update: Konversi total ke integer
  void _updateTotal(int index) {
    double jumlah = double.tryParse(_jumlahControllers[index].text) ?? 0;
    double harga = double.tryParse(_hargaControllers[index].text) ?? 0;
    int total = (jumlah * harga).round(); // Konversi ke integer dengan pembulatan

    _totalControllers[index].text = total.toString(); // Tidak ada desimal
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Bahan Baku')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: _jumlahControllers.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _jumlahControllers[index],
                      decoration: const InputDecoration(
                        labelText: 'Jumlah',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _hargaControllers[index],
                      decoration: const InputDecoration(
                        labelText: 'Harga',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 10),
                    // Update: Tampilan total sebagai integer
                    TextField(
                      controller: _totalControllers[index],
                      decoration: const InputDecoration(
                        labelText: 'Total',
                        border: OutlineInputBorder(),
                      ),
                      readOnly: true,
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 10),
                    if (_jumlahControllers.length > 1)
                      ElevatedButton(
                        onPressed: () => _removeForm(index),
                        child: const Text('Hapus'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}