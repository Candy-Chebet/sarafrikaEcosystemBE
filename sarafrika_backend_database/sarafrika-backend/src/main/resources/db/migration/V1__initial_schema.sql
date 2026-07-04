CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE app_user (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  full_name VARCHAR(160) NOT NULL,
  email VARCHAR(180) UNIQUE NOT NULL,
  role VARCHAR(40) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE product_app (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  slug VARCHAR(80) UNIQUE NOT NULL,
  name VARCHAR(120) NOT NULL,
  category VARCHAR(80) NOT NULL,
  status VARCHAR(40) NOT NULL DEFAULT 'ACTIVE',
  summary TEXT NOT NULL,
  accent_color VARCHAR(20),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE course (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title VARCHAR(180) NOT NULL,
  category VARCHAR(100) NOT NULL,
  difficulty VARCHAR(40),
  provider VARCHAR(160),
  product_slug VARCHAR(80) REFERENCES product_app(slug),
  published BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE skill_wallet (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES app_user(id),
  wallet_number VARCHAR(80) UNIQUE NOT NULL,
  employability_score INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE certificate (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES app_user(id),
  course_id UUID REFERENCES course(id),
  certificate_number VARCHAR(100) UNIQUE NOT NULL,
  title VARCHAR(180) NOT NULL,
  issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  verification_status VARCHAR(40) NOT NULL DEFAULT 'VERIFIED'
);

CREATE TABLE marketplace_listing (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  listing_type VARCHAR(40) NOT NULL,
  title VARCHAR(180) NOT NULL,
  seller_name VARCHAR(160) NOT NULL,
  price_amount NUMERIC(12,2),
  currency VARCHAR(10) DEFAULT 'KES',
  category VARCHAR(100),
  published BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE event_item (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title VARCHAR(180) NOT NULL,
  venue VARCHAR(180),
  city VARCHAR(100),
  starts_at TIMESTAMPTZ NOT NULL,
  ticket_price NUMERIC(12,2),
  currency VARCHAR(10) DEFAULT 'KES',
  organizer VARCHAR(160),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE camp_program (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title VARCHAR(180) NOT NULL,
  age_group VARCHAR(80),
  location VARCHAR(180),
  starts_on DATE,
  ends_on DATE,
  fee_amount NUMERIC(12,2),
  currency VARCHAR(10) DEFAULT 'KES',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE community_group (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(160) NOT NULL,
  topic VARCHAR(120),
  member_count INTEGER NOT NULL DEFAULT 0,
  visibility VARCHAR(40) NOT NULL DEFAULT 'PUBLIC',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO product_app (slug, name, category, summary, accent_color) VALUES
('elimika','Elimika','Learning','Learning Platform, Skills Wallet, Certification, AI Tutor, Instructor Hub and Student Portal.','#0F766E'),
('shop','Shop','Marketplace','Marketplace for instruments, equipment, learning materials and school essentials.','#F97316'),
('eneza','Eneza','Talent Marketplace','Talent marketplace connecting artists, instructors, schools and opportunities.','#2563EB'),
('myuzinc','Myuzinc','Entertainment','Entertainment hub for music, videos, podcasts and live experiences.','#7C3AED'),
('events','Events','Ticketing','Ticketing and event management for concerts, festivals, conferences and competitions.','#D4A017'),
('camp-sarafrika','Camp Sarafrika','Camps','Camps for music, arts, technology, leadership, sports and personal growth.','#22C55E'),
('sarafrika-connect','Sarafrika Connect','Community','Future community and collaboration platform.','#475569');
