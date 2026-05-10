import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUi extends StatefulWidget {
  const AboutUi({super.key});

  @override
  State<AboutUi> createState() => _AboutUiState();
}

class _AboutUiState extends State<AboutUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0288D1), Color(0xFF01579B)],
            ),
          ),
        ),
        title: Text(
          'เกี่ยวกับเรา',
          style: GoogleFonts.kanit(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ส่วนหัว (Banner)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: const BoxDecoration(
                color: Color(0xFF01579B),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/SAU.png',
                    width: 100,
                    height: 100,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'มหาวิทยาลัยเอเชียอาคเนย์',
                    style: GoogleFonts.mitr(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ข้อมูลผู้จัดทำ (Profile Card)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // รูปโปรไฟล์
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFF4FC3F7), Color(0xFF01579B)],
                        ),
                      ),
                      child: const CircleAvatar(
                        radius: 70,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/images/me.jpg'),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'นาย ธนบัตร วาทะยากร',
                      style: GoogleFonts.mitr(
                        color: const Color(0xFF01579B),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'รหัสนักศึกษา 6852D10012',
                      style: GoogleFonts.mitr(
                        color: Colors.grey[600],
                        fontSize: 18,
                      ),
                    ),
                    const Divider(height: 40, thickness: 1),
                    
                    // ข้อมูลรายละเอียด
                    _buildInfoRow(Icons.email_outlined, 's6852d10012@sau.ac.th'),
                    const SizedBox(height: 12),
                    _buildInfoRow(Icons.school_outlined, 'เทคโนโลยีดิจิทัลและนวัตกรรม'),
                    const SizedBox(height: 12),
                    _buildInfoRow(Icons.account_balance_outlined, 'ศิลปศาสตร์และวิทยาศาสตร์'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),
            
            // Logo ด้านล่าง
            Opacity(
              opacity: 0.8,
              child: Image.asset(
                'assets/images/logo_sau.png',
                width: 70,
                height: 70,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget ช่วยสร้างบรรทัดข้อมูล
  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF0288D1), size: 24),
        const SizedBox(width: 15),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.mitr(
              color: Colors.blueGrey[800],
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}