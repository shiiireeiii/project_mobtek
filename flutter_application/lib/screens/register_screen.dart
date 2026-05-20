import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nisController = TextEditingController();
  String _roleTerpilih = 'santri';
  bool _isLoading = false;

  void _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final res = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/register'),
        body: {
          'name': _nameController.text.trim(),
          'email': _emailController.text.trim(),
          'password': _passwordController.text,
          'role': _roleTerpilih,
          'nis': _roleTerpilih == 'santri' ? _nisController.text.trim() : '',
        },
      );

      if (res.statusCode == 201) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Registrasi Berhasil! Silakan Login.')));
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Registrasi Gagal, email mungkin sudah terdaftar.')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal terhubung ke database server.')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Akun Baru')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                    labelText: 'Nama Lengkap',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
                validator: (v) => v!.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
                validator: (v) =>
                    v!.isEmpty ? 'Email tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
                validator: (v) =>
                    v!.isEmpty ? 'Password minimal 6 karakter' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _roleTerpilih,
                decoration: InputDecoration(
                    labelText: 'Daftar Sebagai',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
                items: const [
                  DropdownMenuItem(
                      value: 'santri', child: Text('Santri / Murid')),
                  DropdownMenuItem(
                      value: 'ustadz', child: Text('Ustadz / Pengajar')),
                ],
                onChanged: (v) => setState(() => _roleTerpilih = v!),
              ),
              const SizedBox(height: 16),
              if (_roleTerpilih == 'santri')
                TextFormField(
                  controller: _nisController,
                  decoration: InputDecoration(
                      labelText: 'Nomor Induk Santri (NIS)',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12))),
                  validator: (v) =>
                      v!.isEmpty ? 'NIS wajib diisi untuk santri' : null,
                ),
              const SizedBox(height: 28),
              _isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0F5132),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12))),
                        onPressed: _register,
                        child: const Text('Selesai & Daftar',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
