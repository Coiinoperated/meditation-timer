# Meditation timer

A personal meditation timer with a 108-bead mala, 10 practices (Yogic Kriya, Mantra, Chakra, Metta, Body release, Nadi Shuddhi, Sankalpa Intention, Aum chanting, Breath, Open sitting), interactive visual bell carousel, synthesized bells & ambient soundscapes, 6 chanting styles, and offline PWA support.

One static HTML file, no build step. Practices, sittings, and added recordings stay private in your browser by default.

## Phone, Headphones & Apple Watch

- **iPhone (Safari):** Open the page → tap **Share** → **Add to Home Screen**. Works 100% offline.
- **AirPods & Apple Watch:** Uses the Media Session API so you can Pause/Resume, skip to the next phase, and turn the Apple Watch Digital Crown for volume via **Now Playing** while your iPhone is locked.
- **Share with friends:** Share the site link so each friend gets their own private journal, or tap **Share practice** under any practice to text a link that imports your exact setup.

## Optional Cross-Device Sync (Supabase Free Tier)

1. Create a free project at [supabase.com](https://supabase.com).
2. Run [`supabase-schema.sql`](supabase-schema.sql) in **SQL Editor**.
3. Copy your **Project URL** and **Anon / Publishable Key** into `SYNC_DEFAULTS` in `index.html` (or enter them directly under **Journal → Cross-device sync**).
4. Sign in with your email + 6-digit code on any phone or computer to merge and sync your practices and sittings automatically.
