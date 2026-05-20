import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/absensi_model.dart';

class DetailRekapScreen extends StatefulWidget {
  final int? userId;
  final String role;
  const DetailRekapScreen({super.key, this.userId, required this.role});

  @override
  State<DetailRekapScreen> createState() => _DetailRekapScreenState();
}

class _DetailRekapScreenState extends State<DetailRekapScreen> {
  int totalHadir = 0;
  int totalData = 0;

  Future<List<AbsensiModel>> _loadData() async {
    String url = widget.role == 'ustadz'
        ? 'http://127.0.0.1:8000/api/absensi/rekap'
        : 'http://127.0.0.1:8000/api/absensi/rekap/${widget.userId}';
    final res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      List<dynamic> body = json.decode(res.body);
      List<AbsensiModel> list =
          body.map((e) => AbsensiModel.fromJson(e)).toList();

      // Hitung matematika untuk Fitur Persentase Bulanan
      totalData = list.length;
      totalHadir = list
          .where((element) => element.status.toLowerCase() == 'hadir')
          .length;

      return list;
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jurnal Absensi')),
      body: FutureBuilder<List<AbsensiModel>>(
        future: _loadData(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return const Center(child: CircularProgressIndicator());
          if (!snap.hasData || snap.data!.isEmpty)
            return const Center(child: Text('Data tidak ditemukan'));

          double persen = totalData > 0 ? (totalHadir / totalData) * 100 : 0.0;

          return Column(
            children: [
              // FITUR BARU 1: WIDGET REKAP BULANAN PERSENTASE
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [Colors.teal, Color(0xFF0F5132)]),
                    borderRadius: BorderRadius.circular(16)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Persentase Kehadiran',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 14)),
                        Text('Bulan Mei 2026',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Text('${persen.toStringAsFixed(0)}%',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w900)),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: snap.data!.length,
                  itemBuilder: (context, idx) {
                    final d = snap.data![idx];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      child: ListTile(
                        title: Text(d.namaSantri,
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(
                            'Tanggal: ${d.tanggal}\nKet: ${d.keterangan ?? "-"}'),
                        trailing: Chip(
                            label: Text(d.status.toUpperCase(),
                                style: const TextStyle(color: Colors.white)),
                            backgroundColor: d.status == 'hadir'
                                ? Colors.green
                                : Colors.red),
                      ),
                    );
                  },
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
