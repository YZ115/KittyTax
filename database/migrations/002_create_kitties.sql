CREATE TABLE IF NOT EXISTS public.kitties (
    kitty_id bigint generated always AS identity PRIMARY KEY,
    name VARCHAR(64) NOT NULL,
    date_birth DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT true,
    about_me TEXT,
    avatar_url TEXT
);