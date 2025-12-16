import 'package:firebase_database/firebase_database.dart';
import '../model/mahasiswa.dart';

class FirebaseService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref('mahasiswa');
  Future<void> tambah(Mahasiswa mhs) async {
    await _db.child(mhs.nim).set(mhs.toJson());
  }

  Future<void> update(Mahasiswa mhs) async {
    await _db.child(mhs.nim).update(mhs.toJson());
  }

  Future<void> delete(String nim) async {
    await _db.child(nim).remove();
  }

  DatabaseReference streamMahasiswa() => _db;
}
