import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Table(
          border: TableBorder.all(color: Colors.black26),
          columnWidths: const {
            0: FlexColumnWidth(),
            1: FlexColumnWidth(),
            2: FlexColumnWidth(),
          },
          children: const [
            TableRow(
              decoration: BoxDecoration(color: Colors.greenAccent),
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('HPP', textAlign: TextAlign.center),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('LABA', textAlign: TextAlign.center),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('HARGA', textAlign: TextAlign.center),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Rp 5.000', textAlign: TextAlign.center),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Rp 2.000', textAlign: TextAlign.center),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Rp 7.000', textAlign: TextAlign.center),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key});

  void _navigateToDetailPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DetailPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.lightGreenAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _navigateToDetailPage(context),
        borderRadius: BorderRadius.circular(12),
        child: ListTile(
          title: const Text(
            'Teh Daun Sirsak - Model',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: const Text('Kamis, 22/5/2025'),
          trailing: PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Item dihapus')),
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
      ),
    );
  }
}
