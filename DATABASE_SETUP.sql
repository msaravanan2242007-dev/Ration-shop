-- ============================================================
-- RationSuite — complete database setup (idempotent)
-- Paste this whole file into Supabase SQL Editor and click Run.
-- Safe to run multiple times; it creates anything missing.
-- ============================================================

CREATE OR REPLACE FUNCTION public.update_ration_shop_updated_at()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

-- ============================================================
-- FAMILY CARDS
-- ============================================================

CREATE TABLE IF NOT EXISTS public.family_cards (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  card_number text NOT NULL UNIQUE,
  card_type text NOT NULL CHECK (card_type IN ('White','Green','Yellow','Priority')),
  head_name text NOT NULL,
  aadhaar text NOT NULL,
  mobile text NOT NULL,
  address text NOT NULL,
  members integer NOT NULL DEFAULT 1 CHECK (members > 0),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

DROP TRIGGER IF EXISTS family_cards_updated_at ON public.family_cards;
CREATE TRIGGER family_cards_updated_at BEFORE UPDATE ON public.family_cards
FOR EACH ROW EXECUTE FUNCTION public.update_ration_shop_updated_at();

ALTER TABLE public.family_cards ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.family_cards TO authenticated;
DROP POLICY IF EXISTS "Authenticated users manage family cards" ON public.family_cards;
CREATE POLICY "Authenticated users manage family cards" ON public.family_cards
FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- ============================================================
-- STOCKS
-- ============================================================

CREATE TABLE IF NOT EXISTS public.stocks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  item text NOT NULL,
  quantity numeric(12,2) NOT NULL DEFAULT 0 CHECK (quantity >= 0),
  unit text NOT NULL,
  price numeric(12,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
  supplier text NOT NULL,
  expiry date,
  threshold numeric(12,2) NOT NULL DEFAULT 0 CHECK (threshold >= 0),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_stocks_item ON public.stocks(item);

DROP TRIGGER IF EXISTS stocks_updated_at ON public.stocks;
CREATE TRIGGER stocks_updated_at BEFORE UPDATE ON public.stocks
FOR EACH ROW EXECUTE FUNCTION public.update_ration_shop_updated_at();

ALTER TABLE public.stocks ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.stocks TO authenticated;
DROP POLICY IF EXISTS "Authenticated users manage stocks" ON public.stocks;
CREATE POLICY "Authenticated users manage stocks" ON public.stocks
FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- ============================================================
-- EMPLOYEES
-- ============================================================

CREATE TABLE IF NOT EXISTS public.employees (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  designation text NOT NULL,
  mobile text NOT NULL,
  salary numeric(12,2) NOT NULL DEFAULT 0 CHECK (salary >= 0),
  attendance numeric(5,2) NOT NULL DEFAULT 0 CHECK (attendance >= 0 AND attendance <= 100),
  performance numeric(5,2) NOT NULL DEFAULT 0 CHECK (performance >= 0 AND performance <= 100),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

DROP TRIGGER IF EXISTS employees_updated_at ON public.employees;
CREATE TRIGGER employees_updated_at BEFORE UPDATE ON public.employees
FOR EACH ROW EXECUTE FUNCTION public.update_ration_shop_updated_at();

ALTER TABLE public.employees ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.employees TO authenticated;
DROP POLICY IF EXISTS "Authenticated users manage employees" ON public.employees;
CREATE POLICY "Authenticated users manage employees" ON public.employees
FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- ============================================================
-- DISTRIBUTIONS
-- ============================================================

CREATE TABLE IF NOT EXISTS public.distributions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  receipt_no text NOT NULL UNIQUE,
  beneficiary text NOT NULL,
  card_number text NOT NULL REFERENCES public.family_cards(card_number) ON UPDATE CASCADE ON DELETE RESTRICT,
  items text NOT NULL,
  quantity numeric(12,2) NOT NULL DEFAULT 0 CHECK (quantity >= 0),
  employee text NOT NULL,
  distribution_date date NOT NULL DEFAULT current_date,
  status text NOT NULL DEFAULT 'Pending' CHECK (status IN ('Issued','Pending','Cancelled')),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_distributions_card_number ON public.distributions(card_number);
CREATE INDEX IF NOT EXISTS idx_distributions_date ON public.distributions(distribution_date);

ALTER TABLE public.distributions ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.distributions TO authenticated;
DROP POLICY IF EXISTS "Authenticated users manage distributions" ON public.distributions;
CREATE POLICY "Authenticated users manage distributions" ON public.distributions
FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- ============================================================
-- NOTIFICATIONS
-- ============================================================

CREATE TABLE IF NOT EXISTS public.notifications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  message text NOT NULL,
  type text NOT NULL CHECK (type IN ('Stock','Distribution','System')),
  status text NOT NULL DEFAULT 'Unread' CHECK (status IN ('Unread','Read')),
  notification_date date NOT NULL DEFAULT current_date,
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.notifications TO authenticated;
DROP POLICY IF EXISTS "Authenticated users manage notifications" ON public.notifications;
CREATE POLICY "Authenticated users manage notifications" ON public.notifications
FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- ============================================================
-- USER MANAGEMENT (User Management page)
-- ============================================================

CREATE TABLE IF NOT EXISTS public.user_management (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text NOT NULL UNIQUE,
  mobile text NOT NULL DEFAULT '',
  role text NOT NULL CHECK (role IN ('Admin','Employee','Beneficiary')),
  address text NOT NULL DEFAULT '',
  status text NOT NULL DEFAULT 'Active' CHECK (status IN ('Active','Inactive')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_user_management_email ON public.user_management(email);
CREATE INDEX IF NOT EXISTS idx_user_management_role ON public.user_management(role);

DROP TRIGGER IF EXISTS user_management_updated_at ON public.user_management;
CREATE TRIGGER user_management_updated_at BEFORE UPDATE ON public.user_management
FOR EACH ROW EXECUTE FUNCTION public.update_ration_shop_updated_at();

ALTER TABLE public.user_management ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.user_management TO authenticated;
DROP POLICY IF EXISTS "Authenticated users manage user management" ON public.user_management;
CREATE POLICY "Authenticated users manage user management" ON public.user_management
FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- ============================================================
-- SHOP SETTINGS (singleton row)
-- ============================================================

CREATE TABLE IF NOT EXISTS public.shop_settings (
  id integer PRIMARY KEY DEFAULT 1 CHECK (id = 1),
  shop_name text NOT NULL DEFAULT 'Ration Shop No. 1428',
  license_number text NOT NULL DEFAULT '',
  address text NOT NULL DEFAULT '',
  language text NOT NULL DEFAULT 'English',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO public.shop_settings (id) VALUES (1) ON CONFLICT (id) DO NOTHING;

-- If an older version of this table exists with a uuid id, recreate it correctly.
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'shop_settings'
      AND column_name = 'id'
      AND data_type <> 'integer'
  ) THEN
    DROP TABLE public.shop_settings CASCADE;
    EXECUTE $ddl$
      CREATE TABLE public.shop_settings (
        id integer PRIMARY KEY DEFAULT 1 CHECK (id = 1),
        shop_name text NOT NULL DEFAULT 'Ration Shop No. 1428',
        license_number text NOT NULL DEFAULT '',
        address text NOT NULL DEFAULT '',
        language text NOT NULL DEFAULT 'English',
        created_at timestamptz NOT NULL DEFAULT now(),
        updated_at timestamptz NOT NULL DEFAULT now()
      )
    $ddl$;
    INSERT INTO public.shop_settings (id) VALUES (1);
  END IF;
END $$;

DROP TRIGGER IF EXISTS shop_settings_updated_at ON public.shop_settings;
CREATE TRIGGER shop_settings_updated_at BEFORE UPDATE ON public.shop_settings
FOR EACH ROW EXECUTE FUNCTION public.update_ration_shop_updated_at();

ALTER TABLE public.shop_settings ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.shop_settings TO authenticated;
DROP POLICY IF EXISTS "Authenticated users manage shop settings" ON public.shop_settings;
CREATE POLICY "Authenticated users manage shop settings" ON public.shop_settings
FOR ALL TO authenticated USING (true) WITH CHECK (true);
