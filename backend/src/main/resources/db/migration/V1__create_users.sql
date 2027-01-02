CREATE TABLE users (
    id UUID PRIMARY KEY,
    email CHARACTER VARYING(254) NOT NULL UNIQUE,
    password_hash CHARACTER VARYING(255) NOT NULL,
    display_name CHARACTER VARYING(80) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    version BIGINT NOT NULL DEFAULT 0,

    CONSTRAINT ck_users_email
        CHECK (
            email = lower(btrim(email))
            AND char_length(email) > 0
        ),

    CONSTRAINT ck_users_name
        CHECK (char_length(btrim(display_name)) > 0),

    CONSTRAINT ck_users_hash
        CHECK (char_length(btrim(password_hash)) > 0),

    CONSTRAINT ck_users_version
        CHECK (version >= 0)
);
