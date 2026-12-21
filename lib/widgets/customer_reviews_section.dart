import 'package:flutter/material.dart';
import '../core/services/supabase_service.dart';

class CustomerReviewItem {
  final String author;
  final String location;
  final String initial;
  final Color avatarColor;
  final double rating;
  final String purchaseTag;
  final String reviewText;
  final String date;
  final int helpfulCount;

  const CustomerReviewItem({
    required this.author,
    required this.location,
    required this.initial,
    required this.avatarColor,
    required this.rating,
    required this.purchaseTag,
    required this.reviewText,
    required this.date,
    required this.helpfulCount,
  });
}

class CustomerReviewsSection extends StatefulWidget {
  const CustomerReviewsSection({super.key});

  @override
  State<CustomerReviewsSection> createState() => _CustomerReviewsSectionState();
}

class _CustomerReviewsSectionState extends State<CustomerReviewsSection> {
  final ScrollController _scrollController = ScrollController();

  static const List<CustomerReviewItem> _initialReviews = [
    CustomerReviewItem(
      author: 'Jamshidbek Rahimov',
      location: 'Toshkent shahri',
      initial: 'JR',
      avatarColor: Color(0xFF2563EB),
      rating: 5.0,
      purchaseTag: '🐱 Shotland mushukchasi xaridi',
      reviewText:
          'Shotland buklama mushukchasini oldik. Sotuvchi juda madaniyatli va mas\'uliyatli ekan, veterinar pasporti va barcha emlash hujjatlarini joyida berdi. Mushukcha sog\'lom, bolalarimiz rosa suyundi!',
      date: 'Kecha, 18:40',
      helpfulCount: 38,
    ),
    CustomerReviewItem(
      author: 'Dr. Ziyodaxon Ismoilova',
      location: 'Samarqand shahri',
      initial: 'ZI',
      avatarColor: Color(0xFF10B981),
      rating: 5.0,
      purchaseTag: '🩺 Dr. Jamshidbek (Veterinar ko\'rigi)',
      reviewText:
          'Kuchukchamiz betob bo\'lib qolganda kechasi chaqiruv qildik. Shifokor 25 daqiqada yetib kelib, birinchi yordam ko\'rsatdi va kerakli muolajalarni qildi. Haqiqiy o\'z kasbining ustasi!',
      date: '2 kun oldin',
      helpfulCount: 52,
    ),
    CustomerReviewItem(
      author: 'Otabek Mirzayev',
      location: 'Farg\'ona viloyati',
      initial: 'OM',
      avatarColor: Color(0xFFD97706),
      rating: 5.0,
      purchaseTag: '🌾 Granulali kombikorm (50 kg)',
      reviewText:
          'Qoramollar uchun granulali yemga buyurtma bergandik. Yetkazib berish juda tez bo\'ldi. Molllar yaxshi yeyapti, sut mahsuldorligi sezilarli oshdi. Narxi ham do\'konlardagidan arzonroq.',
      date: '3 kun oldin',
      helpfulCount: 29,
    ),
    CustomerReviewItem(
      author: 'Malikaxon Karimova',
      location: 'Buxoro shahri',
      initial: 'MK',
      avatarColor: Color(0xFF7C3AED),
      rating: 5.0,
      purchaseTag: '🦜 Korella sayroqi to\'tiqushlar',
      reviewText:
          'Juft to\'tiqush qafasi va ozuqasi bilan xarid qildik. Jonivorlar juda quvnoq, sayrab xonadonimizga fayz kiritdi. Qafasi toza, don idishlari yangi holatda yetkazildi. Rahmat!',
      date: '4 kun oldin',
      helpfulCount: 24,
    ),
    CustomerReviewItem(
      author: 'Sherzodbek Polvonov',
      location: 'Qashqadaryo viloyati',
      initial: 'SP',
      avatarColor: Color(0xFF0284C7),
      rating: 5.0,
      purchaseTag: '🐎 Qorabayir zotli toychoq',
      reviewText:
          'Toza qon Qorabayir toychoq sotib oldik. Shajarasi, ota-onasining musobaqa natijalari to\'liq tasdiqlangan. Sotuvchi Shavkat akaga alohida minnatdorchilik, ishonchli platforma ekan!',
      date: 'Hafta oldin',
      helpfulCount: 67,
    ),
    CustomerReviewItem(
      author: 'Dilnoza Alimova',
      location: 'Andijon viloyati',
      initial: 'DA',
      avatarColor: Color(0xFFF97316),
      rating: 5.0,
      purchaseTag: '🐕 Nemis Ovcharkasi kuchukchasi',
      reviewText:
          'Suyaklari baquvvat, quloqlari tikka bo\'lgan toza naslli ovcharka kuchukcha oldik. Veterinariya klinikasi tekshiruvidan ham o\'tdik, 100% sog\'lom chiqdi. Juda mamnunmiz!',
      date: '10 kun oldin',
      helpfulCount: 45,
    ),
  ];

