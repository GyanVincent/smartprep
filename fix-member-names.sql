-- ============================================
-- Fix: Update users with "Member" as name to use email prefix
-- Run this in your Supabase SQL Editor
-- ============================================

-- Update profiles where full_name is "Member" to use email prefix
UPDATE public.profiles p
SET full_name = (
  SELECT UPPER(LEFT(SPLIT_PART(a.email, '@', 1), 1)) ||
         RIGHT(SPLIT_PART(a.email, '@', 1), LENGTH(SPLIT_PART(a.email, '@', 1)) - 1)
  FROM auth.users a
  WHERE a.id = p.user_id
)
WHERE p.full_name = 'Member' OR p.full_name IS NULL OR p.full_name = '';

-- Update the handle_new_user function to prevent future "Member" names
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
DECLARE
  meta_name TEXT;
  fallback_name TEXT;
BEGIN
  meta_name := NULLIF(TRIM(COALESCE(NEW.raw_user_meta_data->>'full_name', '')), '');
  fallback_name := split_part(COALESCE(NEW.email, ''), '@', 1);
  -- Capitalize first letter of email prefix
  fallback_name := UPPER(LEFT(fallback_name, 1)) || RIGHT(fallback_name, LENGTH(fallback_name) - 1);
  INSERT INTO public.profiles (user_id, full_name)
  VALUES (NEW.id, COALESCE(meta_name, fallback_name));
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path = public;
