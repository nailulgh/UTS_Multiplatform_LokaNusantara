import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final int savedCount;
  final String currentCity;
  final String currentDistrict;
  final VoidCallback? onOpenSaved;
  final bool isStandalone;

  const ProfilePage({
    super.key,
    this.savedCount = 4,
    this.currentCity = 'Kota Malang',
    this.currentDistrict = 'Klojen',
    this.onOpenSaved,
    this.isStandalone = false,
  });

  static const String routeName = '/profile';

  // Design System Tokens (Stitch MCP)
  static const Color primaryTeal = Color(0xFF0D9488);
  static const Color primaryDark = Color(0xFF0F766E);
  static const Color primaryLight = Color(0xFFCCFBF1);
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderSubtle = Color(0xFFE2E8F0);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color dangerRed = Color(0xFFDC2626);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundLight,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        automaticallyImplyLeading: isStandalone,
        leading: isStandalone
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new,
                    color: textPrimary, size: 18),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        title: const Text(
          'Profil Saya',
          style: TextStyle(
            color: textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: textPrimary),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Pengaturan aplikasi LokaNusantara v1.0.0'),
                  duration: Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: borderSubtle, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Column(
          children: [
            // 1. Student Profile Header Card (Modul 05 Card)
            _buildProfileHeader(context),

            const SizedBox(height: 16),

            // 2. Quick Stat Box (Modul 04 Expanded 3 Kolom)
            _buildQuickStatRow(),

            const SizedBox(height: 20),

            // 3. Menu Section: Eksplorasi & Preferensi (Modul 05 ListTile)
            _buildMenuSection(
              title: 'Eksplorasi & Preferensi',
              items: [
                _MenuItem(
                  icon: Icons.bookmark_added_outlined,
                  iconColor: primaryTeal,
                  title: 'Koleksi Favorit Saya',
                  subtitle: '$savedCount destinasi tersimpan',
                  onTap: () {
                    if (onOpenSaved != null) {
                      onOpenSaved!();
                    } else {
                      Navigator.pushNamed(context, '/saved');
                    }
                  },
                ),
                _MenuItem(
                  icon: Icons.my_location_outlined,
                  iconColor: const Color(0xFF3B82F6),
                  title: 'Lokasi & GPS Aktif',
                  subtitle: '$currentDistrict, $currentCity',
                  onTap: () {
                    // [Modul 12 - GPS Info]
                    _showGpsInfoDialog(context);
                  },
                ),
                _MenuItem(
                  icon: Icons.history_outlined,
                  iconColor: accentAmber,
                  title: 'Riwayat Kunjungan',
                  subtitle: '12 tempat telah dikunjungi',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Menampilkan riwayat kunjungan wisata.'),
                        duration: Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 4. Menu Section: Info Praktikum & Aplikasi
            _buildMenuSection(
              title: 'Informasi UTS & Praktikum',
              items: [
                _MenuItem(
                  icon: Icons.menu_book_outlined,
                  iconColor: const Color(0xFF8B5CF6),
                  title: 'Integrasi Modul 01 - 13',
                  subtitle: 'Status: 100% Selesai & Terverifikasi',
                  badgeText: 'LENGKAP',
                  onTap: () => _showModulesDialog(context),
                ),
                _MenuItem(
                  icon: Icons.info_outline,
                  iconColor: primaryDark,
                  title: 'Tentang Aplikasi LokaNusantara',
                  subtitle: 'Versi 1.0.0 (Ganjil 2025/2026)',
                  onTap: () => _showAboutDialog(context),
                ),
                _MenuItem(
                  icon: Icons.restart_alt_outlined,
                  iconColor: dangerRed,
                  title: 'Reset Preferensi Data',
                  subtitle: 'Kembalikan setelan default aplikasi',
                  isDestructive: true,
                  onTap: () => _showResetDialog(context),
                ),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// [Modul 02, 03, 05 - Header Profil Mahasiswa]:
  Widget _buildProfileHeader(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: borderSubtle),
      ),
      color: surfaceWhite,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Avatar Foto dengan Border Emerald Teal
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: primaryTeal, width: 2.5),
              ),
              child: const CircleAvatar(
                radius: 40,
                backgroundColor: primaryLight,
                child: Icon(
                  Icons.person,
                  size: 48,
                  color: primaryTeal,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Nama Mahasiswa
            const Text(
              'Muhammad Nailul Ghufron Majid',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 4),

            // NIM & Program Studi
            const Text(
              'NIM: 240605110160 • Teknik Informatika',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: textMuted,
              ),
            ),
            const SizedBox(height: 10),

            // Badge Resmi Kampus
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: primaryLight.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: primaryTeal.withValues(alpha: 0.3)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.school, size: 14, color: primaryDark),
                  SizedBox(width: 6),
                  Text(
                    'UIN Maulana Malik Ibrahim Malang',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: primaryDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// [Modul 04 - Row & Expanded 3 Kolom Metrik]:
  Widget _buildQuickStatRow() {
    return Row(
      children: [
        Expanded(
          child: _buildStatItem(
            value: '$savedCount',
            label: 'Disimpan',
            icon: Icons.bookmark,
            color: primaryTeal,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildStatItem(
            value: '12',
            label: 'Dikunjungi',
            icon: Icons.check_circle,
            color: const Color(0xFF3B82F6),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildStatItem(
            value: '8',
            label: 'Ulasan',
            icon: Icons.rate_review,
            color: accentAmber,
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required String value,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderSubtle),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: textMuted,
            ),
          ),
        ],
      ),
    );
  }

  /// [Modul 05 - ListTile Grouping]:
  Widget _buildMenuSection({
    required String title,
    required List<_MenuItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: textMuted,
              letterSpacing: 0.3,
            ),
          ),
        ),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: borderSubtle),
          ),
          color: surfaceWhite,
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: items.map((item) {
              final isLast = items.indexOf(item) == items.length - 1;
              return Column(
                children: [
                  ListTile(
                    onTap: item.onTap,
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: item.iconColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(item.icon, color: item.iconColor, size: 20),
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: item.isDestructive ? dangerRed : textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      item.subtitle,
                      style: const TextStyle(fontSize: 12, color: textMuted),
                    ),
                    trailing: item.badgeText != null
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: primaryLight,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              item.badgeText!,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: primaryDark,
                              ),
                            ),
                          )
                        : const Icon(Icons.chevron_right,
                            color: textMuted, size: 18),
                  ),
                  if (!isLast)
                    const Divider(
                      height: 1,
                      thickness: 1,
                      indent: 56,
                      color: borderSubtle,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // [Modul 12 - Dialog Info GPS]:
  void _showGpsInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.location_on, color: primaryTeal),
            SizedBox(width: 8),
            Text('Status GPS Terkini'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Informasi Geolokasi Aktif (Modul 12):'),
            const SizedBox(height: 8),
            Text('• Kecamatan: $currentDistrict'),
            Text('• Wilayah: $currentCity'),
            const Text('• Akurasi: Presisi Tinggi (High Accuracy)'),
            const Text('• Izin Lokasi: ACCESS_FINE_LOCATION (Granted)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup', style: TextStyle(color: primaryTeal)),
          ),
        ],
      ),
    );
  }

  // Dialog Daftar Pemenuhan Modul 01-13
  void _showModulesDialog(BuildContext context) {
    final modules = [
      'Modul 01: Setup Lingkungan & Inisialisasi Proyek',
      'Modul 02: Widget Row, Column, & Container',
      'Modul 03: Tata Letak Alignment & CrossAxis',
      'Modul 04: Widget Flexible & Expanded',
      'Modul 05: SizedBox, Spacer, & Card',
      'Modul 06: ListView.builder & GridView Dinamis',
      'Modul 07: Navigasi Antarhalaman (MaterialPageRoute)',
      'Modul 08: Passing Arguments Antar Layar',
      'Modul 09: StatefulWidget & setState() Reaktif',
      'Modul 10: JSON Deserialization & Model Class',
      'Modul 11: Arsitektur Model-View Modular',
      'Modul 12: Akses Lokasi GPS & Reverse Geocoding',
      'Modul 13: Arsitektur REST API & Operasi CRUD',
    ];

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cakupan Modul Praktikum 01-13'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: modules.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: primaryTeal, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      modules[i],
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(backgroundColor: primaryTeal),
            child: const Text('Selesai', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'LokaNusantara',
      applicationVersion: '1.0.0 (UTS Mobile Programming)',
      applicationLegalese: '© 2026 Muhammad Nailul Ghufron Majid - UIN Maliki Malang',
      children: const [
        SizedBox(height: 10),
        Text(
          'Aplikasi rekomendasi destinasi wisata dan kuliner lokal Malang Raya berbasis Flutter dengan penerapan Design System Google Stitch MCP dan kurikulum Modul 01-13.',
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  // [Modul 13 - Dialog Konfirmasi]:
  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Reset Data'),
        content: const Text(
          'Apakah Anda yakin ingin mengatur ulang data preferensi lokal aplikasi?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Preferensi aplikasi telah diatur ulang.'),
                  backgroundColor: dangerRed,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: dangerRed),
            child: const Text('Reset', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String? badgeText;
  final bool isDestructive;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.badgeText,
    this.isDestructive = false,
    required this.onTap,
  });
}
