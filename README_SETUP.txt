SAMYUKTHA PV — SUPABASE-CONNECTED PORTFOLIO
Deep Burgundy theme

WHAT THIS UPDATE DOES
- Public portfolio reads certificates and activities from Supabase.
- Owner admin login can add, edit, and delete database entries.
- Upload certificate files and activity photos to Supabase Storage.
- Upload/replace/remove profile photo and resume online.
- Existing certificates and activities can be seeded into the database.

IMPORTANT SECURITY NOTES
- The Supabase publishable key (or legacy anon key) is intended for browser use.
- NEVER place a service_role or secret key in config.js or in the website.
- Keep RLS enabled on public.portfolio_items.
- Only upload documents/files you are comfortable making public.
- The profile photo, certificate files, activity photos, and resume are public in this setup.

SETUP
1. Extract this ZIP into a folder.
2. Open config.js in Notepad or another text editor.
3. Replace PASTE_YOUR_SUPABASE_PUBLISHABLE_KEY_HERE with the publishable key you copied.
   Keep the surrounding single quotes. Do not paste the key into a public chat.
   Project URL is already filled in from your Supabase project.
4. Save config.js.
5. In Supabase SQL Editor, run seed_existing_content.sql to load the certificates and activities already shown on your portfolio. It is safe to run again; matching titles are skipped.
6. In Supabase Storage, create a bucket named portfolio-files and mark it PUBLIC if you have not already.
7. If storage policies are not already installed, run storage_policies.sql. This script drops/recreates only the four policy names shown in it and limits uploads/updates/deletes to your owner UUID.
8. Confirm public.portfolio_items exists, RLS is enabled, public SELECT policy exists, and owner-only INSERT/UPDATE/DELETE policy is set for your owner UUID.

DEPLOY TO YOUR EXISTING NETLIFY SITE
1. Open Netlify and select your existing portfolio site.
2. Open Deploys.
3. Find the manual deploy / drag-and-drop area.
4. Drag the extracted folder (the folder containing index.html and config.js) into the deploy area.
5. Wait for deploy to finish, then refresh your existing netlify.app URL.

ADMIN USE
1. Open your live portfolio and go to the Admin section.
2. Sign in using the email/password created in Supabase Authentication > Users.
3. Add/edit certificates or activities; upload profile photo or resume.
4. Sign out when finished.

TROUBLESHOOTING
- If content does not load, open Supabase Table Editor and confirm portfolio_items has rows and its public SELECT policy exists.
- If sign-in fails, check the email/password and whether email confirmation is required.
- If file upload fails, confirm portfolio-files is PUBLIC and storage_policies.sql was run successfully.
- If you see CORS/connection issues, confirm the URL and publishable key in config.js are correct.
- If your Netlify site still shows the old version, redeploy the extracted updated folder to the existing site's Deploys page and hard-refresh the browser.
