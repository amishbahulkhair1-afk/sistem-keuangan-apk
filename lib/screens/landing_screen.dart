import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import '../services/api_service.dart';
import '../utils/app_theme.dart';
import 'login_screen.dart';

class LandingScreen extends StatefulWidget {
  final AuthService authService;
  final ApiService apiService;
  final bool isFromProfile;

  const LandingScreen({
    super.key,
    required this.authService,
    required this.apiService,
    this.isFromProfile = false,
  });

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _infoKey = GlobalKey();
  final GlobalKey _guideKey = GlobalKey();

  int _selected5W1HIndex = 0;

  final List<Map<String, dynamic>> _info5W1H = [
    {
      'code': 'WHAT',
      'title': 'Apa itu Donasi Latee?',
      'subtitle': 'Sistem Pelaporan Donasi & Keuangan Lapangan Terpadu',
      'icon': Icons.apps_rounded,
      'color': const Color(0xFF0077B6),
      'bgColor': const Color(0xFFE0F2FE),
      'content':
          'Donasi Latee adalah aplikasi mobile terintegrasi untuk pencatatan donasi, manajemen kas pos lapangan, tracking mutasi material/inventaris, pengelolaan hutang-piutang toko, serta pembukuan neraca keuangan otomatis di lingkungan Pondok Pesantren Annuqayah Latee.',
      'points': [
        'Pencatatan donasi tunai, transfer, dan droping kas bendahara.',
        'Pencatatan kas keluar pos lengkap dengan bukti foto nota fisik.',
        'Manajemen stok logistik barang dan material proyek pembangunan.',
        'Pencatatan hutang/bon tempo supplier secara akurat.',
        'Penyusunan neraca keuangan dinamis pos secara otomatis.',
      ],
    },
    {
      'code': 'WHO',
      'title': 'Siapa Pengguna & Sasarannya?',
      'subtitle': 'Petugas Lapangan, Pengurus Pondok, & Pimpinan',
      'icon': Icons.people_alt_rounded,
      'color': const Color(0xFF0D9488),
      'bgColor': const Color(0xFFCCFBF1),
      'content':
          'Sistem ini dirancang khusus untuk memfasilitasi koordinasi keuangan multi-role:',
      'points': [
        'Petugas Lapangan Pos: Mencatat arus kas harian, belanja bon, serta foto kuitansi di lokasi proyek atau unit kerja.',
        'Admin & Bendahara Keuangan: Mengontrol rekening bank induk, mendistribusikan alokasi dana pos, serta menyusun jurnal umum.',
        'Pimpinan & Dewan Pengawas: Memantau dashboard statistik, neraca konsolidasi real-time, dan mengaudit pertanggungjawaban.',
        'Donatur & Simpatisan: Menerima laporan transparansi pemanfaatan dana amanah pesantren.',
      ],
    },
    {
      'code': 'WHERE',
      'title': 'Di Mana Aplikasi Digunakan?',
      'subtitle': 'Seluruh Pos Proyek & Kelembagaan Annuqayah Latee',
      'icon': Icons.location_on_rounded,
      'color': const Color(0xFFE11D48),
      'bgColor': const Color(0xFFFFE4E6),
      'content':
          'Aplikasi ini dioperasikan di seluruh pos program yang tersebar di lingkungan Pondok Pesantren Annuqayah Latee, Guluk-Guluk, Sumenep, Madura.',
      'points': [
        'Pos Pembangunan Fisik: Pembangunan asrama santri, gedung madrasah, masjid, dan sarana pesantren.',
        'Pos Operasional Kelembagaan: Pos pemeliharaan aset, sarana air bersih, kelistrikan, dan logistik harian.',
        'Akses Mobile Fleksibel: Dapat diakses di lokasi proyek langsung menggunakan smartphone Android petugas.',
      ],
    },
    {
      'code': 'WHEN',
      'title': 'Kapan Aplikasi Digunakan?',
      'subtitle': 'Setiap Terjadi Transaksi Kas & Mutasi Logistik',
      'icon': Icons.schedule_rounded,
      'color': const Color(0xFFD97706),
      'bgColor': const Color(0xFFFEF3C7),
      'content':
          'Pencatatan dilakukan secara real-time dan berkesinambungan:',
      'points': [
        'Seketika Saat Ada Dana Masuk: Begitu kas dicairkan dari bendahara pusat atau infaq diterima di pos.',
        'Seketika Saat Belanja: Langsung difoto nota belanjanya di toko atau saat serah terima barang.',
        'Saat Mutasi Stok Logistik: Saat material tiba di gudang atau saat diambil tukang untuk pengerjaan.',
        'Saat Penutupan Neraca Periodik: Pengecekan keseimbangan saldo kas setiap akhir pekan atau akhir bulan.',
      ],
    },
    {
      'code': 'WHY',
      'title': 'Mengapa Aplikasi Ini Dibutuhkan?',
      'subtitle': 'Menjamin Transparansi, Akuntabilitas, & Neraca Klop',
      'icon': Icons.verified_user_rounded,
      'color': const Color(0xFF4F46E5),
      'bgColor': const Color(0xFFEEF2FF),
      'content':
          'Sebagai institusi pesantren yang memegang amanah umat, integritas pelaporan adalah prioritas utama:',
      'points': [
        'Menjaga Amanah Donatur: Memastikan setiap rupiah donasi tercatat dan dialokasikan sesuai tujuan.',
        'Mencegah Kebocoran & Selisih Kas: Bukti fisik digital tersimpan aman di cloud server (tidak hilang atau rusak).',
        'Eliminasi Rekap Manual: Tidak perlu lagi rekap manual di buku tulis yang memakan waktu dan berisiko salah hitung.',
        'Neraca Keuangan Otomatis Klop: Menyeimbangkan aktiva (kas, piutang, realisasi belanja) dan passiva secara presisi.',
      ],
    },
    {
      'code': 'HOW',
      'title': 'Bagaimana Cara Kerjanya?',
      'subtitle': 'Integrasi Mobile Android & Backend Cloud RESTful',
      'icon': Icons.sync_alt_rounded,
      'color': const Color(0xFF0284C7),
      'bgColor': const Color(0xFFE0F2FE),
      'content':
          'Arsitektur teknologi modern yang menghubungkan lapangan dengan pusat pembukuan:',
      'points': [
        'Input dari Smartphone Petugas: Petugas menginput data via Flutter APK yang ringan dan responsif.',
        'Sinkronisasi ke Cloud Laravel 13: Data dan foto nota dikirim ke server backend aman (Sanctum Auth).',
        'Rekonsiliasi Otomatis: Server mengkalkulasi saldo kas pos, persediaan stok logistik, dan kartu neraca.',
        'Audit & Ekspor Resmi: Pimpinan dapat mengunduh dokumen laporan neraca resmi berformat PDF kapan saja.',
      ],
    },
  ];

