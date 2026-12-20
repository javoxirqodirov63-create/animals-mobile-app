import 'package:flutter/material.dart';
import '../screens/add_listing_screen.dart';

class TrustBanner extends StatelessWidget {
  const TrustBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 6, 14, 8),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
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
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 600;

          final items = [
            _buildPerkItem(
              context: context,
              emoji: '✨',
              title: '1 daqiqada bepul e\'lon',
              desc: 'Sotuvchilar uchun qulay',
              iconColor: const Color(0xFF2563EB),
              bg: const Color(0xFFEFF6FF),
              isClickable: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddListingScreen(),
                  ),
                );
              },
            ),
            _buildPerkItem(
              context: context,
              emoji: '🩺',
              title: 'Veterinar ko\'rigi',
              desc: 'Pasport va emlash kafolati',
              iconColor: const Color(0xFF10B981),
              bg: const Color(0xFFECFDF5),
            ),
            _buildPerkItem(
              context: context,
              emoji: '🛡️',
              title: 'Xavfsiz yetkazish',
              desc: 'Yevropa sifat kafolati',
              iconColor: const Color(0xFFD97706),
              bg: const Color(0xFFFEF3C7),
            ),
          ];

          if (isCompact) {
            return Column(
              children: [
                items[0],
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: items[1]),
                    const SizedBox(width: 8),
                    Expanded(child: items[2]),
                  ],
                ),
              ],
            );
          }

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.map((w) => Expanded(child: w)).toList(),
          );
        },
      ),
    );
  }

  static Widget _buildPerkItem({
    required BuildContext context,
    required String emoji,
    required String title,
    required String desc,
    required Color iconColor,
    required Color bg,
    bool isClickable = false,
    VoidCallback? onTap,
  }) {
    final content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: iconColor.withValues(alpha: 0.3),
              width: 0.8,
            ),
          ),
          child: Text(
            emoji,
            style: const TextStyle(fontSize: 14),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              Text(
                desc,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    if (isClickable && onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          child: content,
        ),
      );
    }

    return content;
  }
}
