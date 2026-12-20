import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../screens/add_listing_screen.dart';

class VoldogHeroBanner extends StatefulWidget {
  final VoidCallback onExploreTap;

  const VoldogHeroBanner({super.key, required this.onExploreTap});

  @override
  State<VoldogHeroBanner> createState() => _VoldogHeroBannerState();
}

class _VoldogHeroBannerState extends State<VoldogHeroBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;
  late final Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    _glowAnimation = CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  Widget _buildBenefitCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required Color iconBg,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE2E8F0),
            width: 1.0,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x060F172A),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
                border: Border.all(
                  color: iconColor.withValues(alpha: 0.25),
                  width: 0.8,
                ),
              ),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
                height: 1.15,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF64748B),
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatPill(
      {required String value,
      required String label,
      required IconData icon,
      required Color color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 13, color: color),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w900,
                color: Color(0xFF0F172A),
                height: 1.1,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Color(0xFF64748B),
                height: 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = context.watch<ThemeProvider>().config;

    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        final glow = _glowAnimation.value;

        return Container(
          margin: const EdgeInsets.fromLTRB(14, 8, 14, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Zamonaviy Yevropa Ambient Mesh Hero Banneri
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFEFF6FF), // Azure 50
                      Color(0xFFF8FAFC), // Alabaster Pearl
                      Color(0xFFFFFBEB), // Sunset Amber 50
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(config.cardRadius + 4),
                  border: Border.all(
                    color: const Color(0xFFBFDBFE)
                        .withValues(alpha: 0.85 + 0.15 * glow),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2563EB)
                          .withValues(alpha: 0.08 + 0.04 * glow),
                      blurRadius: 24 + 6 * glow,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Orqa fondagi ambient nur doiralari (European Mesh Glow)
                    Positioned(
                      top: -30,
                      right: -30,
                      child: Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFFBFDBFE)
                                  .withValues(alpha: 0.8 + 0.2 * glow),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -30,
                      left: -30,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFFFEF3C7)
                                  .withValues(alpha: 0.5 + 0.2 * glow),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Moslashuvchan 2-ustunli Tartib
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 740;

                        final heroLeftContent = Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Zamonaviy Pill Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEFF6FF),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFFBFDBFE)
                                      .withValues(alpha: 0.7 + 0.3 * glow),
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF2563EB)
                                        .withValues(alpha: 0.12 + 0.08 * glow),
                                    blurRadius: 8 + 4 * glow,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text('✨',
                                      style: TextStyle(fontSize: 12)),
                                  const SizedBox(width: 6),
                                  Text(
                                    config.heroBadge,
                                    style: const TextStyle(
                                      color: Color(0xFF1D4ED8),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Katta Sarlavha
                            Text(
                              config.heroTitle,
                              style: TextStyle(
                                fontSize: isWide ? 26 : 21,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFF0F172A),
                                height: 1.25,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 8),

                            // Tavsif
                            Text(
                              config.heroSubtitle,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF475569),
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 18),

                            // 2 ta Harakat Tugmasi
                            Wrap(
                              spacing: 12,
                              runSpacing: 10,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const AddListingScreen(),
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2563EB),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 13),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    shadowColor: const Color(0xFF2563EB)
                                        .withValues(alpha: 0.4),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.add_circle_outline_rounded,
                                          size: 17, color: Colors.white),
                                      SizedBox(width: 7),
                                      Text(
                                        'E\'lon berish',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 0.2,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                OutlinedButton(
                                  onPressed: widget.onExploreTap,
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: const Color(0xFFEFF6FF),
                                    foregroundColor: const Color(0xFF1D4ED8),
                                    side: BorderSide(
                                      color: const Color(0xFF2563EB)
                                          .withValues(alpha: 0.6 + 0.3 * glow),
                                      width: 1.3,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 18, vertical: 13),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        config.heroCtaText,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF1D4ED8),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      const Icon(Icons.arrow_downward_rounded,
                                          size: 16, color: Color(0xFF1D4ED8)),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            // Statistika & Ishonch lentasi
                            Container(
                              margin: const EdgeInsets.only(top: 18),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 9),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                  width: 0.9,
                                ),
                              ),
                              child: Wrap(
                                spacing: 14,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  _buildStatPill(
                                    value: '10,000+',
                                    label: 'Sara jonivorlar',
                                    icon: Icons.pets_rounded,
                                    color: const Color(0xFF2563EB),
                                  ),
                                  _buildStatPill(
                                    value: '100%',
                                    label: 'Veterinar ko\'rigi',
                                    icon: Icons.verified_user_rounded,
                                    color: const Color(0xFF10B981),
                                  ),
                                  _buildStatPill(
                                    value: '4.95 ★',
                                    label: 'Mijozlar bahosi',
                                    icon: Icons.star_rounded,
                                    color: const Color(0xFFD97706),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );

                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 6,
                                child: heroLeftContent,
                              ),
                              const SizedBox(width: 24),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minWidth: 280,
                                  maxWidth: 340,
                                  minHeight: 340,
                                  maxHeight: 390,
                                ),
                                child: _HeroPetCarousel(glow: glow),
                              ),
                            ],
                          );
                        } else {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              heroLeftContent,
                              const SizedBox(height: 20),
                              Center(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 380,
                                    minHeight: 280,
                                    maxHeight: 320,
                                  ),
                                  child: _HeroPetCarousel(glow: glow),
                                ),
                              ),
                            ],
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // 2. 3 ta Zamonaviy Yevropa Ishonch Plitkalari
              Row(
                children: [
                  _buildBenefitCard(
                    icon: Icons.health_and_safety_outlined,
                    title: 'Veterinar',
                    subtitle: 'Ko\'rigi & Pasport',
                    iconColor: const Color(0xFF10B981),
                    iconBg: const Color(0xFFECFDF5),
                  ),
                  const SizedBox(width: 8),
                  _buildBenefitCard(
                    icon: Icons.verified_user_outlined,
                    title: '100% Xavfsiz',
                    subtitle: 'Yevropa kafolati',
                    iconColor: const Color(0xFF2563EB),
                    iconBg: const Color(0xFFEFF6FF),
                  ),
                  const SizedBox(width: 8),
                  _buildBenefitCard(
                    icon: Icons.local_shipping_outlined,
                    title: 'Yetkazish',
                    subtitle: 'O\'zbekiston bo\'ylab',
                    iconColor: const Color(0xFFD97706),
                    iconBg: const Color(0xFFFEF3C7),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroPetItem {
  final String name;
  final String category;
  final String emoji;
  final String assetPath;
  final String status;
  final String price;

  const _HeroPetItem({
    required this.name,
    required this.category,
    required this.emoji,
    required this.assetPath,
    required this.status,
    required this.price,
  });
}

class _HeroPetCarousel extends StatefulWidget {
  final double glow;

  const _HeroPetCarousel({required this.glow});

  @override
  State<_HeroPetCarousel> createState() => _HeroPetCarouselState();
}

class _HeroPetCarouselState extends State<_HeroPetCarousel> {
  late final PageController _pageController;
  Timer? _autoSlideTimer;
  int _currentPage = 0;

  static const List<_HeroPetItem> _pets = [
    _HeroPetItem(
      name: 'To\'lqinsimon Sayroqi To\'tiqush',
      category: 'Parrandalar',
      emoji: '🦜',
      assetPath: 'assets/images/parrot.png',
      status: 'Faol & Sayroqi',
      price: '250,000 UZS',
    ),
    _HeroPetItem(
      name: 'Shotland Buklama (Scottish Fold)',
      category: 'Uy hayvonlari',
      emoji: '🐱',
      assetPath: 'assets/images/cat.jpg',
      status: 'Pasportli & Emlangan',
      price: '1,200,000 UZS',
    ),
    _HeroPetItem(
      name: 'Nemis Ovcharkasi (German Shepherd)',
      category: 'Uy hayvonlari',
      emoji: '🐕',
      assetPath: 'assets/images/dog.jpg',
      status: 'Toza naslli kuchukcha',
      price: '2,500,000 UZS',
    ),
    _HeroPetItem(
      name: 'Mittivoy Xonaki Quyoncha',
      category: 'Uy hayvonlari',
      emoji: '🐰',
      assetPath: 'assets/images/rabbit.jpg',
      status: 'Yuvosh & Bolajon',
      price: '180,000 UZS',
    ),
    _HeroPetItem(
      name: 'Naslli Qorabayir Toychoq',
      category: 'Chorva & Otlar',
      emoji: '🐎',
      assetPath: 'assets/images/horse.jpg',
      status: 'Shajarali tulpor',
      price: '24,000,000 UZS',
    ),
    _HeroPetItem(
      name: 'Oltinrang Retriever (Golden)',
      category: 'Uy hayvonlari',
      emoji: '🦮',
      assetPath: 'assets/images/golden.jpg',
      status: 'Sodiq xonadon do\'sti',
      price: '3,200,000 UZS',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startTimer();
  }

  void _startTimer() {
    _autoSlideTimer?.cancel();
    _autoSlideTimer =
        Timer.periodic(const Duration(milliseconds: 3800), (timer) {
      if (!mounted || !_pageController.hasClients) return;
      final next = (_currentPage + 1) % _pets.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _goTo(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
    _startTimer();
  }

  void _prev() {
    final target = (_currentPage - 1 + _pets.length) % _pets.length;
    _goTo(target);
  }

  void _next() {
    final target = (_currentPage + 1) % _pets.length;
    _goTo(target);
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFBFDBFE)
              .withValues(alpha: 0.85 + 0.15 * widget.glow),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2563EB)
                .withValues(alpha: 0.15 + 0.08 * widget.glow),
            blurRadius: 20 + 6 * widget.glow,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.5),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // PageView Rasmlar slayderi
            PageView.builder(
              controller: _pageController,
              onPageChanged: (idx) {
                setState(() => _currentPage = idx);
              },
              itemCount: _pets.length,
              itemBuilder: (context, index) {
                final pet = _pets[index];
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      pet.assetPath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: const Color(0xFFEFF6FF),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(pet.emoji,
                                    style: const TextStyle(fontSize: 48)),
                                const SizedBox(height: 8),
                                Text(
                                  pet.name,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2563EB),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    // Pastki gradient
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      height: 110,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.82),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Jonivor haqida ma'lumot
                    Positioned(
                      bottom: 34,
                      left: 14,
                      right: 14,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  pet.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 13.5,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black,
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${pet.emoji} ${pet.status}',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2.5),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF2563EB),
                                      Color(0xFF1D4ED8),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  pet.price,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),

            // Tepada jonivorlar ko'rsatkichi
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF60A5FA).withValues(alpha: 0.7),
                    width: 0.9,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🐾', style: TextStyle(fontSize: 10)),
                    const SizedBox(width: 4),
                    Text(
                      '${_currentPage + 1}/${_pets.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Chapga tugmasi (<)
            Positioned(
              left: 8,
              top: 0,
              bottom: 0,
              child: Center(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _prev,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.45),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.5),
                          width: 0.9,
                        ),
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: Colors.white,
                        size: 23,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // O'ngga tugmasi (>)
            Positioned(
              right: 8,
              top: 0,
              bottom: 0,
              child: Center(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _next,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.45),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.5),
                          width: 0.9,
                        ),
                      ),
                      child: const Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.white,
                        size: 23,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Pastki Slayder Nuqtalari
            Positioned(
              bottom: 9,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_pets.length, (i) {
                      final isActive = i == _currentPage;
                      return GestureDetector(
                        onTap: () => _goTo(i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 2.5),
                          width: isActive ? 20 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: isActive
                                ? const Color(0xFF60A5FA)
                                : Colors.white.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
