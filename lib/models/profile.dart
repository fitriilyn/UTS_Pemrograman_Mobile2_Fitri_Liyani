enum StatusMahasiswa {
  aktif('Mahasiswa Aktif'),
  cuti('Cuti Akademik'),
  magang('Sedang Magang');

  final String label;
  const StatusMahasiswa(this.label);
}

class Skill {
  final String nama;
  final String kategori;
  final double tingkat; // Nilai 0.0 sampai 1.0

  Skill({
    required this.nama,
    required this.kategori,
    required this.tingkat,
  });
}

class Profile {
  String nama;
  String nim;
  String jurusan;
  String kelas;
  String email;
  String telepon;
  String fotoUrl;
  List<String> hobi;
  List<Skill> skill;
  StatusMahasiswa status;

  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.kelas,
    required this.email,
    required this.telepon,
    required this.fotoUrl,
    required this.hobi,
    required this.skill,
    required this.status,
  });

  // Fungsi untuk menampilkan ringkasan identitas
  String getRingkasanIdentitas() {
    return '$nama ($nim) - $jurusan';
  }

  // Fungsi untuk memanipulasi data: menambah hobi baru
  void tambahHobi(String hobiBaru) {
    if (hobiBaru.trim().isNotEmpty && !hobi.contains(hobiBaru.trim())) {
      hobi.add(hobiBaru.trim());
    }
  }

  // Fungsi untuk memanipulasi data: menghapus hobi
  void hapusHobi(int index) {
    if (index >= 0 && index < hobi.length) {
      hobi.removeAt(index);
    }
  }

  // Fungsi untuk mengubah status mahasiswa
  void ubahStatus(StatusMahasiswa statusBaru) {
    status = statusBaru;
  }
}