import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/models/listing_model.dart';
import '../providers/listing_provider.dart';
import '../screens/listing_detail_screen.dart';

class ListingCard extends StatefulWidget {
  final Listing listing;

  const ListingCard({super.key, required this.listing});

  @override
  State<ListingCard> createState() => _ListingCardState();
}

class _ListingCardState extends State<ListingCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final listing = widget.listing;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0.0, _isHovered ? -4.0 : 0.0, 0.0),
        decoration: BoxDecoration(
          color: Colors.white, // Sof toza oq suzuvchi kartochka
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? const Color(0xFF3B82F6)
                : const Color(0xFFE2E8F0),
            width: _isHovered ? 1.5 : 1.0,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: const Color(0xFF2563EB).withValues(alpha: 0.18),
                    blurRadius: 20,
                    spreadRadius: 1,
                    offset: const Offset(0, 6),
                  ),
                  const BoxShadow(
                    color: Color(0x0F0F172A),
                    blurRadius: 10,
                  ),
                ]
              : const [
                  BoxShadow(
                    color: Color(0x080F172A),
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ListingDetailScreen(listing: listing),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. Rasm va Mikronishonlar
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                      child: SizedBox(
                        height: 136,
                        width: double.infinity,
                        child: (listing.imageUrls.isNotEmpty &&
                                listing.imageUrls.first.startsWith('assets/'))
                            ? Image.asset(
                                listing.imageUrls.first,
                                fit: BoxFit.cover,
                              )
                            : Image.network(
                                listing.imageUrls.isNotEmpty
                                    ? listing.imageUrls.first
                                    : 'https://via.placeholder.com/300',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Image.asset(
                                  'assets/images/cat.jpg',
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),

                    // Yuqori chap: Nishonlar
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Row(
                        children: [
                          if (listing.isFeatured)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 3),
                              margin: const EdgeInsets.only(right: 4),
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
                                  Text('⭐', style: TextStyle(fontSize: 9)),
                                  SizedBox(width: 3),
                                  Text(
                                    'Sara',
                                    style: TextStyle(
                                      color: Color(0xFF92400E),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (listing.hasPassport)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0F2FE),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0xFFBAE6FD),
                                  width: 0.9,
                                ),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('🩺', style: TextStyle(fontSize: 9)),
                                  SizedBox(width: 3),
                                  Text(
                                    'Pasport',
                                    style: TextStyle(
                                      color: Color(0xFF0369A1),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),

                    // Yuqori o'ng: Sevimlilar yurakchasi
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Consumer<ListingProvider>(
                        builder: (context, provider, child) {
                          final isFav = listing.isFavorite;
                          return GestureDetector(
                            onTap: () => provider.toggleFavorite(listing.id),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: 0.95),
                                border: Border.all(
                                  color: isFav
                                      ? const Color(0xFFEF4444)
                                      : const Color(0xFFE2E8F0),
                                  width: 1,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x14000000),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              child: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                color: isFav
                                    ? const Color(0xFFEF4444)
                                    : const Color(0xFF94A3B8),
                                size: 15,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Pastki chap: Zoti nishoni (Royal Azure Gradient)
                    if (listing.breed.isNotEmpty)
                      Positioned(
                        bottom: 6,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2.5),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF2563EB),
                                Color(0xFF3B82F6),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x332563EB),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Text(
                            listing.breed,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                // 2. Kontent va Ma'lumotlar
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Narx va Kelishiladi nishoni
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              listing.formattedPrice,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF2563EB),
                                letterSpacing: -0.2,
                              ),
                            ),
                          ),
                          if (listing.isNegotiable)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF3C7),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: const Color(0xFFFDE68A),
                                  width: 0.7,
                                ),
                              ),
                              child: const Text(
                                'Kelishiladi',
                                style: TextStyle(
                                  color: Color(0xFF92400E),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),

                      // Sarlavha
                      Text(
                        listing.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Parametr nishonlari (Yoshi va Emlash holati)
                      Row(
                        children: [
                          if (listing.age.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              margin: const EdgeInsets.only(right: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1F5F9),
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                  width: 0.6,
                                ),
                              ),
                              child: Text(
                                listing.age,
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  color: Color(0xFF475569),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          if (listing.isVaccinated)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  color: const Color(0xFFA7F3D0),
                                  width: 0.6,
                                ),
                              ),
                              child: const Text(
                                '✓ Emlangan',
                                style: TextStyle(
                                  fontSize: 9.5,
                                  color: Color(0xFF065F46),
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),

                      // Joylashuv va Vaqt
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 13,
                            color: Color(0xFF2563EB),
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              '${listing.regionName.replaceAll(" viloyati", "").replaceAll(" shahri", "")} • ${listing.timeAgo}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10.5,
                                color: Color(0xFF64748B),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (listing.isVerifiedSeller)
                            const Icon(
                              Icons.verified_rounded,
                              size: 14,
                              color: Color(0xFF2563EB),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
