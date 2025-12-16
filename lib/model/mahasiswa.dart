class Mahasiswa {
  String nim;
  String nama;
  String email;
  String prodi;
  double ipk;
  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.email,
    required this.prodi,
    required this.ipk,
  });
  Map<String, dynamic> toJson() => {
    'nim': nim,
    'nama': nama,
    'email': email,
    'prodi': prodi,
    'ipk': ipk,
  };
}
