-- ============================================
-- Add email column to profiles table
-- Run this in your Supabase SQL Editor
-- ============================================

-- Add email column to profiles
ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS email TEXT;

-- Update the handle_new_user function to include email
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
  INSERT INTO public.profiles (user_id, full_name, email)
  VALUES (NEW.id, COALESCE(meta_name, fallback_name), NEW.email);
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path = public;

-- Update existing profiles to include email
UPDATE public.profiles p
SET email = a.email
FROM auth.users a
WHERE p.user_id = a.id AND p.email IS NULL;

-- Update profiles with "Member" as name to use email prefix
UPDATE public.profiles
SET full_name = UPPER(LEFT(SPLIT_PART(email, '@', 1), 1)) || 
               RIGHT(SPLIT_PART(email, '@', 1), LENGTH(SPLIT_PART(email, '@', 1)) - 1)
WHERE full_name = 'Member' OR full_name IS NULL OR full_name = '';
