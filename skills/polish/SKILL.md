---
name: polish
description: The universal "reads well on a phone" bar for EVERY video in every style and topic: readable text, no clutter, not murky, a clear subject. It does NOT fix a visual look. The look (backdrop, blur, colours, framing) comes from the style or is chosen per topic. Read it before building any scene and again before saying a video is done.
---

# Polish (v1.5)

A style file says what a channel looks like. This skill only says what **any** video must be before it ships, whatever it looks like. It exists because a render can follow every style number and still be hard to watch: tiny HUD text, a dark muddy scene, a frame where you cannot tell what you are looking at.

**This skill is not a look.** It never requires a blurred background, a centred object, a studio backdrop, a colour count, big numbers or escalation. Those are choices that belong to a style or a look and change from topic to topic. Checked by `skills/qa-critic/scripts/polish.mjs` (qa.mjs runs it automatically).

## 0. Choose the look for THIS video (before any code)
1. If the user named a style (`skills/<name>`, `styles/<STYLE>_STYLE.md`), the style decides the look. A style can have several looks (studio, real environment, map, diagram): pick the one that fits each beat of this topic.
2. If there is no style, decide what the topic needs to be understood (an object, a place, a map, a diagram, people, a timeline). `presets/LOOKS.md` has ready-made looks as **options**; use one if it fits, mix in ideas, or describe your own. Write one line in `renders/<project>/STATUS.md`: `LOOK: <name or short description>`.
3. A reference video the user gives is **inspiration**: take the ideas that fit (what makes it clear and watchable), not its exact backdrop, colours or framing, unless the user asks to copy it.
4. Phone test, always: the picture is judged at 1/3 size, on a phone, with the sound off.

## 1. Universal rules (every video, enforced)
**Text** (`polish.mjs`, needs `--page`):
- Nothing under **40 px tall** at 1080 wide (aim for 48+). No fine print, tiny gauges, HUD panels or data tables. If it is worth saying it is worth being readable; if not, delete it.
- At most **3 text pieces** on screen at once. Text covers at most 22% of the frame.
- Keep text out of the app zones: top 6%, bottom 12%, outer 6% at the sides. Captions sit where the style says.
- Put every label in HTML/SVG (`overlays.js`), never inside a WebGL canvas, so the checker can read it.
- Labels are 1-3 words; the caption carries the sentence. Big numbers, when the script has them, use `ov.stat(...)`.

**Picture** (`polish.mjs`, from the MP4):
- **Not murky:** no stretch of 1 s or more under 14% brightness. A deliberate dark moment goes in `window.DARK_OK = [[start, end]]`.
- **Not flat:** most of the video must have real contrast. The subject must separate from what is behind it, by brightness, colour, light or focus (any of these, whichever suits the look).

## 2. Universal guidance (every video, judged by eye)
- **A clear subject in every shot:** a viewer knows within a second what to look at. How you get there is the look's choice: focus, light, colour, size, framing or motion.
- **Frame 0 is the thumbnail:** it must read instantly. Centred-and-whole is one way, not the only way.
- **Clutter:** if two things compete for attention and only one is in the sentence, quiet or remove the other.
- **Light and materials (3D):** no unlit flat shapes or default materials unless the style is deliberately flat/low-poly/pixel. Use lights and an environment map so surfaces read as real.
- **Motion:** eased camera moves, never linear; something new on screen roughly every second; cuts on words or impacts, never mid-word.
- **Effects** come from something that just happened (debris, dust, light), not decoration.

## 3. Composition checks that depend on the look
`polish.mjs` also measures two composition traits. They print **INFO** (advisory) by default and only **FAIL** when the look sets `"strictHero": true` in `presets/LOOKS.json` (or you pass `--strict-hero`):
- **Hook frame centred:** one subject in the middle of frame 0, not cut by the sides.
- **Hero stands out by focus:** the centre is sharper than the borders (soft/blurred background).
These are right for a single-object studio look and wrong for wide shots, maps, collages, diagrams or full scenes. Read the INFO lines and decide.
`--look NAME` additionally grades colour/focus numbers against that look's measured bands, if it has any.

## 4. Self-review loop (mandatory)
1. Render 8 stills (`--stills`) and look at each **at phone size** (~300 px wide). Can I tell what to look at? Can I read every word? Is it bright enough? Fix before rendering video.
2. After rendering: `node skills/qa-critic/scripts/qa.mjs <mp4> --page <scene.html> --style ... --refs ...` (includes polish). Add `polish.mjs ... --look <NAME>` only if you used a look with measured bands.
3. Fix in this order: text size/clutter -> murky/flat -> anything the look requires. Re-render only the broken part (`--from/--to`). Max 3 rounds, then tell the user what still fails.
4. Add one line per real problem to the style file's Lessons (or `renders/LESSONS.md` when there is no style file).

## 5. What polish cannot see (say it honestly)
It measures text size/clutter/safe zones, brightness and contrast, and (advisory or per look) framing and focus. It cannot judge taste, whether the look suits the topic, anatomy, realism, or text drawn inside a canvas. The eye check on `compare.jpg` and the phone-size contact sheet stay mandatory.
