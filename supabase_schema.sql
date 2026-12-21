-- =====================================================================
-- Animals-uz — Global Supabase PostgreSQL Sxemasi (v2.0 — Play Store Ready)
-- Supabase Dashboard -> SQL Editor bo'limiga qo'yib 1 marta "Run" bosing.
-- =====================================================================

-- 1. E'lonlar jadvali (public.listings)
CREATE TABLE IF NOT EXISTS public.listings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    price NUMERIC(14, 2) NOT NULL CHECK (price >= 0),
    currency TEXT NOT NULL DEFAULT 'UZS',
    is_negotiable BOOLEAN NOT NULL DEFAULT true,
    category_id INTEGER NOT NULL,
    category_name TEXT NOT NULL,
    region_id INTEGER NOT NULL,
    region_name TEXT NOT NULL,
    district_id INTEGER NOT NULL,
    district_name TEXT NOT NULL,
    contact_phone TEXT NOT NULL,
    seller_name TEXT NOT NULL DEFAULT 'Foydalanuvchi',
    image_urls TEXT[] NOT NULL DEFAULT '{}',
    views_count INTEGER NOT NULL DEFAULT 0,
    breed TEXT NOT NULL DEFAULT '',
    age TEXT NOT NULL DEFAULT '',
    gender TEXT NOT NULL DEFAULT 'Erkak',
    is_vaccinated BOOLEAN NOT NULL DEFAULT true,
    has_passport BOOLEAN NOT NULL DEFAULT true,
    is_featured BOOLEAN NOT NULL DEFAULT false,
    is_verified_seller BOOLEAN NOT NULL DEFAULT false,
    seller_rating NUMERIC(3, 2) NOT NULL DEFAULT 5.00,
    seller_review_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Mavjud jadval bo'lsa yangi ustunlarni xavfsiz qo'shish
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL;
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS breed TEXT NOT NULL DEFAULT '';
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS age TEXT NOT NULL DEFAULT '';
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS gender TEXT NOT NULL DEFAULT 'Erkak';
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS is_vaccinated BOOLEAN NOT NULL DEFAULT true;
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS has_passport BOOLEAN NOT NULL DEFAULT true;
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS is_featured BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS is_verified_seller BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS seller_rating NUMERIC(3, 2) NOT NULL DEFAULT 5.00;
ALTER TABLE public.listings ADD COLUMN IF NOT EXISTS seller_review_count INTEGER NOT NULL DEFAULT 0;

-- 2. Mijozlar fikr-mulohazalari jadvali (public.customer_reviews)
CREATE TABLE IF NOT EXISTS public.customer_reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    author TEXT NOT NULL,
    location TEXT NOT NULL DEFAULT 'O''zbekiston',
    rating NUMERIC(2, 1) NOT NULL DEFAULT 5.0 CHECK (rating >= 1.0 AND rating <= 5.0),
    purchase_tag TEXT NOT NULL DEFAULT '🐾 Animals-uz mijozi',
    review_text TEXT NOT NULL,
    helpful_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3. Tezkor qidiruv va filtrlash indekslari
CREATE INDEX IF NOT EXISTS idx_listings_created_at
    ON public.listings (created_at DESC);
CREATE INDEX IF NOT EXISTS idx_listings_category_created
    ON public.listings (category_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_listings_region_created
    ON public.listings (region_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_listings_featured
    ON public.listings (created_at DESC)
    WHERE is_featured = true;
CREATE INDEX IF NOT EXISTS idx_listings_user_id
    ON public.listings (user_id)
    WHERE user_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_reviews_created_at
    ON public.customer_reviews (created_at DESC);

-- 4. Data API ruxsatlari va Row Level Security (RLS)
GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT, INSERT ON public.listings TO anon, authenticated;
GRANT UPDATE, DELETE ON public.listings TO authenticated;
GRANT SELECT, INSERT ON public.customer_reviews TO anon, authenticated;

ALTER TABLE public.listings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.customer_reviews ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "E'lonlarni hamma ko'ra oladi" ON public.listings;
CREATE POLICY "E'lonlarni hamma ko'ra oladi"
    ON public.listings FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "Hamma yangi e'lon qo'sha oladi" ON public.listings;
CREATE POLICY "Hamma yangi e'lon qo'sha oladi"
    ON public.listings FOR INSERT
    TO anon, authenticated
    WITH CHECK (true);

DROP POLICY IF EXISTS "Sotuvchi o'z e'lonini tahrirlay oladi" ON public.listings;
CREATE POLICY "Sotuvchi o'z e'lonini tahrirlay oladi"
    ON public.listings FOR UPDATE
    TO authenticated
    USING ((SELECT auth.uid()) = user_id)
    WITH CHECK ((SELECT auth.uid()) = user_id);

DROP POLICY IF EXISTS "Sotuvchi o'z e'lonini o'chira oladi" ON public.listings;
CREATE POLICY "Sotuvchi o'z e'lonini o'chira oladi"
    ON public.listings FOR DELETE
    TO authenticated
    USING ((SELECT auth.uid()) = user_id);

DROP POLICY IF EXISTS "Sharhlarni hamma ko'ra oladi" ON public.customer_reviews;
CREATE POLICY "Sharhlarni hamma ko'ra oladi"
    ON public.customer_reviews FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "Hamma yangi sharh qoldira oladi" ON public.customer_reviews;
CREATE POLICY "Hamma yangi sharh qoldira oladi"
    ON public.customer_reviews FOR INSERT
    TO anon, authenticated
    WITH CHECK (true);

-- 5. E'lon rasmlari uchun Supabase Storage bucket (listing-images)
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'listing-images',
    'listing-images',
    true,
    5242880,
    ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS "E'lon rasmlarini hamma ko'ra oladi" ON storage.objects;
CREATE POLICY "E'lon rasmlarini hamma ko'ra oladi"
    ON storage.objects FOR SELECT
    TO anon, authenticated
    USING (bucket_id = 'listing-images');

DROP POLICY IF EXISTS "E'lon rasmlarini yuklash ruxsati" ON storage.objects;
CREATE POLICY "E'lon rasmlarini yuklash ruxsati"
    ON storage.objects FOR INSERT
    TO anon, authenticated
    WITH CHECK (bucket_id = 'listing-images');
