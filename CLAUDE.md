# Iconic Fitness website — Claude Code project guide

Build and maintain a premium, responsive website for **Iconic Fitness — Luxury Gym & Fitness Centre, Suratgarh, Rajasthan**.

## Brand and content rules
- Brand palette: near-black / charcoal, energetic red, restrained navy accents, white text.
- Keep the real supplied Iconic Fitness logo in `assets/images/iconic-fitness-logo.jpg`.
- Gym contact: **+91 81122 12445**. WhatsApp link: `https://wa.me/918112212445`.
- Instagram: `https://www.instagram.com/iconicfitness_suratgarh/`.
- Location text: **Suratgarh, Rajasthan — 335804**.
- The business listing describes a **5000+ sq. ft.** fitness centre.
- Never invent membership prices. Use **“Contact Us for Membership”** and tell visitors to contact the gym for current plans and fees.
- Do not invent trainer names, opening hours, certifications, or services that are not in the supplied assets/details.

## Existing project structure
- `index.html` — all page sections and metadata.
- `styles.css` — responsive styling, 3D-inspired UI, motion, mobile nav.
- `script.js` — menu, scroll progress, reveal animations, video visibility and subtle 3D tilt.
- `assets/videos/` — the four selected unique 3D videos.
- `assets/images/` — original logo and supplied real gym photos.
- `assets/posters/` — video poster frames.

## The four approved videos
1. `assets/videos/hero-gym-showreel-3d.mp4` — cinematic hero / overall gym showreel.
2. `assets/videos/strength-zone-3d.mp4` — strength training visual.
3. `assets/videos/cardio-zone-3d.mp4` — cardio zone visual.
4. `assets/videos/studio-reveal-3d.mp4` — fitness studio visual.

The extra file `Create_luxury_gym_3D_commercial_e09b4284_1080p.mp4` was identified as the duplicate of its `-clean` version and is intentionally **not** in the website bundle. Use the clean version included in the project.

## Implementation guidance
- This is a no-build static HTML/CSS/JS site. Do not add a mandatory backend, login, paid API, or paid hosting requirement.
- Preserve mobile performance: keep the hero clip muted and inline, use `preload="metadata"` for below-the-fold videos, and lazy-load gallery images.
- Preserve 16:9 videos with `object-fit: cover` and use poster images for loading/fallback.
- All membership CTAs should open WhatsApp with an enquiry message; there is no online price checkout.
- Keep keyboard navigation, descriptive image alt text, responsive layouts and reduced-motion support.
- If adding a dependency, explain why and retain a graceful fallback for offline/static use.

## Local preview
From this folder run:

```bash
python -m http.server 5500
```

Then open `http://localhost:5500`.

## Good first task for Claude Code
“Read CLAUDE.md and inspect the existing website. Keep the four supplied videos and all real gym photos. Improve visual polish and responsiveness without changing the approved gym facts, membership CTA, logo, or contact details. Do not replace the supplied videos with stock footage.”
