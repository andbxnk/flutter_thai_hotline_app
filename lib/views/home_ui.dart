// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/views/about_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_a_home_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_b_home_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_c_home_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_d_home_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int currentIndex = 0;
  final List<Gradient> bgGradients = [
  const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF004E92), Color(0xFF000428)],
  ),
  const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)],
  ),
  const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF2994A), Color(0xFFF2C94C)],
  ),
  const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
  ),
];

  final List<Color> iconColors = [
    const Color.fromARGB(255, 0, 168, 180),
    const Color.fromARGB(255, 165, 0, 0),
    const Color.fromARGB(255, 177, 177, 0),
    const Color.fromARGB(255, 0, 255, 0),
  ];



  int selectedIndex = 0;
  List subpage = [
    SubAHomeUi(),
    SubBHomeUi(),
    SubCHomeUi(),
    SubDHomeUi(),
  ];
  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      // แก้ไขจาก Image เป็น Container ที่ใส่ Gradient
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: bgGradients[selectedIndex],
        ),
      ),
      title: Text(
        'สายด่วน THAILAND',
        style: GoogleFonts.kanit( // แนะนำให้ใช้ GoogleFonts เพื่อความหรูหรา
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.info_outline_rounded),
          color: Colors.white.withOpacity(0.8),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutUi()),
            );
          },
        ),
      ],
      centerTitle: true,
      elevation: 0, // เอาเงาออกเพื่อให้ดูเรียบเนียนไปกับเนื้อหา
    ),
    body: subpage[selectedIndex],
    bottomNavigationBar: BottomNavigationBar(
      onTap: (index) {
        setState(() {
          selectedIndex = index;
        });
      },
      currentIndex: selectedIndex,
      // ปรับให้เป็นสีขาว/เทาอ่อน เพื่อให้แอปดูสว่างและทันสมัยขึ้น (Modern Light)
      backgroundColor: Colors.white, 
      selectedItemColor: iconColors[selectedIndex],
      unselectedItemColor: Colors.grey.withOpacity(0.6),
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true, // เปิดไว้เพื่อให้ผู้ใช้ไม่งง
      selectedLabelStyle: GoogleFonts.kanit(fontSize: 12, fontWeight: FontWeight.w500),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.directions_car), label: 'การเดินทาง'),
        BottomNavigationBarItem(icon: Icon(Icons.warning_amber_rounded), label: 'เหตุฉุกเฉิน'),
        BottomNavigationBarItem(icon: Icon(Icons.account_balance_rounded), label: 'ธนาคาร'),
        BottomNavigationBarItem(icon: Icon(Icons.lightbulb), label: 'สาธารณูปโภค'),
      ],
    ),
  );
}
}
