# FinTrack Supabase backend

Project: `upkbnljdpcyfmoaqajfv` (South Asia, Mumbai). The browser app uses its publishable key only. Never place a secret or service role key in the frontend.

`schema.sql` defines the cloud data model: authenticated users own their expense and income rows through row level security, and invoice files go into a private bucket under a path prefixed by the Supabase user ID.
