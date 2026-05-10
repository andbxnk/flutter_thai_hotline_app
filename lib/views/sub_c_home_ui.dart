import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/bank_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUi extends StatefulWidget {
  const SubCHomeUi({super.key});

  @override
  State<SubCHomeUi> createState() => _SubCHomeUiState();
}

class _SubCHomeUiState extends State<SubCHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<BankHotline> bankHotlines = [
    BankHotline(name: 'กรุงเทพ', hotline: '1333', image: 'assets/images/imgC1.png'),
    BankHotline(name: 'ออมสิน', hotline: '1115', image: 'assets/images/imgC2.png'),
    BankHotline(name: 'กสิกรไทย', hotline: '028888888', image: 'assets/images/imgC3.png'),
    BankHotline(name: 'กรุงไทย', hotline: '021111111', image: 'assets/images/imgC4.png'),
    BankHotline(name: 'กรุงศรี', hotline: '1572', image: 'assets/images/imgC5.png'),
    BankHotline(name: 'ทีเอ็มบีธนชาต', hotline: '1428', image: 'assets/images/imgC6.png'),
    BankHotline(name: 'Citibank', hotline: '1588', image: 'assets/images/imgC7.png'),
    BankHotline(name: 'LH Bank', hotline: '1327', image: 'assets/images/imgC8.png'),
    BankHotline(name: 'ธนาคารอาคารสงเคราะห์', hotline: '026459000', image: 'assets/images/imgC9.png'),
    BankHotline(name: 'ไทยพาณิชย์', hotline: '027777777', image: 'assets/images/imgC10.png'),
    BankHotline(name: 'ธนาคารเกียรตินาคินภัทร', hotline: '021655555', image: 'assets/images/imgC11.png'),
    BankHotline(name: 'ไทยเครดิต', hotline: '026975454', image: 'assets/images/imgC12.png'),
    BankHotline(name: 'UOB', hotline: '022851555', image: 'assets/images/imgC13.png'),
    BankHotline(name: 'TISCO', hotline: '026336000', image: 'assets/images/imgC14.png'),
    BankHotline(name: 'ธนาคารอิสลาม', hotline: '022042766', image: 'assets/images/imgC15.png'),
    BankHotline(name: 'CIMB Thai', hotline: '026267777', image: 'assets/images/imgC16.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1014),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF1A1C22),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                'สายด่วนธนาคาร',
                style: GoogleFonts.kanit(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.amber[600],
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF2C2F36), Color(0xFF0F1014)],
                  ),
                ),
                child: Opacity(
                  opacity: 0.6,
                  child: Image.asset(
                    'assets/images/Bank.png',
                    fit: BoxFit.contain,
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
                      color: const Color(0xFF1E2129),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            bankHotlines[index].image!,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      title: Text(
                        bankHotlines[index].name!,
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          bankHotlines[index].hotline!,
                          style: GoogleFonts.roboto(
                            color: Colors.amber[400],
                            fontSize: 16,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.amber[700],
                        child: IconButton(
                          icon: const Icon(Icons.call, color: Colors.white),
                          onPressed: () => _makePhoneCall(bankHotlines[index].hotline!),
                        ),
                      ),
                    ),
                  );
                },
                childCount: bankHotlines.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}