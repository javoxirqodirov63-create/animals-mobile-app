import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/listing_model.dart';

class SupabaseService {
  // ==============================================================
  // Build paytida --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
  // orqali yoki quyidagi konstantalar orqali ulanadi:
  // ==============================================================
  static const String _envUrl = String.fromEnvironment('SUPABASE_URL');
  static const String _envAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static const String _fallbackUrl = 'https://YOUR_PROJECT_ID.supabase.co';
  static const String _fallbackAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  static String get supabaseUrl => _envUrl.isNotEmpty ? _envUrl : _fallbackUrl;
  static String get supabaseAnonKey =>
      _envAnonKey.isNotEmpty ? _envAnonKey : _fallbackAnonKey;

  static const String listingImagesBucket = 'listing-images';

  static bool get isConfigured =>
      supabaseUrl.isNotEmpty &&
      supabaseAnonKey.isNotEmpty &&
      !supabaseUrl.contains('YOUR_PROJECT_ID') &&
      supabaseAnonKey != 'YOUR_SUPABASE_ANON_KEY';

  static Future<void> initialize() async {
    if (isConfigured) {
      try {
        await Supabase.initialize(
          url: supabaseUrl,
          publishableKey: supabaseAnonKey,
        );
      } catch (e) {
        debugPrint('Supabase initializatsiya xatosi: $e');
      }
    }
  }

  // E'lon rasmini Supabase Storage (listing-images) ga yuklash
  static Future<String?> uploadListingImage({
    required Uint8List bytes,
    required String fileExtension,
  }) async {
    if (!isConfigured) return null;
    try {
      final ext = fileExtension.toLowerCase().replaceAll('.', '');
      final safeExt = (ext == 'png' || ext == 'webp') ? ext : 'jpg';
      final contentType = safeExt == 'png'
          ? 'image/png'
          : safeExt == 'webp'
              ? 'image/webp'
              : 'image/jpeg';
      final path = 'uploads/${DateTime.now().millisecondsSinceEpoch}.$safeExt';

      await Supabase.instance.client.storage.from(listingImagesBucket).uploadBinary(
            path,
            bytes,
            fileOptions: FileOptions(
              contentType: contentType,
              upsert: false,
            ),
          );

      return Supabase.instance.client.storage
          .from(listingImagesBucket)
          .getPublicUrl(path);
    } catch (e) {
      debugPrint('Rasmni yuklashda xatolik: $e');
      return null;
    }
  }

  // Barcha e'lonlarni onlayn bazadan olish
  static Future<List<Listing>> fetchListings() async {
    if (!isConfigured) return [];
    try {
      final response = await Supabase.instance.client
          .from('listings')
          .select()
          .order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data.map((item) {
        return Listing(
          id: item['id'].toString(),
          title: item['title'] ?? '',
          description: item['description'] ?? '',
          price: (item['price'] as num?)?.toDouble() ?? 0.0,
          currency: item['currency'] ?? 'UZS',
          isNegotiable: item['is_negotiable'] ?? true,
          categoryId: item['category_id'] as int? ?? 1,
          categoryName: item['category_name'] ?? '',
          regionId: item['region_id'] as int? ?? 1,
          regionName: item['region_name'] ?? '',
          districtId: item['district_id'] as int? ?? 1,
          districtName: item['district_name'] ?? '',
          contactPhone: item['contact_phone'] ?? '',
          sellerName: item['seller_name'] ?? 'Foydalanuvchi',
          imageUrls: (item['image_urls'] as List<dynamic>?)
                  ?.map((e) => e.toString())
                  .toList() ??
              [],
          createdAt: DateTime.tryParse(item['created_at'] ?? '') ??
              DateTime.now(),
          viewsCount: item['views_count'] as int? ?? 0,
          breed: item['breed'] ?? '',
          age: item['age'] ?? '',
          gender: item['gender'] ?? 'Erkak',
          isVaccinated: item['is_vaccinated'] ?? true,
          hasPassport: item['has_passport'] ?? true,
          isFeatured: item['is_featured'] ?? false,
          isVerifiedSeller: item['is_verified_seller'] ?? false,
          sellerRating: (item['seller_rating'] as num?)?.toDouble() ?? 5.0,
          sellerReviewCount: item['seller_review_count'] as int? ?? 0,
        );
      }).toList();
    } catch (e) {
      debugPrint('E\'lonlarni yuklashda xatolik: $e');
      return [];
    }
  }

  // Yangi e'lonni onlayn bazaga yozish
  static Future<bool> createListing(Listing listing) async {
    if (!isConfigured) return false;
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      await Supabase.instance.client.from('listings').insert({
        'id': listing.id,
        if (currentUser != null) 'user_id': currentUser.id,
        'title': listing.title,
        'description': listing.description,
        'price': listing.price,
        'currency': listing.currency,
        'is_negotiable': listing.isNegotiable,
        'category_id': listing.categoryId,
        'category_name': listing.categoryName,
        'region_id': listing.regionId,
        'region_name': listing.regionName,
        'district_id': listing.districtId,
        'district_name': listing.districtName,
        'contact_phone': listing.contactPhone,
        'seller_name': listing.sellerName,
        'image_urls': listing.imageUrls,
        'breed': listing.breed,
        'age': listing.age,
        'gender': listing.gender,
        'is_vaccinated': listing.isVaccinated,
        'has_passport': listing.hasPassport,
        'is_featured': listing.isFeatured,
        'is_verified_seller': listing.isVerifiedSeller,
        'seller_rating': listing.sellerRating,
        'seller_review_count': listing.sellerReviewCount,
        'created_at': listing.createdAt.toIso8601String(),
      });
      return true;
    } catch (e) {
      debugPrint('E\'lonni saqlashda xatolik: $e');
      return false;
    }
  }

  // Mijozlar sharhlarini onlayn bazadan olish
  static Future<List<Map<String, dynamic>>> fetchReviews() async {
    if (!isConfigured) return [];
    try {
      final response = await Supabase.instance.client
          .from('customer_reviews')
          .select()
          .order('created_at', ascending: false)
          .limit(30);
      return List<Map<String, dynamic>>.from(response as List<dynamic>);
    } catch (e) {
      debugPrint('Sharhlarni yuklashda xatolik: $e');
      return [];
    }
  }

  // Yangi mijoz sharhini onlayn bazaga yozish
  static Future<bool> createReview({
    required String author,
    required String location,
    required double rating,
    required String purchaseTag,
    required String reviewText,
  }) async {
    if (!isConfigured) return false;
    try {
      await Supabase.instance.client.from('customer_reviews').insert({
        'author': author,
        'location': location,
        'rating': rating,
        'purchase_tag': purchaseTag,
        'review_text': reviewText,
      });
      return true;
    } catch (e) {
      debugPrint('Sharhni saqlashda xatolik: $e');
      return false;
    }
  }
}
