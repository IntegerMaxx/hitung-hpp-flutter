import 'package:flutter/material.dart';

class HargaTable extends StatelessWidget {
  const HargaTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.lightGreenAccent,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(),
          1: FlexColumnWidth(),
          2: FlexColumnWidth(),
        },
        border: TableBorder(
          verticalInside: BorderSide(color: Colors.black),
        ),
        children: [
          // Header
          TableRow(
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            children: [
              _buildCell('HPP', isHeader: true),
              _buildCell('LABA', isHeader: true),
              _buildCell('HARGA', isHeader: true),
            ],
          ),
          // Data row
          TableRow(
            children: [
              _buildCell('Rp. 3952'),
              _buildCell('Rp. 2174'),
              _buildCell('Rp. 6125'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCell(String text, {bool isHeader = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isHeader ? Colors.green : Colors.lightGreenAccent,
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isHeader ? Colors.white : Colors.black,
          fontSize: 16,
        ),
      ),
    );
  }
}
