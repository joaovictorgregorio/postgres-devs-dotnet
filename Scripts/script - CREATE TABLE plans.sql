CREATE TABLE plans
(
  id SERIAL PRIMARY KEY,

  name VARCHAR(160) NOT NULL,
  description VARCHAR(255) NOT NULL,
  slug VARCHAR(160) NOT NULL,

  students INTEGER NOT NULL DEFAULT 50,
  per_transaction_fee NUMERIC(12, 2) NOT NULL DEFAULT 1,
  per_transaction_percent NUMERIC(12, 2) NOT NULL DEFAULT 35,

  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  update_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  default_language VARCHAR(5) NOT NULL DEFAULT 'en-us',
  translations JSONB NULL
)