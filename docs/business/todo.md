
Justin McNeal
Mon, Oct 19, 5:21 PM (23 hours ago)
to me

justice legacy foundation thinking

the minimum amount before payout is handled by stripe. Currently stripe goes from stripe -> fidelity.

can the minmum amount be controlled via website?
can a website control auto payments via bank api or somthing?

youtube business currently money goes into an account i  have with dccu, the plan is i want a minmum amount to stay in that account, the rest gets sent to justice mcneal llc.

can you open as many fidelity brokerage accounts as you want. im thinking of using fidelity brokerage as just a high yield saving for my youtube channel

Justice McNeal LLC Exspenses - Twillio, Supabase, GoDaddy
How money routes, subscriptions on stripe -> Fidelity account, Money would have to come our of those accounts.

Thinking of moving cursor subscription to business account because its used for the business

Able to use google/youtube api to pull the amount of money gained every month and/or able to control where a deposit goes. and/or able to be able to split that deposit so 1 goes to 1 bank account to cover exspenses, and another goes to another bank account which is justice mcneal llc

[ ] Increase  personal amount for jmllc for justin to $50
[ ] Change cursor, tiwlio, supabase, godaddy sub to come from bluevibe bank account
[ ] For exspenses possibly connect bluevine via plaid to automate our exspense page. Can be used to know the minimum amount of funded needed to be in bluevine before fidelity payment goes out
[ ] SECURITY (critical, flagged by Supabase advisor Oct 21 2026): `public.family_relation_history` has Row Level Security OFF, so anyone with the public anon key can read/edit/delete every row (family relation audit history).
    - Fix: new migration that runs `ALTER TABLE public.family_relation_history ENABLE ROW LEVEL SECURITY;` plus an admin read policy matching `family_relations` (migration 032), e.g. `CREATE POLICY "admins_select" ON public.family_relation_history FOR SELECT USING ((SELECT role FROM profiles WHERE id = auth.uid()) = 'admin');`
    - No insert/update/delete policies needed: rows are written only by the SECURITY DEFINER trigger `family_relation_history_log()` (migration 034), which bypasses RLS.
    - Only reader is `js/admin/familyApprovals.js` → `loadHistory()`. After applying, verify the History panel still loads for an admin and returns nothing for a non-admin / logged-out user.
