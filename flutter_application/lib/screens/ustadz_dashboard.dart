import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'detail_rekap_screen.dart';
import 'login_screen.dart';

class UstadzDashboard extends StatelessWidget {
  final UserModel user;
  const UstadzDashboard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Panel Ustadz'),
          backgroundColor: const Color(0xFF0F5132),
          actions: [
            IconButton(
                icon: const Icon(Icons.logout, color: Colors.white),
                onPressed: () => Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()))),
          ]),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ustadz: ${user.name}',
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ListTile(
              tileColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              leading: const Icon(Icons.folder_shared,
                  color: Colors.green, size: 36),
              title: const Text('Rekap Kehadiran Santri',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Pantau absensi santri keseluruhan'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const DetailRekapScreen(
                          userId: null, role: 'ustadz'))),
            )
          ],
        ),
      ),
    );
  }
}
