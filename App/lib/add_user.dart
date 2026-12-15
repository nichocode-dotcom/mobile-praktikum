import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SimpanUserPage extends StatefulWidget {
  const SimpanUserPage({super.key});

  @override
  State<SimpanUserPage> createState() => _SimpanUserPageState();
}

class _SimpanUserPageState extends State<SimpanUserPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _passwordVisible = false;
  bool _sedangSimpan = false;
  String? _namaTersimpan;

  @override
  void dispose() {
    _namaController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _simpanUser() async {
    if (!_formKey.currentState!.validate()) return;

    final nama = _namaController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _sedangSimpan = true;
    });

    try {
      final response = await http
          .post(
            Uri.parse('http://192.168.231.247:3000/api/simpanpengguna'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'nama_user': nama, 'pass_user': password}),
          )
          .timeout(const Duration(seconds: 15));

      final dynamic hasil = jsonDecode(response.body);
      if (!mounted) return;

      final pesan = hasil is Map<String, dynamic>
          ? hasil['message']?.toString()
          : null;

      if (response.statusCode == 201 && hasil is Map && hasil['status'] == true) {
        setState(() => _namaTersimpan = nama);
        _namaController.clear();
        _passwordController.clear();
        FocusScope.of(context).unfocus();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(pesan ?? 'User berhasil disimpan.'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(pesan ?? 'Gagal menyimpan data user.'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Kesalahan koneksi: $error'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _sedangSimpan = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const biruUtama = Color(0xFF0877B9);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: biruUtama,
        foregroundColor: Colors.white,
        title: const Text('Simpan user'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Data user',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    const Text('Isi nama dan password untuk mencatat user.'),
                    const SizedBox(height: 28),
                    TextFormField(
                      controller: _namaController,
                      enabled: !_sedangSimpan,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Nama',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Nama harus diisi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 18),
                    TextFormField(
                      controller: _passwordController,
                      enabled: !_sedangSimpan,
                      obscureText: !_passwordVisible,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _simpanUser(),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          tooltip: _passwordVisible
                              ? 'Sembunyikan password'
                              : 'Tampilkan password',
                          onPressed: () {
                            setState(() => _passwordVisible = !_passwordVisible);
                          },
                          icon: Icon(
                            _passwordVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password harus diisi';
                        }
                        if (value.length < 6) {
                          return 'Password minimal 6 karakter';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _sedangSimpan ? null : _simpanUser,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: biruUtama,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(_sedangSimpan ? 'Menyimpan...' : 'Simpan user'),
                      ),
                    ),
                    if (_namaTersimpan != null) ...[
                      const SizedBox(height: 20),
                      Semantics(
                        liveRegion: true,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F4FA),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: biruUtama),
                          ),
                          child: Text('User "$_namaTersimpan" berhasil disimpan.'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
