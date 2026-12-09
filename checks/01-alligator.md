VERDICT: FAIL

1. Timing: FAIL. The first words are on screen before they're said. Speech starts at 0:02.55 (the audio is quiet until then; whisper on the finished file also puts "They" at 2.1 and "Hey" at 4.0), but "They / got / crocodiles." show at 0:00.16 to 0:02.50, about 2.4s early. "Hey" shows at 0:03.80; he says it at about 0:04.20. "you / something." (third "let me tell you something") show at 0:11.60 to 0:11.91; that line starts at about 0:11.80 and "something" is said at about 0:12.36. "he's got" (0:17.28) and "me" (0:17.68) show about 0.1 to 0.3s before the words.
   Fix: shift "They got crocodiles." to start at 0:02.55 (They about 2.55, got about 2.95, crocodiles about 3.10). Start "Hey" at 4.20. Re-time the third "Let me tell you something." from the audio (about 11.80 to 12.6). Re-time 16.4 to 18.0 by ear, then rebuild gator.ass and re-render.
2. Words: FAIL. In gator.fixed.tsv "Let", "me" and "tell" all start at 11.506, so the "Let" and "me" lines in gator.ass have zero length and never show (at 0:11.5 only "tell you something." appears). The video says "That's my fault." while captions/01-alligator.md says "that's my...". The audio and whisper agree on "fault", so the video is right and the captions file is out of date. Other words match the audio.
   Fix: give every word its own start time (no two the same), rebuild, and update captions/01-alligator.md to "Oh god. That's my fault. Wow, he took a bite out of me."
3. Fit: PASS. Title (y about 285, 155 to 925 px wide), captions (y about 1540, widest "crocodiles." 305 to 775 px) and icons (around x 880, y 430) are all inside 1080x1920 with a margin of 60px or more, clear of the TikTok side buttons and the bottom bar.
4. First frame: PASS. Frame 0 shows LazarBeam's facecam (top-left of the game picture) and the title "LazarBeam tests a GTA 6 myth".
5. Nothing copied: PASS. No other channel's captions, logos or watermarks. Only the game's own HUD ("wasted" screen, minimap) and LazarBeam's own facecam, which belongs to the clip.
6. Covering: FAIL. Nothing we added covers the face, title or captions. But the one zoom (about 0:15 to 0:25) crops the whole 16:9 picture, facecam included. From about 0:16.5 to 0:20.5 his face is half off the left edge of the picture, and from 0:15 to 0:24.9 the facecam shrinks to a small sliver. Then from about 0:23.3 to 0:24.9 the game picture is fully black (LazarBeam's own "wasted" fade), so the screen is black apart from a tiny facecam and one caption word.
   Fix: zoom only the gameplay, not the facecam. Cut the facecam out of the source (about 0 to 266 px x 0 to 195 px of the 1080x608 picture) and lay it on top after the zoom at full size, or centre the zoom on the facecam. Ease the zoom out before 0:22.5 so the black "wasted" stretch shows a full-size facecam.
7. People and photos: PASS. The only real person on screen is the creator in his own facecam. footage.md and the plan record the source as LazarBeam's "Testing Everything In GTA 6". No other names or photos.
8. Claims: PASS. "Myth confirmed" is his own in-game test, shown happening on screen. The title says "LazarBeam tests", and the post caption credits "(via LazarBeam on YouTube)".

Rules:
- Rule 1 (face always in frame): FAIL. The face is cut in half 0:16.5 to 0:20.5 (see 6).
- Rule 2 (cuts / start / end): FAIL. The clip opens on 2.5s with no speech (0:00 to 0:02.55) instead of starting on the first word as the plan says. Fix: start the cut about 2.4s later. The end ("myth confirmed!" about 0:25.0 to 0:25.8, clip ends 0:26.0) is fine.
- Rule 3 and rule 9 (pictures, one zoom, text only for quotes): PASS. Gator icon on "alligators" (0:07.1), tick on "myth confirmed" (0:24.9), one zoom, no other added text. Note: the plan put the zoom on the bite (0:10 to 0:14); the video zooms on the death (0:15 to 0:25).
- Rule 4 (nothing covers, text fits): PASS (see 3 and 6).
- Rule 5 (captions match, never early, names): FAIL (see 1 and 2).
- Rule 6 (unconfirmed names/photos): PASS.
- Rule 7 (claims, public record, credit): PASS. Credit is in the post caption.
- Rule 8 (no split screen, no full black screen): FAIL, borderline. 0:23.3 to 0:24.9 is black apart from a small facecam and a caption (see 6). No split screen.
- Rule 10: not used (single-moment clip).
- Rule 11 (swears): PASS. No swears in this clip ("bloody" isn't asterisked; fine).
- Rule 12 (unclear words): PASS. Nothing guessed. The "Oh, I think he's got... oh my" part matches the audio as far as it can be heard.

Also noticed (not a check item): footage.md lists this video's "Allowed to use?" as "Not confirmed". Confirm before posting.
