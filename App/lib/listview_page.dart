import 'package:flutter/material.dart';

class ListViewDemoPage extends StatelessWidget {
  const ListViewDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> daftarMateri = List.generate(
      12,
      (index) => {
        'judul': 'Modul ${index + 1}: Materi Flutter',
        'subjudul': 'Pembahasan komponen UI ke-${index + 1}',
        'durasi': '${(index + 1) * 5} mnt',
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contoh ListView.builder'),
        backgroundColor: const Color(0xFF0877B9),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftarMateri.length,
        itemBuilder: (context, index) {
          final item = daftarMateri[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF0877B9),
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                item['judul']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item['subjudul']!),
              trailing: Chip(
                label: Text(
                  item['durasi']!,
                  style: const TextStyle(fontSize: 12),
                ),
                backgroundColor: const Color(0xFF0877B9).withValues(alpha: 0.1),
              ),
              onTap: () {
                showDialog<void>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: Text(item['judul']!),
                    content: Text(
                      'Anda membuka ${item['subjudul']} (${item['durasi']}).',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('Tutup'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
