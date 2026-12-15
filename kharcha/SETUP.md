# Ship Kharcha
1. Create a Supabase project, run schema.sql in the SQL editor.
2. Put the project URL and publishable (anon) key into SB_URL and SB_KEY in www/index.html. Never use the service_role key.
3. npm install, then: npx cap add android && npx cap add ios && npx cap sync
4. npx cap open android (Android Studio) or npx cap open ios (needs a Mac with Xcode).

## Before store submission
- Test sign up, add, edit, delete, and delete account with two accounts.
- App icon, splash screen, screenshots, privacy policy URL.
- Google Play also wants a web page where people can request account deletion.
- Bundle the Supabase script and fonts locally instead of loading from a CDN.
- Add password reset. Apple may reject thin web wrappers, so consider a native feature such as reminders or Face ID lock.
- Fees: Apple Developer US$99 per year, Google Play US$25 once.

## App icon, splash and Face ID
- Icon and splash artwork is in assets/. Run `npm install`, then `npm run assets` to generate every iOS and Android size, then `npx cap sync`.
- Face ID / fingerprint uses @aparajita/capacitor-biometric-auth (already in package.json). On iOS add NSFaceIDUsageDescription ("Unlock Kharcha") to ios/App/App/Info.plist. The Settings screen shows the option only inside the phone app, and it works together with PIN lock.

## Deploy on Vercel as an installable web app (no App Store)

1. Push the project to GitHub, import it in Vercel, and set **Root Directory** to `www` (no build command, no output directory).
2. Open the Vercel URL in **Safari on your iPhone** -> Share -> **Add to Home Screen**. Always open it from that icon, not from Safari.
3. It then opens full screen with the K icon, your brand-coloured launch screen, no address bar, and works offline after the first visit.
4. After you redeploy, close the app fully and reopen it twice to pick up the update.
5. Keep the Supabase keys to the public anon key only, and keep row-level security on.
