CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS rides (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_id UUID,
  captain_id UUID,
  customer_name TEXT NOT NULL,
  pickup_text TEXT NOT NULL,
  drop_text TEXT NOT NULL,
  pickup_lat DOUBLE PRECISION,
  pickup_lng DOUBLE PRECISION,
  drop_lat DOUBLE PRECISION,
  drop_lng DOUBLE PRECISION,
  vehicle_type TEXT NOT NULL CHECK (vehicle_type IN ('BIKE', 'AUTO', 'CAB')),
  status TEXT NOT NULL DEFAULT 'SEARCHING'
    CHECK (status IN ('SEARCHING', 'ACCEPTED', 'ARRIVING', 'ARRIVED',
                      'IN_PROGRESS', 'COMPLETED', 'CANCELLED', 'EXPIRED')),
  estimated_fare_paise INTEGER CHECK (estimated_fare_paise IS NULL OR estimated_fare_paise >= 0),
  final_fare_paise INTEGER CHECK (final_fare_paise IS NULL OR final_fare_paise >= 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS rides_status_created_idx
  ON rides (status, created_at DESC);

CREATE INDEX IF NOT EXISTS rides_customer_created_idx
  ON rides (customer_id, created_at DESC);

CREATE INDEX IF NOT EXISTS rides_captain_created_idx
  ON rides (captain_id, created_at DESC);