  late List<CustomerReviewItem> _reviews;

  @override
  void initState() {
    super.initState();
    _reviews = List<CustomerReviewItem>.from(_initialReviews);
    _loadOnlineReviews();
  }

  Future<void> _loadOnlineReviews() async {
    if (!SupabaseService.isConfigured) return;
    final online = await SupabaseService.fetchReviews();
    if (online.isEmpty || !mounted) return;
    final palette = [
      const Color(0xFF2563EB),
      const Color(0xFF10B981),
      const Color(0xFFD97706),
      const Color(0xFF7C3AED),
      const Color(0xFF0284C7),
    ];
    final loaded = online.asMap().entries.map((entry) {
      final idx = entry.key;
      final item = entry.value;
      final author = (item['author'] ?? 'Foydalanuvchi').toString();
      final parts = author.trim().split(RegExp(r'\s+'));
      final initial = parts.length >= 2
          ? '${parts[0][0]}${parts[1][0]}'.toUpperCase()
          : author.isNotEmpty
              ? author.substring(0, author.length >= 2 ? 2 : 1).toUpperCase()
              : 'AZ';
      return CustomerReviewItem(
        author: author,
        location: (item['location'] ?? 'O\'zbekiston').toString(),
        initial: initial,
        avatarColor: palette[idx % palette.length],
        rating: (item['rating'] as num?)?.toDouble() ?? 5.0,
        purchaseTag: (item['purchase_tag'] ?? '🐾 Animals-uz mijozi').toString(),
        reviewText: (item['review_text'] ?? '').toString(),
        date: 'Yangi',
        helpfulCount: (item['helpful_count'] as int?) ?? 1,
      );
    }).toList();
    setState(() {
      _reviews = [...loaded, ..._initialReviews];
    });
  }

