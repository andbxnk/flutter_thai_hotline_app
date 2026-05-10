import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/emergency_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUi extends StatefulWidget {
  const SubBHomeUi({super.key});

  @override
  State<SubBHomeUi> createState() => _SubBHomeUiState();
}

class _SubBHomeUiState extends State<SubBHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<EmergencyHotline> emergencyHotlines = [
    EmergencyHotline(name: 'เหตุด่วน เหตุร้าย', hotline: '191', image: 'assets/images/imgB1.png'),
    EmergencyHotline(name: 'แจ้งไฟไหม้ สัตว์เข้าบ้าน', hotline: '199', image: 'assets/images/imgB2.png'),
    EmergencyHotline(name: 'สายด่วนรถหาย', hotline: '1192', image: 'assets/images/imgB3.png'),
    EmergencyHotline(name: 'อุบัติเหตุทางน้ำ', hotline: '1196', image: 'assets/images/imgB4.png'),
    EmergencyHotline(name: 'แจ้งคนหาย', hotline: '1300', image: 'assets/images/imgB5.png'),
    EmergencyHotline(name: 'ศูนย์ปลอดภัยคมนาคม', hotline: '1356', image: 'assets/images/imgB6.png'),
    EmergencyHotline(name: 'หน่วยแพทย์กู้ชีพ', hotline: '1554', image: 'assets/images/imgB7.png'),
    EmergencyHotline(name: 'ศูนย์เอราวัณ', hotline: '1646', image: 'assets/images/imgB8.png'),
    EmergencyHotline(name: 'เจ็บป่วยฉุกเฉิน', hotline: '1669', image: 'assets/images/imgB9.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0000),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF4B0000),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                'สายด่วนเหตุฉุกเฉิน',
                style: GoogleFonts.kanit(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF8B0000), Color(0xFF0A0000)],
                  ),
                ),
                child: Opacity(
                  opacity: 0.7,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 40.0),
                    child: Image.asset(
                      'assets/images/Emergency.png',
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
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(15),
                      border: const Border(
                        left: BorderSide(color: Colors.redAccent, width: 5),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            emergencyHotlines[index].image!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        emergencyHotlines[index].name!,
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          emergencyHotlines[index].hotline!,
                          style: GoogleFonts.roboto(
                            color: Colors.redAccent[100],
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.redAccent,
                        child: IconButton(
                          icon: const Icon(Icons.phone_in_talk, color: Colors.white),
                          onPressed: () => _makePhoneCall(emergencyHotlines[index].hotline!),
                        ),
                      ),
                    ),
                  );
                },
                childCount: emergencyHotlines.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}