import 'package:flutter/material.dart';
import 'package:mafahim_app/pages/login.dart';
import 'package:mafahim_app/pages/menu.dart';
import 'package:mafahim_app/pages/page_daftar/daftar.dart';
import 'package:mafahim_app/test/analysis_code.dart';
import 'package:mafahim_app/test/analysis_code2.dart';
import 'package:mafahim_app/test/analysis_code3.dart';
import 'package:mafahim_app/test/contoh_tabel.dart';
import 'package:mafahim_app/test/dropdown_test.dart';
import 'package:mafahim_app/test/chose_selector.dart';
import 'package:mafahim_app/test/hitung_total_form.dart';
import 'package:mafahim_app/test/info_card.dart';
import 'package:mafahim_app/test/radio.dart';
import 'package:mafahim_app/test/popup.dart';
import 'package:mafahim_app/test/widget_duplicate.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  await initializeDateFormatting('id_ID', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Colors.black,
            selectionColor: Colors.white.withOpacity(0.3),
            selectionHandleColor: Colors.black,
          ),
        ),
        home: Login());
  }
}

Widget testWidgetSatuan(){
  return Scaffold(
        appBar: AppBar(title: Text('Enum Selector')),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("ChoiceChip:", style: TextStyle(fontWeight: FontWeight.bold)),
              ChoiceChipSelector(),
              SizedBox(height: 20),
              Text("RadioListTile:", style: TextStyle(fontWeight: FontWeight.bold)),
              RadioListTileSelector(),
              SizedBox(height: 20),
              Text("PopupMenuButton:", style: TextStyle(fontWeight: FontWeight.bold)),
              PopupMenuSelector(),
            ],
          ),
        ),);
}