  final List<Map<String, dynamic>> _userGuides = [
    {
      'step': '1',
      'title': 'Login dengan Akun Petugas Resmi',
      'desc':
          'Buka aplikasi dan masuk menggunakan email serta kata sandi yang telah didaftarkan oleh administrator bendahara.',
      'icon': Icons.lock_open_rounded,
      'color': const Color(0xFF0077B6),
    },
    {
      'step': '2',
      'title': 'Pilih Pos Program Penugasan',
      'desc':
          'Pada dropdown di Beranda, pilih pos kerja yang sedang Anda tangani untuk memuat data saldo kas, transaksi, dan neraca pos tersebut.',
      'icon': Icons.account_tree_rounded,
      'color': const Color(0xFF0D9488),
    },
    {
      'step': '3',
      'title': 'Catat Kas Masuk (Pencairan / Donasi)',
      'desc':
          'Tekan tombol [Kas Masuk] untuk mencatat dana droping dari kas bendahara pusat atau penerimaan donasi langsung di pos.',
      'icon': Icons.arrow_downward_rounded,
      'color': const Color(0xFF00AA13),
    },
    {
      'step': '4',
      'title': 'Catat Kas Keluar & Upload Foto Nota',
      'desc':
          'Tekan [Kas Keluar] saat melakukan pembelian atau biaya operasional. Ambil foto bukti nota fisik langsung melalui kamera ponsel.',
      'icon': Icons.arrow_upward_rounded,
      'color': const Color(0xFFEE2737),
    },
    {
      'step': '5',
      'title': 'Pilih Status Bayar: Lunas atau Hutang/Bon',
      'desc':
          'Jika tunai, pilih [Lunas]. Jika belanja tempo ke toko supplier, pilih [Hutang/Bon] agar otomatis tercatat di modul Hutang tanpa memotong kas saat itu.',
      'icon': Icons.credit_card_rounded,
      'color': const Color(0xFF8B5CF6),
    },
    {
      'step': '6',
      'title': 'Kelola Logistik & Cek Neraca Pos',
      'desc':
          'Pantau stok material pada menu [Material] dan pastikan kartu [Neraca Pos Lapangan] di beranda selalu berstatus SEIMBANG (KLOP).',
      'icon': Icons.balance_rounded,
      'color': const Color(0xFFD97706),
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToKey(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          authService: widget.authService,
          apiService: widget.apiService,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          // 1. Background Vector & Gradient
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF0077B6), // 0% Biru laut khas Latee
                    Color(0xFF0284C7), // 25% Biru cerah
                    Color(0xFFE0F2FE), // 65% Soft ice blue
                    Color(0xFFF8FAFC), // 100% Background body
                  ],
                  stops: [0.0, 0.22, 0.65, 1.0],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0.15,
              child: Image.asset(
                'assets/images/vector.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
          ),

          // 2. Main Scroll Content
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  children: [
                    // Top Custom Header / App Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Row(
                        children: [
                          // Latee Logo Avatar
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.15),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.all(3),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/logo.jpg',
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.account_balance_rounded,
                                  color: AppTheme.primary,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        'Donasi Latee',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                          letterSpacing: -0.2,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.22),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        'RESMI',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  'Pondok Pesantren Annuqayah Latee',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11,
                                    color: Colors.white.withValues(alpha: 0.85),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (widget.isFromProfile)
                            IconButton(
                              icon: const Icon(Icons.close_rounded, color: Colors.white),
                              onPressed: () => Navigator.pop(context),
                            )
                          else
                            ElevatedButton.icon(
                              onPressed: _navigateToLogin,
                              icon: const Icon(Icons.login_rounded, size: 16),
                              label: Text(
                                'Login',
                                style: GoogleFonts.plusJakartaSans(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF0077B6),
                                elevation: 2,
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                        ],
                      ),
                    ),

