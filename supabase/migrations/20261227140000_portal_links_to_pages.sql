-- Point stored notification links and database functions at /pages/portal/.
-- Not applied by the directory cleanup. Apply only when Justin asks.
-- Historical migration files are left unchanged.

UPDATE notifications
SET link = regexp_replace(link, '^/portal/', '/pages/portal/')
WHERE link LIKE '/portal/%';

DO $$
DECLARE
  r record;
  def text;
BEGIN
  FOR r IN
    SELECT p.oid
    FROM pg_proc p
    JOIN pg_namespace n ON n.oid = p.pronamespace
    WHERE n.nspname = 'public'
      AND p.prokind = 'f'
      AND pg_get_functiondef(p.oid) LIKE '%/portal/%'
  LOOP
    def := pg_get_functiondef(r.oid);
    def := replace(def, '''/portal/', '''/pages/portal/');
    EXECUTE def;
  END LOOP;
END $$;