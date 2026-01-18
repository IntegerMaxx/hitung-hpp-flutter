import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mafahim_app/pages/utama_model_hpp.dart';

class MenuBottom extends StatefulWidget {
  const MenuBottom({super.key});

  @override
  State<MenuBottom> createState() => _MenuButtoottomtate();
}

class _MenuButtoottomtate extends State<MenuBottom> {
  final ScrollController _scrollController = ScrollController();
  final double _scrollAmount = 100.0;

  int selectedIndex = 0;

  void _scrollLeft() {
    _scrollController.animateTo(
      (_scrollController.offset - _scrollAmount)
          .clamp(0, _scrollController.position.maxScrollExtent),
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollRight() {
    _scrollController.animateTo(
      (_scrollController.offset + _scrollAmount)
          .clamp(0, _scrollController.position.maxScrollExtent),
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  final List<String> iconPaths = [
    'assets/icons/buat_model.svg',
    'assets/icons/dashboard.svg',
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      BuatModelHPP(),
      getDashboardView(),
    ];

    return Container(
      color: Colors.white,
      child: SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
      body: Stack(
        children: [
          /// Halaman yang aktif
          IndexedStack(
            index: selectedIndex,
            children: pages,
          ),

          /// Menu Bawah Tetap di Posisi Bawah
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 60,
              color: Color(0xFF005204),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _scrollLeft,
                    icon: SvgPicture.asset('assets/icons/button_left.svg', colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),),
                  ),
                  Container(
                    height: 50,
                    width: 264,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      controller: _scrollController,
                      child: Row(
                        children: List.generate(iconPaths.length, (index) {
                          final bool isSelected = selectedIndex == index;

                          return Container(
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Color(0xFF1B8A21)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              icon: SvgPicture.asset(iconPaths[index], height: 25),
                              // icon: Image.asset(iconPaths[index]),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _scrollRight,
                    icon: SvgPicture.asset('assets/icons/button_right.svg', colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn), ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    )),
    );
  }

  Widget getDashboardView() {
    return Center(
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Text('Ini Tampilan Dashboard', style: TextStyle(fontSize: 32)),
        ),
      ),
    );
  }


}
