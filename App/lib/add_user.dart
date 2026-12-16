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
  final _nimController = TextEditingController();
  final _namaController = TextEditingController();
  final _prodiController = TextEditingController();
  final _angkatanController = TextEditingController();
  final _emailController = TextEditingController();
  bool _sedangSimpan = false;
  String? _mahasiswaTersimpan;

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _prodiController.dispose();
    _angkatanController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _simpanUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _sedangSimpan = true;
    });

    try {
      final response = await http
          .post(
            Uri.parse('http://192.168.106.207:3000/api/mahasiswa'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'nim': _nimController.text.trim(),
              'nama_mahasiswa': _namaController.text.trim(),
              'prodi': _prodiController.text.trim(),
              'angkatan': _angkatanController.text.trim(),
              'email': _emailController.text.trim(),
            }),
          )
          .timeout(const Duration(seconds: 15));

      final dynamic hasil = jsonDecode(response.body);
      if (!mounted) return;

      final pesan = hasil is Map<String, dynamic>
          ? hasil['message']?.toString()
          : null;

      if (response.statusCode == 201 &&
          hasil is Map &&
          hasil['status'] == true) {
        setState(
          () => _mahasiswaTersimpan =
              '${_namaController.text.trim()} (${_nimController.text.trim()})',
        );
        _nimController.clear();
        _namaController.clear();
        _prodiController.clear();
        _angkatanController.clear();
        _emailController.clear();
        FocusScope.of(context).unfocus();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(pesan ?? 'Data mahasiswa berhasil disimpan.'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(pesan ?? 'Gagal menyimpan data mahasiswa.'),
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
        title: const Text('Tambah mahasiswa'),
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
                      'Data mahasiswa',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text('Lengkapi informasi mahasiswa berikut.'),
                    const SizedBox(height: 28),
                    TextFormField(
                      controller: _nimController,
                      enabled: !_sedangSimpan,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'NIM',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'NIM harus diisi'
                          : null,
                    ),
                    const SizedBox(height: 18),
                    TextFormField(
                      controller: _namaController,
                      enabled: !_sedangSimpan,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Nama mahasiswa',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Nama mahasiswa harus diisi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 18),
                    TextFormField(
                      controller: _prodiController,
                      enabled: !_sedangSimpan,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Program studi (Prodi)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.school_outlined),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Program studi harus diisi'
                          : null,
                    ),
                    const SizedBox(height: 18),
                    TextFormField(
                      controller: _angkatanController,
                      enabled: !_sedangSimpan,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Angkatan',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.calendar_today_outlined),
                      ),
                      validator: (value) {
                        final tahun = int.tryParse(value?.trim() ?? '');
                        if (tahun == null || tahun < 1900 || tahun > 2100) {
                          return 'Masukkan tahun angkatan yang valid';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 18),
                    TextFormField(
                      controller: _emailController,
                      enabled: !_sedangSimpan,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _simpanUser(),
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';
                        if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                            .hasMatch(email)) {
                          return 'Masukkan alamat email yang valid';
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
                        child: Text(
                          _sedangSimpan ? 'Menyimpan...' : 'Simpan mahasiswa',
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: _sedangSimpan
                            ? null
                            : () => Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => const DaftarMahasiswaPage(),
                                ),
                              ),
                        icon: const Icon(Icons.list_alt),
                        label: const Text('Lihat data mahasiswa'),
                      ),
                    ),
                    if (_mahasiswaTersimpan != null) ...[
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
                          child: Text(
                            'Mahasiswa "$_mahasiswaTersimpan" berhasil disimpan.',
                          ),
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

class DaftarMahasiswaPage extends StatefulWidget {
  const DaftarMahasiswaPage({super.key});

  @override
  State<DaftarMahasiswaPage> createState() => _DaftarMahasiswaPageState();
}

class _DaftarMahasiswaPageState extends State<DaftarMahasiswaPage> {
  late Future<List<Map<String, dynamic>>> _dataMahasiswa;

  @override
  void initState() {
    super.initState();
    _dataMahasiswa = _ambilMahasiswa();
  }

  Future<List<Map<String, dynamic>>> _ambilMahasiswa() async {
    final response = await http
        .get(Uri.parse('http://192.168.106.207:3000/api/mahasiswanya'))
        .timeout(const Duration(seconds: 15));
    final hasil = jsonDecode(response.body);
    if (response.statusCode != 200 ||
        hasil is! Map ||
        hasil['status'] != true) {
      final pesan = hasil is Map ? hasil['message'] : null;
      throw Exception(pesan ?? 'Gagal mengambil data mahasiswa.');
    }
    final data = hasil['data'];
    if (data is! List) throw Exception('Format data dari server tidak sesuai.');
    return data
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  void _muatUlang() {
    setState(() => _dataMahasiswa = _ambilMahasiswa());
  }

  @override
  Widget build(BuildContext context) {
    const biruUtama = Color(0xFF0877B9);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: biruUtama,
        foregroundColor: Colors.white,
        title: const Text('Data mahasiswa'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang data',
            onPressed: _muatUlang,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _dataMahasiswa,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Data gagal dimuat: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _muatUlang,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba lagi'),
                    ),
                  ],
                ),
              ),
            );
          }
          final mahasiswa = snapshot.data ?? [];
          if (mahasiswa.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Belum ada data mahasiswa. Simpan data melalui form terlebih dahulu.',
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: mahasiswa.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = mahasiswa[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.school_outlined, color: biruUtama),
                  title: Text(item['nama_mahasiswa']?.toString() ?? '-'),
                  subtitle: Text(
                    'NIM: ${item['nim'] ?? '-'}\n'
                    'Prodi: ${item['prodi'] ?? '-'} | Angkatan: ${item['angkatan'] ?? '-'}\n'
                    'Email: ${item['email'] ?? '-'}',
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
