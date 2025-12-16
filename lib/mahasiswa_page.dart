import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});
  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {
  final DatabaseReference db = FirebaseDatabase.instance.ref().child(
    'mahasiswa',
  );
  final TextEditingController nim = TextEditingController();
  final TextEditingController nama = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController prodi = TextEditingController();
  final TextEditingController ipk = TextEditingController();
  void clearForm() {
    nim.clear();
    nama.clear();
    email.clear();
    prodi.clear();
    ipk.clear();
  }

  void simpanData() {
    db.child(nim.text).set({
      'nim': nim.text,
      'nama': nama.text,
      'email': email.text,
      'prodi': prodi.text,
      'ipk': double.parse(ipk.text),
    });
    clearForm();
  }

  void hapusData(String nim) {
    db.child(nim).remove();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mahasiswa'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // ================= FORM INPUT =================
            TextField(
              controller: nim,
              decoration: const InputDecoration(labelText: 'NIM'),
            ),
            TextField(
              controller: nama,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: prodi,
              decoration: const InputDecoration(labelText: 'Prodi'),
            ),
            TextField(
              controller: ipk,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'IPK'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: simpanData,
              child: const Text('Simpan / Update'),
            ),

            const Divider(),
            // ================= LIST DATA =================
            Expanded(
              child: StreamBuilder(
                stream: db.onValue,
                builder: (context, snapshot) {
                  if (!snapshot.hasData ||
                      snapshot.data!.snapshot.value == null) {
                    return const Center(child: Text('Belum ada data'));
                  }
                  final data = Map<String, dynamic>.from(
                    snapshot.data!.snapshot.value as Map,
                  );
                  return ListView(
                    children: data.values.map((m) {
                      return Card(
                        child: ListTile(
                          title: Text(m['nama']),
                          subtitle: Text('${m['prodi']} | IPK ${m['ipk']}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () {
                                  nim.text = m['nim'];
                                  nama.text = m['nama'];
                                  email.text = m['email'];
                                  prodi.text = m['prodi'];
                                  ipk.text = m['ipk'].toString();
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  hapusData(m['nim']);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
