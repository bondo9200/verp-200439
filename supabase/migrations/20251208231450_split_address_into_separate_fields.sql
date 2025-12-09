/*
  # Split address into separate fields

  1. Changes
    - Drop `anschrift` column
    - Add `strasse` column for street name
    - Add `hausnummer` column for house number
    - Add `plz` column for postal code
    - Add `ort` column for city
  
  2. Notes
    - Each address component now has its own dedicated field
    - Allows for better data structure and validation
*/

DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'anschrift'
  ) THEN
    ALTER TABLE contact_submissions DROP COLUMN anschrift;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'strasse'
  ) THEN
    ALTER TABLE contact_submissions ADD COLUMN strasse text NOT NULL DEFAULT '';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'hausnummer'
  ) THEN
    ALTER TABLE contact_submissions ADD COLUMN hausnummer text NOT NULL DEFAULT '';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'plz'
  ) THEN
    ALTER TABLE contact_submissions ADD COLUMN plz text NOT NULL DEFAULT '';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'ort'
  ) THEN
    ALTER TABLE contact_submissions ADD COLUMN ort text NOT NULL DEFAULT '';
  END IF;
END $$;