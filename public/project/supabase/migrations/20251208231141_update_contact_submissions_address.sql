/*
  # Update contact submissions address fields

  1. Changes
    - Drop separate `adresse` and `hausnummer` columns
    - Add single `anschrift` column for complete address
  
  2. Notes
    - Using a single text field for complete address is more practical
    - Allows users to enter their full address in one field
*/

DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'adresse'
  ) THEN
    ALTER TABLE contact_submissions DROP COLUMN adresse;
  END IF;

  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'hausnummer'
  ) THEN
    ALTER TABLE contact_submissions DROP COLUMN hausnummer;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'contact_submissions' AND column_name = 'anschrift'
  ) THEN
    ALTER TABLE contact_submissions ADD COLUMN anschrift text NOT NULL DEFAULT '';
  END IF;
END $$;