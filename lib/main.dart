import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Resume',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF0F5),
        textTheme: GoogleFonts.promptTextTheme(), // ใช้ Prompt เป็นค่าเริ่มต้น
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🌸 Resume',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.pink.shade400,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // รูปโปรไฟล์
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.asset(
                'assets/sp.jpg',
                width: screenWidth < 400 ? 120 : 150,
                height: screenWidth < 400 ? 120 : 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 120,
                    height: 120,
                    color: Colors.grey[300],
                    child: const Icon(Icons.person, size: 60),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '💮 สุธาสินี บุตรลพ',
              style: GoogleFonts.prompt(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.pink.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '📍 ประจวบคีรีขันธ์, ประเทศไทย',
              style: GoogleFonts.prompt(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // กล่องข้อมูล
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pinkAccent.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Suthasinee Bootlop',
                    style: GoogleFonts.prompt(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink.shade700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Divider(thickness: 1.5, color: Colors.pinkAccent.shade100),
                  const SizedBox(height: 16),

                  Text(
                    'งานอดิเรก',
                    style: GoogleFonts.prompt(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '🎨 วาดภาพ\n🎧 ฟังเพลง\n📺 ดูซีรีส์',
                    style: GoogleFonts.prompt(fontSize: 16),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'ประวัติการศึกษา',
                    style: GoogleFonts.prompt(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...[
                    'ประถมศึกษา: โรงเรียนวัดตาลเรียง (จบปี 2559)',
                    'มัธยมต้น: โรงเรียนสายธรรมจันทร์ (จบปี 2562)',
                    'มัธยมปลาย: โรงเรียนสายธรรมจันทร์ (จบปี 2565)',
                  ].map(
                    (edu) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.school,
                            size: 18,
                            color: Colors.pinkAccent,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              edu,
                              style: GoogleFonts.prompt(fontSize: 15),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
