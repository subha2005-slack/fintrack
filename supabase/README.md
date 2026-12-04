# FinTrack Supabase backend

Project: `upkbnljdpcyfmoaqajfv` (South Asia, Mumbai). The browser app uses its publishable key only. Never place a secret or service role key in the frontend.

`schema.sql` defines the cloud data model: authenticated users own their expense and income rows through row level security, and invoice files go into a private bucket under a path prefixed by the Supabase user ID.

FinTrack uses Supabase email and password sign in. The project Site URL and allowed redirect URL point to `https://fintrack.suregazelle32.chatgpt.site/`. Existing device-only records remain in IndexedDB. After signing in, users can select **Import previous browser data**, supply their previous local username and password, and copy those entries into their Supabase account. Import leaves the local originals intact and can be retried after a partial failure.
