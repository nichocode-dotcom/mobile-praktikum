import 'package:flutter/material.dart';

class KelasPemrogramanI extends StatefulWidget {
  const KelasPemrogramanI({super.key});

  @override
  State<KelasPemrogramanI> createState() => _KelasPemrogramanIState();
}

class _KelasPemrogramanIState extends State<KelasPemrogramanI> {
  final TextEditingController jumlah = TextEditingController();
  int jumlahList = 15;

  @override
  void dispose() {
    jumlah.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(148, 71, 255, 249),
        titleSpacing: 0,
        title: SizedBox(
          width: 220,
          height: 40,
          child: TextField(
            controller: jumlah,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Jumlah List View...',
              hintStyle: const TextStyle(color: Colors.black),
              prefixIcon: const Icon(Icons.search, color: Colors.black),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FloatingActionButton(
              mini: true,
              tooltip: 'Tampilkan data',
              onPressed: () {
                int? jumlahcontainer = int.tryParse(jumlah.text);
                if (jumlahcontainer == null || jumlahcontainer < 1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Masukkan jumlah item yang valid!', style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                setState(() {
                  jumlahList = jumlahcontainer;
                });
                FocusScope.of(context).unfocus();
              },
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.list, size: 24),
                  SizedBox(width: 5),
                  Text('Daftar Item', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(width: 8),
                  Icon(Icons.energy_savings_leaf),
                  SizedBox(width: 5),
                  Text('Daftar Nama', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: jumlahList,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
                      ),
                      title: Text('Item ${index + 1}'),
                      subtitle: const Text('Deskripsi Item'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        showDialog<void>(
                          context: context,
                          builder: (dialogContext) => AlertDialog(
                            title: Text('Item ${index + 1}'),
                            content: Text('Anda memilih Item ${index + 1}.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(dialogContext),
                                child: const Text('Tutup'),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
