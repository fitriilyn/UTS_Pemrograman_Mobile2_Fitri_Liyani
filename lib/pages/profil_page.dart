import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../widgets/hobby_item.dart';
import '../widgets/info_card.dart';
import '../widgets/skill_item.dart';

class ProfilPage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const ProfilPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  late Profile mahasiswa;
  final TextEditingController _hobiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    mahasiswa = Profile(
      nama: 'Fitri Liyani',
      nim: '24552011166',
      jurusan: 'Teknik Informatika',
      kelas: 'TIF K 24A',
      email: 'fitriilyn68@gmail.com',
      telepon: '0815-3634-3368',
      fotoUrl: 'assets/images/fitri.jpg',
      status: StatusMahasiswa.aktif,
      hobi: [
        'Membaca',
        'Menulis',
        'Desain Grafis & UI/UX',
        'Organisasi & Event',
        'Kustomisasi Desktop',
      ],
      skill: [
        Skill(nama: 'Desain Grafis (Canva)', kategori: 'Design', tingkat: 0.88),
        Skill(nama: 'UI/UX Prototyping', kategori: 'Design', tingkat: 0.80),
        Skill(
            nama: 'Pengolahan Data & Office',
            kategori: 'Data & Admin',
            tingkat: 0.78),
        Skill(nama: 'HTML, CSS & PHP Dasar', kategori: 'Web Dev', tingkat: 0.75),
        Skill(nama: 'Flutter & Mobile Dasar', kategori: 'Mobile', tingkat: 0.72),
        Skill(
            nama: 'Manajemen Acara & Tim',
            kategori: 'Soft Skill',
            tingkat: 0.85),
      ],
    );
  }

  @override
  void dispose() {
    _hobiController.dispose();
    super.dispose();
  }

  void _tampilkanDialogTambahHobi() {
    _hobiController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Hobi Baru'),
        content: TextField(
          controller: _hobiController,
          decoration: const InputDecoration(
            hintText: 'Contoh: Fotografi, Membaca...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                mahasiswa.tambahHobi(_hobiController.text);
              });
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: widget.isDarkMode ? 'Mode Terang' : 'Mode Gelap',
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double maxWidth =
              constraints.maxWidth > 800 ? 760 : constraints.maxWidth;
          final int gridColumns = constraints.maxWidth > 600 ? 3 : 2;

          return Center(
            child: SizedBox(
              width: maxWidth,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. HEADER PROFIL MENGGUNAKAN STACK
                    _buildHeaderStack(colorScheme),
                    const SizedBox(height: 24),

                    // 2. INFORMASI AKADEMIK & KONTAK (InfoCard)
                    const Text(
                      'Informasi Akademik & Kontak',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    InfoCard(
                      icon: Icons.badge_outlined,
                      label: 'NIM & Kelas',
                      value: '${mahasiswa.nim} • ${mahasiswa.kelas}',
                    ),
                    InfoCard(
                      icon: Icons.school_outlined,
                      label: 'Program Studi',
                      value:
                          '${mahasiswa.jurusan} - Universitas Teknologi Bandung',
                      iconColor: colorScheme.secondary,
                    ),
                    InfoCard(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: mahasiswa.email,
                    ),
                    InfoCard(
                      icon: Icons.phone_android_outlined,
                      label: 'Telepon / WhatsApp',
                      value: mahasiswa.telepon,
                      iconColor: colorScheme.secondary,
                    ),
                    const SizedBox(height: 20),

                    // 3. BAGIAN HOBI MENGGUNAKAN ListView.builder
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Hobi & Minat',
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        TextButton.icon(
                          onPressed: _tampilkanDialogTambahHobi,
                          icon: const Icon(Icons.add_circle_outline, size: 18),
                          label: const Text('Tambah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 44,
                      child: mahasiswa.hobi.isEmpty
                          ? const Center(
                              child: Text('Belum ada hobi ditambahkan.'))
                          : ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: mahasiswa.hobi.length,
                              itemBuilder: (context, index) {
                                return HobbyItem(
                                  hobi: mahasiswa.hobi[index],
                                  onDelete: () {
                                    setState(() {
                                      mahasiswa.hapusHobi(index);
                                    });
                                  },
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 24),

                    // 4. BAGIAN SKILL MENGGUNAKAN GridView.builder
                    const Text(
                      'Keahlian (Skills)',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: mahasiswa.skill.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: gridColumns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.45,
                      ),
                      itemBuilder: (context, index) {
                        return SkillItem(skill: mahasiswa.skill[index]);
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderStack(ColorScheme colorScheme) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colorScheme.primary.withValues(alpha: 0.85),
                colorScheme.secondary.withValues(alpha: 0.85),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: Image.asset(
                        mahasiswa.fotoUrl,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.person_rounded,
                          size: 54,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.verified_rounded,
                        color: colorScheme.secondary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                mahasiswa.nama,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                mahasiswa.getRingkasanIdentitas(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.92),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<StatusMahasiswa>(
                    value: mahasiswa.status,
                    dropdownColor: colorScheme.primary,
                    iconEnabledColor: Colors.white,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    items: StatusMahasiswa.values.map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text('Status: ${status.label}'),
                      );
                    }).toList(),
                    onChanged: (StatusMahasiswa? value) {
                      if (value != null) {
                        setState(() {
                          mahasiswa.ubahStatus(value);
                        });
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}