  void _scrollLeft() {
    _scrollController.animateTo(
      (_scrollController.offset - 330)
          .clamp(0.0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  void _scrollRight() {
    _scrollController.animateTo(
      (_scrollController.offset + 330)
          .clamp(0.0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  void _showAddReviewModal(BuildContext context) {
    final nameCtrl = TextEditingController();
    final reviewCtrl = TextEditingController();
    double selectedRating = 5.0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return Container(
            padding: EdgeInsets.fromLTRB(
              20,
              16,
              20,
              MediaQuery.of(ctx).viewInsets.bottom + 24,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              border: Border(
                top: BorderSide(color: Color(0xFF2563EB), width: 1.5),
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x1F2563EB),
                  blurRadius: 24,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFBFDBFE),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Fikr-mulohaza qoldirish',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 20),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Jonivor, ozuqa yoki veterinar xizmati bo\'yicha o\'z tajribangiz bilan bo\'lishing',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: List.generate(5, (index) {
                    final star = index + 1;
                    return GestureDetector(
                      onTap: () {
                        setModalState(() {
                          selectedRating = star.toDouble();
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: Icon(
                          star <= selectedRating
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          size: 32,
                          color: const Color(0xFFF59E0B),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    labelText: 'Ismingiz va viloyatingiz',
                    hintText: 'Masalan: Jamshid, Toshkent',
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF2563EB)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: reviewCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Fikr-mulohazangiz',
                    hintText: 'Xaridingiz yoki xizmat sizga qanday yoqdi?',
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF2563EB)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final rawName = nameCtrl.text.trim();
                      final reviewText = reviewCtrl.text.trim();
                      if (reviewText.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Iltimos, fikr-mulohazangizni yozing'),
                            backgroundColor: Color(0xFFEF4444),
                          ),
                        );
                        return;
                      }
                      final parts = rawName.split(',');
                      final author = parts.first.trim().isNotEmpty
                          ? parts.first.trim()
                          : 'Animals-uz mijozi';
                      final location = parts.length > 1 && parts[1].trim().isNotEmpty
                          ? parts[1].trim()
                          : 'O\'zbekiston';
                      final initial = author.length >= 2
                          ? author.substring(0, 2).toUpperCase()
                          : author.toUpperCase();

                      final newItem = CustomerReviewItem(
                        author: author,
                        location: location,
                        initial: initial,
                        avatarColor: const Color(0xFF2563EB),
                        rating: selectedRating,
                        purchaseTag: '🐾 Animals-uz mijozi',
                        reviewText: reviewText,
                        date: 'Hozirgina',
                        helpfulCount: 1,
                      );

                      setState(() {
                        _reviews.insert(0, newItem);
                      });
                      Navigator.pop(ctx);

                      await SupabaseService.createReview(
                        author: author,
                        location: location,
                        rating: selectedRating,
                        purchaseTag: '🐾 Animals-uz mijozi',
                        reviewText: reviewText,
                      );

                      if (!mounted) return;
                      ScaffoldMessenger.of(this.context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Rahmat! Fikr-mulohazangiz muvaffaqiyatli qo\'shildi.'),
                          backgroundColor: Color(0xFF2563EB),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Yuborish',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 16, 14, 20),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x060F172A),
            blurRadius: 18,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sarlavha qatori
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFFDE68A),
                              width: 0.9,
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('⭐', style: TextStyle(fontSize: 10)),
                              SizedBox(width: 4),
                              Text(
                                '4.96 / 5.0',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF92400E),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Flexible(
                          child: Text(
                            '2,400+ mamnun xaridorlar',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Mijozlarimiz fikr-mulohazalari',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F172A),
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),

              // Boshqaruv tugmalari (< va >) hamda Fikr bildirish
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _showAddReviewModal(context),
                    icon: const Icon(Icons.rate_review_outlined,
                        size: 14, color: Color(0xFF2563EB)),
                    label: const Text(
                      'Fikr bildirish',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFEFF6FF),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      side: const BorderSide(color: Color(0xFFBFDBFE)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: _scrollLeft,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        size: 18,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  InkWell(
                    onTap: _scrollRight,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Scroll holatdagi fikr-mulohazalar karuseli
          SizedBox(
            height: 200,
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: _reviews.length,
              itemBuilder: (context, index) {
                final r = _reviews[index];
                return Container(
                  width: 320,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFFE2E8F0),
                      width: 1,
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Muallif avatar va yulduzlar
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 17,
                            backgroundColor:
                                r.avatarColor.withValues(alpha: 0.15),
                            child: Text(
                              r.initial,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                color: r.avatarColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  r.author,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                Text(
                                  r.location,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    color: Color(0xFF64748B),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCFCE7),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.verified_rounded,
                                    size: 11, color: Color(0xFF10B981)),
                                SizedBox(width: 3),
                                Text(
                                  'Xaridor',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF10B981),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Xarid qilingan jonivor/xizmat yorlig'i
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFFBFDBFE),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          r.purchaseTag,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1D4ED8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Fikr matni
                      Expanded(
                        child: Text(
                          r.reviewText,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF334155),
                            height: 1.35,
                          ),
                        ),
                      ),

                      // Pastki sana va yulduzlar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: List.generate(
                              5,
                              (i) => const Icon(
                                Icons.star_rounded,
                                size: 14,
                                color: Color(0xFFF59E0B),
                              ),
                            ),
                          ),
                          Text(
                            r.date,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
