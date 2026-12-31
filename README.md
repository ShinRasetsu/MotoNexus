# MotoNexus

MotoNexus is a browser-based fleet maintenance log for authenticated Google users.

## Setup

1. Create a Supabase project.
2. Run `supabase/schema.sql` in the Supabase SQL editor.
3. Enable Google authentication in Supabase and add this app URL to the allowed redirect URLs.
4. Copy `config.example.js` to `config.js`.
5. Set `supabaseUrl` and `supabaseKey` in `config.js` using the project's public Supabase values.
6. Serve the project over HTTP or HTTPS, for example:

   ```bash
   python3 -m http.server 8080
   ```

Only the public Supabase anon/publishable key belongs in `config.js`. Never place the service-role key in this browser app.
