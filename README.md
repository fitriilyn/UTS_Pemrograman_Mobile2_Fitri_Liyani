# Aplikasi Profil Pribadi Mahasiswa (UTS Pemrograman Mobile 2)

Aplikasi mobile *single page app* berbasis **Flutter** yang menampilkan profil pribadi mahasiswa secara interaktif, responsif, dan terstruktur sesuai ketentuan Ujian Tengah Semester (UTS) Mata Kuliah Pemrograman Mobile 2.

---

## Identitas Mahasiswa
* **Nama:** Fitri Liyani
* **NIM:** 24552011166
* **Kelas:** TIF K 24A
* **Program Studi:** Teknik Informatika – Universitas Teknologi Bandung
* **Mata Kuliah:** Pemrograman Mobile 2 (3 SKS)
* **Dosen Pengampu:** Erryck Norrys, S.Kom.

---
## Screenshoot Tampilan
Info Akademik dan Kontak
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/452af02a-8f1b-42fc-a6d1-f7201428bfd2" />
Hobi dan Minat
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/72acccfc-848d-44e9-9e07-bd2507c5499e" />
Tampilan Dark Mode
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/7434e557-c5e8-4c11-8469-0e4c468c56fe" />



## Struktur Proyek & Arsitektur
Proyek disusun secara modular di dalam direktori `lib/` dengan memisahkan model data, *custom widgets*, dan halaman utama, serta menyimpan foto profil lokal di dalam direktori `assets/images/`:

```text
uts_pemrograman_mobile_2/
├── assets/
│   └── images/
│       └── fitri.jpg             # Foto profil lokal mahasiswa
├── lib/
│   ├── models/
│   │   └── profile.dart          # Class Profile, Skill, enum StatusMahasiswa, & fungsi manipulasi data
│   ├── pages/
│   │   └── profil_page.dart      # Halaman utama profil mahasiswa (StatefulWidget)
│   ├── widgets/
│   │   ├── hobby_item.dart       # Custom widget chip hobi untuk ListView.builder
│   │   ├── info_card.dart        # Custom widget kartu informasi akademik & kontak
│   │   └── skill_item.dart       # Custom widget kartu keahlian & progress bar untuk GridView.builder
│   └── main.dart                 # Entry point, ThemeData global (Light/Dark), & Google Fonts
└── pubspec.yaml                  # Konfigurasi dependencies (google_fonts) & assets lokal
