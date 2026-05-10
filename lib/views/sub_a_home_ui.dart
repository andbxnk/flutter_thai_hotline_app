import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/travel_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUi extends StatefulWidget {
  const SubAHomeUi({super.key});

  @override
  State<SubAHomeUi> createState() => _SubAHomeUiState();
}

class _SubAHomeUiState extends State<SubAHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<TravelHotline> travelHotlines = [
    TravelHotline(name: 'กรมทางหลวงชนบท', hotline: '1146', image: 'assets/images/imgA1.png'),
    TravelHotline(name: 'ตำรวจท่องเที่ยว', hotline: '1155', image: 'assets/images/imgA2.png'),
    TravelHotline(name: 'ตำรวจทางหลวง', hotline: '1193', image: 'assets/images/imgA3.png'),
    TravelHotline(name: 'ข้อมูลการจราจร', hotline: '1197', image: 'assets/images/imgA4.png'),
    TravelHotline(name: 'ขสมก.', hotline: '1348', image: 'assets/images/imgA5.png'),
    TravelHotline(name: 'บขส.', hotline: '1490', image: 'assets/images/imgA6.png'),
    TravelHotline(name: 'เส้นทางบนทางด่วน', hotline: '1543', image: 'assets/images/imgA7.png'),
    TravelHotline(name: 'กรมทางหลวง', hotline: '1586', image: 'assets/images/imgA8.png'),
    TravelHotline(name: 'การรถไฟแห่งประเทศไทย', hotline: '1690', image: 'assets/images/imgA9.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF001529),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF003366),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                'สายด่วนการเดินทาง',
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
                    colors: [Color(0xFF00509D), Color(0xFF001529)],
                  ),
                ),
                child: Opacity(
                  opacity: 0.6,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 40.0),
                    child: Image.asset(
                      'assets/images/Travel.png',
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
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Container(
                        width: 55,
                        height: 55,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            travelHotlines[index].image!,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      title: Text(
                        travelHotlines[index].name!,
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          travelHotlines[index].hotline!,
                          style: GoogleFonts.roboto(
                            color: const Color(0xFF00B4D8),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: const Color(0xFF00B4D8),
                        child: IconButton(
                          icon: const Icon(Icons.call, color: Colors.white),
                          onPressed: () => _makePhoneCall(travelHotlines[index].hotline!),
                        ),
                      ),
                    ),
                  );
                },
                childCount: travelHotlines.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}