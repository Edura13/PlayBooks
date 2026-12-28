CREATE TABLE departments (
                             id   BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                             name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE teams (
                       id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       department_id BIGINT NOT NULL REFERENCES departments (id),
                       name          VARCHAR(100) NOT NULL,
                       UNIQUE (department_id, name)
);

CREATE TABLE users (
                       id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       team_id       BIGINT REFERENCES teams (id),
                       full_name     VARCHAR(150) NOT NULL,
                       email         VARCHAR(255) NOT NULL,
                       password_hash VARCHAR(100) NOT NULL,
                       role          VARCHAR(20) NOT NULL
                           CHECK (role IN ('SUPER_ADMIN', 'TEAM_LEAD', 'USER')),
                       active        BOOLEAN NOT NULL DEFAULT TRUE,
                       created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
                       CHECK (role = 'SUPER_ADMIN' OR team_id IS NOT NULL)
);

CREATE UNIQUE INDEX users_email_unique ON users (lower(email));