GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.transactions, public.groups TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE ON public.budgets, public.user_settings TO anon, authenticated;
GRANT ALL ON public.transactions, public.groups, public.budgets, public.user_settings TO service_role;
ALTER TABLE public.transactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.groups ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.budgets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_settings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users can create own transactions" ON public.transactions;
DROP POLICY IF EXISTS "Users can view own transactions" ON public.transactions;
DROP POLICY IF EXISTS "Users can update own transactions" ON public.transactions;
DROP POLICY IF EXISTS "Users can delete own transactions" ON public.transactions;
CREATE POLICY "App visitors can create shared transactions" ON public.transactions FOR INSERT TO anon, authenticated WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can view shared transactions" ON public.transactions FOR SELECT TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can update shared transactions" ON public.transactions FOR UPDATE TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid) WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can delete shared transactions" ON public.transactions FOR DELETE TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);

DROP POLICY IF EXISTS "Users can create own groups" ON public.groups;
DROP POLICY IF EXISTS "Users can view own groups" ON public.groups;
DROP POLICY IF EXISTS "Users can update own groups" ON public.groups;
DROP POLICY IF EXISTS "Users can delete own groups" ON public.groups;
CREATE POLICY "App visitors can create shared groups" ON public.groups FOR INSERT TO anon, authenticated WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can view shared groups" ON public.groups FOR SELECT TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can update shared groups" ON public.groups FOR UPDATE TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid) WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can delete shared groups" ON public.groups FOR DELETE TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);

DROP POLICY IF EXISTS "Users can create own budget" ON public.budgets;
DROP POLICY IF EXISTS "Users can view own budget" ON public.budgets;
DROP POLICY IF EXISTS "Users can update own budget" ON public.budgets;
CREATE POLICY "App visitors can create shared budget" ON public.budgets FOR INSERT TO anon, authenticated WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can view shared budget" ON public.budgets FOR SELECT TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can update shared budget" ON public.budgets FOR UPDATE TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid) WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);

DROP POLICY IF EXISTS "Users can create own settings" ON public.user_settings;
DROP POLICY IF EXISTS "Users can view own settings" ON public.user_settings;
DROP POLICY IF EXISTS "Users can update own settings" ON public.user_settings;
CREATE POLICY "App visitors can create shared settings" ON public.user_settings FOR INSERT TO anon, authenticated WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can view shared settings" ON public.user_settings FOR SELECT TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);
CREATE POLICY "App visitors can update shared settings" ON public.user_settings FOR UPDATE TO anon, authenticated USING (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid) WITH CHECK (user_id = '0700c970-2b05-45ad-80d3-3a9d8396ecc7'::uuid);