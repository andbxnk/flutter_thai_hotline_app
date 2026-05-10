import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/utilities_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUi extends StatefulWidget {
  const SubDHomeUi({super.key});

  @override
  State<SubDHomeUi> createState() => _SubDHomeUiState();
}

class _SubDHomeUiState extends State<SubDHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<UtilitiesHotline> utilitiesHotlines = [
    UtilitiesHotline(name: 'การไฟฟ้านครหลวง', hotline: '1130', image: 'assets/images/imgD1.png'),
    UtilitiesHotline(name: 'การไฟฟ้าส่วนภูมิภาค', hotline: '1129', image: 'assets/images/imgD2.png'),
    UtilitiesHotline(name: 'การไฟฟ้าฝ่ายผลิต', hotline: '1416', image: 'assets/images/imgD3.png'),
    UtilitiesHotline(name: 'การประปานครหลวง', hotline: '1125', image: 'assets/images/imgD4.png'),
    UtilitiesHotline(name: 'การประปาส่วนภูมิภาค', hotline: '1662', image: 'assets/images/imgD5.png'),
    UtilitiesHotline(name: 'True', hotline: '1242', image: 'assets/images/imgD6.png'),
    UtilitiesHotline(name: 'Dtac', hotline: '1678', image: 'assets/images/imgD7.png'),
    UtilitiesHotline(name: 'AIS', hotline: '1175', image: 'assets/images/imgD8.png'),
    UtilitiesHotline(name: 'TOT', hotline: '1100', image: 'assets/images/imgD9.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0C0A), // พื้นหลังดำเขียวเข้ม
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF1B5E20), // สีเขียวเข้มเมื่อหด
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                'สายด่วนสาธารณูปโภค',
                style: GoogleFonts.kanit(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1B5E20), Color(0xFF000000)],
                  ),
                ),
                child: Opacity(
                  opacity: 0.7,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 40.0),
                    child: Image.asset(
                      'assets/images/Utilities.png', // ใส่รูปตามที่คุณระบุ
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.green.withOpacity(0.2)),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            utilitiesHotlines[index].image!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        utilitiesHotlines[index].name!,
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Row(
                          children: [
                            const Icon(Icons.headset_mic, size: 14, color: Colors.greenAccent),
                            const SizedBox(width: 5),
                            Text(
                              utilitiesHotlines[index].hotline!,
                              style: GoogleFonts.inter(
                                color: Colors.greenAccent,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.green[700],
                        child: IconButton(
                          icon: const Icon(Icons.call_rounded, color: Colors.white),
                          onPressed: () => _makePhoneCall(utilitiesHotlines[index].hotline!),
                        ),
                      ),
                    ),
                  );
                },
                childCount: utilitiesHotlines.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}