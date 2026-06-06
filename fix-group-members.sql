-- ============================================
-- Fix: Add owner as member for existing groups
-- Run this in your Supabase SQL Editor
-- ============================================

-- Add the missing function if it doesn't exist
CREATE OR REPLACE FUNCTION public.add_owner_as_member()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO public.study_group_members (group_id, user_id, role)
  VALUES (NEW.id, NEW.owner_id, 'owner')
  ON CONFLICT (group_id, user_id) DO NOTHING;
  RETURN NEW;
END;
$$;

-- Add the missing trigger if it doesn't exist
DROP TRIGGER IF EXISTS add_study_group_owner ON public.study_groups;
CREATE TRIGGER add_study_group_owner
AFTER INSERT ON public.study_groups
FOR EACH ROW EXECUTE FUNCTION public.add_owner_as_member();

-- Fix existing groups: Add owner as member for any groups where they're not already a member
INSERT INTO public.study_group_members (group_id, user_id, role)
SELECT g.id, g.owner_id, 'owner'
FROM public.study_groups g
WHERE NOT EXISTS (
  SELECT 1 FROM public.study_group_members m
  WHERE m.group_id = g.id AND m.user_id = g.owner_id
)
ON CONFLICT (group_id, user_id) DO NOTHING;
