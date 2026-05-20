import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'form_absen_screen.dart';
import 'detail_rekap_screen.dart';
import 'login_screen.dart';

class SantriDashboard extends StatelessWidget {
  final UserModel user;
  const SantriDashboard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Absensi Santri',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F5132),
        elevation: 0,
        actions: [
          IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () => Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()))),
        ],
      ),
      body: Column(
        children: [
          // Banner Profil Atas ala Mobile Modern
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Color(0xFF0F5132),
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ahlan Wa Sahlan,',
                    style: TextStyle(color: Colors.green[100], fontSize: 14)),
                Text(user.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Text('NIS: ${user.nis ?? "-"}',
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),

          // Fitur Tambahan Baru 2: Mading / Pengumuman Pondok Digital
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.shade200)),
              child: const Row(
                children: [
                  Icon(Icons.campaign, color: Colors.amber, size: 30),
                  SizedBox(width: 12),
                  Expanded(
                      child: Text(
                          'Mading: Pengajian Kitab Kuning besok subuh dipindah ke Masjid Utama.',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600))),
                ],
              ),
            ),
          ),

          // Menu Pilihan Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _cardMenu(
                    Icons.fingerprint,
                    'Isi Kehadiran',
                    Colors.teal,
                    () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => FormAbsenScreen(userId: user.id)))),
                _cardMenu(
                    Icons.insert_chart_outlined,
                    'Rekap Absensi',
                    Colors.indigo,
                    () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => DetailRekapScreen(
                                userId: user.id, role: 'santri')))),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _cardMenu(IconData icon, String title, Color clr, VoidCallback tap) {
    return InkWell(
      onTap: tap,
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
                radius: 28,
                backgroundColor: clr.withOpacity(0.1),
                child: Icon(icon, size: 32, color: clr)),
            const SizedBox(height: 12),
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
