import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FormAbsenScreen extends StatefulWidget {
  final int userId;
  const FormAbsenScreen({super.key, required this.userId});

  @override
  State<FormAbsenScreen> createState() => _FormAbsenScreenState();
}

class _FormAbsenScreenState extends State<FormAbsenScreen> {
  final _formKey = GlobalKey<FormState>();
  String _status = 'hadir';
  final _ketController = TextEditingController();
  bool _loading = false;

  void _kirim() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      final res = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/absensi'),
        body: {
          'user_id': widget.userId.toString(),
          'status': _status,
          'keterangan': _ketController.text.trim()
        },
      );
      if (res.statusCode == 200) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Absen sukses dikirim!')));
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Terjadi error koneksi server.')));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Absen Hari Ini')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Status'),
                items: const [
                  DropdownMenuItem(value: 'hadir', child: Text('HADIR')),
                  DropdownMenuItem(value: 'sakit', child: Text('SAKIT')),
                  DropdownMenuItem(value: 'izin', child: Text('IZIN')),
                ],
                onChanged: (v) => setState(() => _status = v!),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _ketController,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Keterangan Tambahan',
                    hintText: 'Wajib diisi jika sakit/izin'),
                maxLines: 3,
                validator: (v) {
                  if (_status != 'hadir' && (v == null || v.isEmpty)) {
                    return 'Alasan wajib ditulis jika tidak hadir!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              _loading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0F5132)),
                          onPressed: _kirim,
                          child: const Text('Kirim Absen',
                              style: TextStyle(color: Colors.white))))
            ],
          ),
        ),
      ),
    );
  }
}
