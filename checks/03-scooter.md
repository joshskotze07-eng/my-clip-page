VERDICT: FAIL

1. Timing: FAIL. Several captions appear before the word, judged against the finished file's audio and whisper on the finished file:
   - "Yeah," at 0:40.05; it's said at about 0:41.05 (the audio is silent 0:39.2 to 0:41.0). About 1.0s early.
   - "Sorry," at 0:37.40; said at about 0:38.0 (silent 0:36.7 to 0:38.0). About 0.6s early. The phone icon also pops at 0:37.4.
   - "Hey, hey, hey, hey," at 0:45.18; said from about 0:45.55. "I'm / doom / scrolling" at 0:46.02 / 0:46.31 / 0:46.71; whisper puts them at 0:46.48 / 0:46.68 / 0:47.02.
   - "I'm alive!" at 0:21.25 (said about 0:21.55). "Yes, I'm doing it!" at 0:22.67 (about 0:22.95). "No way" at 0:23.86 (about 0:24.1). "Holy crap," at 0:25.91 (about 0:26.25). "Yeah, no" at 0:28.71 (about 0:29.0). Each is 0.25 to 0.35s early.
   - "weird" at 0:08.36 (speech starts about 0:08.55).
   Fix: re-time 0:08, 0:20 to 0:30, 0:37 to 0:39 and 0:40 to 0:47.7 from the audio (no word before its start), then rebuild scooter.ass and re-render.
2. Words: FAIL. Words that share a start time in scooter.fixed.tsv make zero-length lines in scooter.ass that never show: "There's so many" (0:08.36, only "weird animals..." appears), "Let's" (0:16.79), "Yes," (0:22.67), "Holy" (0:25.91) and the first "Hey," (0:45.18). "I like" is one caption, but "I" is uncertain: whisper hears only "Yeah, like arse". The in-game phone post on screen reads "yeah I like ASS", so the word and spelling "a*s" are acceptable. "doom scrolling here" matches the plan and YouTube's transcript (whisper hears "doing scrolling in", unclear). Everything else matches.
   Fix: give each word its own start time so every word shows, and check "I like" by ear.
3. Fit: PASS. Title "LazarBeam tests a GTA 6 myth", captions (widest "Instagram" / "scrolling") and icons are all inside the frame with a margin of 60px or more.
4. First frame: PASS. Frame 0 shows LazarBeam's facecam and the title.
5. Nothing copied: FAIL, borderline. A red arrow from LazarBeam's own edit (an overlay he added, not part of the game) sits in the picture at about 0:06.3 to 0:08.2. No other channel's captions, logos or watermarks. The in-game phone and HUD are part of the game.
   Fix: crop or mask the arrow, or confirm it's acceptable to keep the creator's own edit graphics.
6. Covering: FAIL. Nothing we added covers the face, title or captions, but the zoom (about 0:20 to 0:28) crops the facecam, so his face is half off the left edge (frame 0:22.5: half a face).
   Fix: zoom only the gameplay and lay the facecam on top at full size, or centre the zoom on the facecam.
7. People and photos: PASS. The only real person is the creator in his facecam (source in footage.md and the plan). The people in the phone posts (0:32 to 0:47) are in-game social-media posts on his in-game phone, not real people we name or show as real.
8. Claims: FAIL. The post caption says as a fact that he "drove a mobility scooter off the tallest mountain in GTA 6". That's his description ("Can you jump off the tallest mountain in the game..."), and nothing in the files confirms it's the tallest mountain.
   Fix: write it as his view, e.g. "LazarBeam drove a mobility scooter off what he says is the tallest mountain in GTA 6 💀 (via LazarBeam on YouTube)", or confirm it from a public source and say which.

Rules:
- Rule 1 (face always in frame): FAIL. No facecam at about 0:08.3 to 0:10.8 (LazarBeam's own edit cuts to a close-up without it), and the face is half cropped 0:20 to 0:28 by the zoom. Fix: overlay a facecam in 0:08.3 to 0:10.8 and fix the zoom (see 6).
- Rule 2 (cuts / start / end): FAIL. Gaps of more than 1s with no speech are left in: about 0:06.95 to 0:08.5, 0:36.7 to 0:38.0, 0:39.2 to 0:41.0 and 0:44.1 to 0:45.5. Cut those that aren't needed for the action. The start (on "This") is fine. The end: "here." starts at 0:47.66 and the clip ends at 0:47.8 with a 0.25s audio fade, so the last word may be clipped. Extend the end by about 0.4s.
- Rule 3 and rule 9 (pictures, one zoom, text only for quotes): PASS. Scooter icon on "mobility scooter", phone icon around "I'm on TikTok" (early: see 1), one zoom.
- Rule 4 (nothing covers, text fits): FAIL (see 6).
- Rule 5 (captions match, never early): FAIL (see 1 and 2).
- Rule 6: PASS.
- Rule 7 (claims as speaker's view, credit): FAIL (see 8). Credit is present.
- Rule 8 (no split screen, no black screen): PASS.
- Rule 10: not used.
- Rule 11 (swears): PASS. "a*s" keeps the audio and is asterisked.
- Rule 12: PASS. Nothing marked unclear. "I like" is uncertain (see 2).

Also noticed (not a check item): footage.md lists this video's "Allowed to use?" as "Not confirmed".