                    // Scrollable Body
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: 10),

                            // HERO CARD
                            _buildHeroCard(),

                            const SizedBox(height: 24),

                            // QUICK STAT HIGHLIGHTS
                            _buildQuickStatHighlights(),

                            const SizedBox(height: 28),

                            // SECTION 1: INFORMASI SISTEM 5W + 1H
                            _buildSectionHeader(
                              key: _infoKey,
                              badge: 'INFORMASI SISTEM',
                              title: 'Mengenal Donasi Latee (5W + 1H)',
                              subtitle: 'Penjelasan menyeluruh tentang tujuan, sasaran, dan cara kerja sistem.',
                              icon: Icons.menu_book_rounded,
                            ),
                            const SizedBox(height: 14),
                            _build5W1HInteractive(),

                            const SizedBox(height: 32),

                            // SECTION 2: TATA CARA PENGGUNAAN
                            _buildSectionHeader(
                              key: _guideKey,
                              badge: 'PANDUAN OPERASIONAL',
                              title: 'Tata Cara & Alur Penggunaan',
                              subtitle: '6 langkah mudah pelaporan arus kas pos dan logistik material.',
                              icon: Icons.route_rounded,
                            ),
                            const SizedBox(height: 14),
                            _buildUserGuideList(),

                            const SizedBox(height: 32),

                            // SECTION 3: FITUR UNGGULAN
                            _buildFeaturePills(),

                            const SizedBox(height: 32),

                            // BOTTOM CTA CARD (LOGIN)
                            if (!widget.isFromProfile) ...[
                              _buildBottomCtaCard(),
                              const SizedBox(height: 40),
                            ] else ...[
                              const SizedBox(height: 24),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0077B6).withValues(alpha: 0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  color: Color(0xFF0077B6),
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PORTAL MOBILE KEUANGAN & POS',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0077B6),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Sistem Pelaporan Donasi & Kas Pos Terpadu',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textMain,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Hadir untuk menghadirkan transparansi amanah donasi, kecepatan pelaporan kas lapangan, tracking belanja material proyek, dan penyusunan neraca keuangan seimbang di Pondok Pesantren Annuqayah Latee.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              color: AppTheme.textBody,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              if (!widget.isFromProfile) ...[
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _navigateToLogin,
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: Text(
                      'Masuk ke Akun',
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0077B6),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              OutlinedButton.icon(
                onPressed: () => _scrollToKey(_infoKey),
                icon: const Icon(Icons.info_outline_rounded, size: 16),
                label: Text(
                  'Pelajari',
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF0077B6),
                  side: const BorderSide(color: Color(0xFFBAE6FD), width: 1.5),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatHighlights() {
    return Row(
      children: [
        _buildStatItem(
          icon: Icons.cloud_sync_rounded,
          title: 'Real-Time',
          subtitle: 'Sinkron Cloud',
          color: const Color(0xFF0284C7),
          bg: const Color(0xFFF0F9FF),
        ),
        const SizedBox(width: 10),
        _buildStatItem(
          icon: Icons.balance_rounded,
          title: 'Neraca Klop',
          subtitle: 'Kalkulasi Otomatis',
          color: const Color(0xFF0D9488),
          bg: const Color(0xFFF0FDFA),
        ),
        const SizedBox(width: 10),
        _buildStatItem(
          icon: Icons.inventory_2_rounded,
          title: 'Multi-Pos',
          subtitle: 'Proyek & Logistik',
          color: const Color(0xFF7C3AED),
          bg: const Color(0xFFF5F3FF),
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Color bg,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.15)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              title,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: AppTheme.textMain,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              subtitle,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    Key? key,
    required String badge,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: const Color(0xFF0077B6)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  badge,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0077B6),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppTheme.textMain,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              color: AppTheme.textMuted,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _build5W1HInteractive() {
    final active = _info5W1H[_selected5W1HIndex];

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Selector Bar (What, Who, Where, When, Why, How) dengan Wrap agar rapi & selalu punya padding kiri-kanan
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(_info5W1H.length, (idx) {
                final item = _info5W1H[idx];
                final isSelected = _selected5W1HIndex == idx;
                final Color color = item['color'] as Color;

                return InkWell(
                  onTap: () => setState(() => _selected5W1HIndex = idx),
                  borderRadius: BorderRadius.circular(12),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? color : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item['icon'] as IconData,
                          size: 15,
                          color: isSelected ? Colors.white : AppTheme.textMuted,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          item['code'] as String,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: isSelected ? Colors.white : AppTheme.textBody,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),

          const Divider(height: 1, color: Color(0xFFF1F5F9)),

          // Detail Content of Active 5W 1H
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: active['bgColor'] as Color,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        active['icon'] as IconData,
                        color: active['color'] as Color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            active['title'] as String,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textMain,
                            ),
                            softWrap: true,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            active['subtitle'] as String,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: active['color'] as Color,
                            ),
                            softWrap: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  active['content'] as String,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: AppTheme.textBody,
                    height: 1.5,
                  ),
                  softWrap: true,
                ),
                const SizedBox(height: 14),
                // Bullet points
                ...((active['points'] as List<String>).map((pt) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 6, right: 10),
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: active['color'] as Color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            pt,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              color: AppTheme.textBody,
                              height: 1.45,
                            ),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  );
                })),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserGuideList() {
    return Column(
      children: _userGuides.map((g) {
        final Color color = g['color'] as Color;

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Step Number Badge
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    g['step'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: color,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      g['title'] as String,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textMain,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      g['desc'] as String,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: AppTheme.textBody,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFeaturePills() {
    final features = [
      {
        'title': 'Foto Nota Fisik',
        'desc': 'Bukti struk belanja langsung dari kamera HP',
        'icon': Icons.camera_alt_rounded,
        'color': const Color(0xFF0077B6),
      },
      {
        'title': 'Hutang / Bon Toko',
        'desc': 'Belanja tempo terhubung otomatis ke buku hutang',
        'icon': Icons.payment_rounded,
        'color': const Color(0xFF8B5CF6),
      },
      {
        'title': 'Stok Logistik Material',
        'desc': 'Kuantitas & estimasi nilai material termonitor',
        'icon': Icons.inventory_2_rounded,
        'color': const Color(0xFF0D9488),
      },
      {
        'title': 'Multi-Role Security',
        'desc': 'Hak akses terlindungi token autentikasi Sanctum',
        'icon': Icons.security_rounded,
        'color': const Color(0xFFD97706),
      },
    ];

    Widget buildFeatureCard(Map<String, dynamic> f) {
      final color = f['color'] as Color;
      return Container(
        clipBehavior: Clip.antiAlias,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(f['icon'] as IconData, color: color, size: 22),
            const SizedBox(height: 8),
            Text(
              f['title'] as String,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: AppTheme.textMain,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 3),
            Text(
              f['desc'] as String,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                color: AppTheme.textMuted,
                height: 1.35,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fitur Unggulan Sistem',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppTheme.textMain,
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: buildFeatureCard(features[0])),
              const SizedBox(width: 10),
              Expanded(child: buildFeatureCard(features[1])),
            ],
          ),
        ),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: buildFeatureCard(features[2])),
              const SizedBox(width: 10),
              Expanded(child: buildFeatureCard(features[3])),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomCtaCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0077B6), Color(0xFF0284C7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0077B6).withValues(alpha: 0.30),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Siap Mencatat Transaksi Pos?',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Silakan masuk dengan akun resmi petugas lapangan untuk mulai mencatat arus kas, logistik material, dan memantau neraca pos.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.90),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: _navigateToLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF0077B6),
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(
              'Buka Halaman Login Sekarang',
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Versi 1.0.0 • Sistem Informasi Donasi & Keuangan Latee',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                color: Colors.white.withValues(alpha: 0.70),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
