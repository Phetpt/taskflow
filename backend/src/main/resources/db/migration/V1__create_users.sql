CREATE TABLE users (
    id UUID PRIMARY KEY,
    email VARCHAR(254) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    display_name VARCHAR(80) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    version BIGINT NOT NULL DEFAULT 0,

    CONSTRAINT ck_users_email
        CHECK (email = lower(btrim(email)) AND email <> ''),

    CONSTRAINT ck_users_name
        CHECK (btrim(display_name) <> ''),

    CONSTRAINT ck_users_hash
        CHECK (btrim(password_hash) <> ''),

    CONSTRAINT ck_users_version
        CHECK (version >= 0)
);