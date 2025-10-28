import 'package:flutter/material.dart';
import 'doa_detail_screen.dart';

class DoaScreen extends StatelessWidget {
  // Daftar doa dan dzikir pagi
  final List<Map<String, String>> _doaList = [
    {
      'judul': 'Doa Pagi 1',
      'arab': 'اللّهُمَّ أَصْبَحْنَا وَأَمْسَيْنَا',
      'latin': 'Allahumma Ashbaha Na wa Amsaina',
      'arti': 'Ya Allah, kami memasuki pagi dan sore ini',
    },
    {
      'judul': 'Doa Pagi 2',
      'arab': 'اللّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ مَا فِي هَذَا الْيَوْمِ',
      'latin': 'Allahumma Inni As’alu Ka Khaira Ma Fi Hadhal Yawmi',
      'arti': 'Ya Allah, aku memohon kebaikan hari ini',
    },
    {
      'judul': 'Dzikir Pagi',
      'arab': 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
      'latin': 'Subhanallah wa Bihamdihi',
      'arti': 'Maha Suci Allah dan segala puji bagi-Nya',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Doa & Dzikir Pagi',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2196F3), Color(0xFF21CBF3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView.separated(
              itemCount: _doaList.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    title: Text(
                      _doaList[index]['judul']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, color: Colors.blue),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DoaDetailScreen(
                            doa: _doaList[index],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
