CREATE TABLE organizations 
(
  id SERIAL PRIMARY KEY,
  owner_id INTEGER NOT NULL,

  name VARCHAR(160) NOT NULL,
  description VARCHAR(255) NOT NULL,
  website_url VARCHAR(1024) NULL,
  slug VARCHAR(160) NOT NULL,

  plan_id INTEGER NOT NULL,

  paths_count INTEGER NOT NULL DEFAULT 0,
  courses_count INTEGER NOT NULL DEFAULT 0,
  students_count INTEGER NOT NULL DEFAULT 0,
  instructors_count INTEGER NOT NULL DEFAULT 0,
  reviews_count INTEGER NOT NULL DEFAULT 0,
  reviews_average DOUBLE PRECISION NOT NULL DEFAULT 0.0,

  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at_utc TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  update_ate_utc TIMESTAMPTZ NOT NULL DEFAULT NOW(),

  default_language VARCHAR(5) NOT NULL DEFAULT 'en-us',
  translations JSONB NULL
)