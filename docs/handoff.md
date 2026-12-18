# HANDOFF: Private Two-Person Android App ("couples app")

Written: 2026-12-16. Read this whole file before replying to the user. It is the full context of a long planning conversation, so you do not need to ask the user to repeat anything that is here.

Legend used below:
- [USER] = stated directly by the user.
- [VERIFIED] = found by web research (source URL given). Prices and limits change, so re-check before relying on them.
- [PROPOSED] = a suggestion by the previous AI. Not agreed, not challenged yet. Treat it as a hypothesis.
- [UNVERIFIED] = not researched, or sources conflicted.
- [DONE-BY-INSTRUCTION] = instructions were given, but the user has not confirmed doing them.

---

## 0. How you (the next AI) must work with this user

The user asked for a collaborator, not an all-yes machine. Concretely:

- We brainstorm, reason logically, and decide together. Either side can propose; either side can be wrong. The user's ideas are not automatically right because they are the user's. Your ideas are not automatically right because you are the "expert".
- Push back with reasons when you disagree. Say plainly when something will not work, costs money, or is a bad trade-off. If the user pushes back with a good argument, change your mind and say so. If their argument is weak, hold your position politely and explain.
- Label what you are sure of versus guessing. Do not invent library versions, prices or limits. Search and cite.
- The user is a beginner at Kotlin and Android. Explain each new concept the first time it appears, in plain language, then move on. Do not dump five steps of code at once. Go one checkpoint at a time and wait for the user to confirm it worked.
- Communication preferences the user has stated: concise output, plain-language explanations, short two-bullet breakdowns where it fits, natural-sounding writing (avoid stock AI phrasing), and iterative refinement where the user corrects you directly. Take corrections without defensiveness, but do not simply agree to be agreeable.
- HARD CONSTRAINT [USER]: the whole project must cost zero. Free assets, free tools, free software. If something seems to need money, say so immediately and search for a free alternative before proposing it. The user said (paraphrased): even if there is no free option, use your full capacity to search the internet to find a way. The user describes themselves as a "poor kid with a dream", so do not suggest paid plans, credit-card-gated trials or paid app-store fees as a default path.
- Whenever the user shares a picture or file, look at it. The previous AI once got a message that referred to "the picture" before any picture was attached, and had to ask for it again.

---

## 1. The project in the user's own words (original request, preserved)

> i am trying to create an android app, specifically for me only and my girlfriend.
>
> so it is like the common social media app but in this case my only contact is her.
>
> i want it to run in the background and will layer on top of other app and screens a walking sprite, chibi, or any 3d asset as long as it is free.
>
> it will have an automated message feature like when i set in my account to let her drink a water at 3pm it will send the message to her (to let this happen even offline i want it to connect online, example i set the message online, she is offline and become online at 2 she will still receive the automated message/notification even if shes offline in 3pm because the data already gathered it the moment she became online at 2pm)
>
> the unique thing is we can only partner our device and gmail to each other.
>
> the main feature is i can send her message, pics, vids, gif, and emotes
>
> the walking sprite will occasionally send a automated picture of me or her time to time. its like cute pics
>
> for more context refer to the picture
>
> i want to do this as free as possible i am just a poor kid with a dream.
>
> so i want you to guide me in my journey but research(DEEP RESEARCH) the internet first if i can do this for free

### 1.1 Requirements extracted from that request

| # | Requirement | Notes |
|---|---|---|
| R1 | Android app for exactly two people (user + girlfriend) | Her only contact is him and vice versa. |
| R2 | Chat: text, pictures, videos, GIFs, emotes | "Main feature". |
| R3 | Runs in background; draws a walking chibi/sprite (or free 3D asset) on top of other apps and screens | Needs an Android overlay. |
| R4 | Scheduled automated messages (example: "drink water" at 3pm) | Must still arrive if the receiver was offline at send time and comes online before the scheduled time. |
| R5 | The sprite occasionally pops up automated cute pictures of him or her | Random or scheduled. |
| R6 | Account/device lock: only the two Gmail accounts and their two devices can pair | "We can only partner our device and gmail to each other." |
| R7 | Zero cost for everything | Assets, tools, hosting, accounts. |

### 1.2 Example the user gave for R4 (offline delivery)

Sender sets a 3pm reminder. The receiver is offline when it is set. She comes online at 2pm. Even if she goes offline again before 3pm, the reminder must still fire at 3pm, because her phone already downloaded it at 2pm. So the design is: deliver the data early, fire locally on time.

---

## 2. The user's illustration (described, since images cannot be embedded in this file)

The user drew a sketch in a browser drawing app (Sketchpad). Two phone outlines side by side with labels, a green arrow into each speech bubble, and two caption texts in the middle.

```
        my phone (black outline)                              her phone (red outline)
  +---------------------------+                         +---------------------------+
  |        _____________      |                         |        _____________      |
  |       / ~~ zigzag ~~ \    |   <-- green arrow       |       / ~~ zigzag ~~ \    |
  |      <   (red scribble) |  |      "automated chat,   |      <  (black scribble)|  |
  |       \_____________/     |       picture, gif will |       \_____________/     |
  |   (speech bubble, black   |       pop up in chibi   |  (speech bubble, red      |
  |    outline, tail points   |       whether it is     |   outline, tail points    |
  |    at the figure's head)  |       automated set     |   at the figure's head)   |
  |        O                  |       or random"        |        O                  |
  |       /|\   RED stick     |                         |       /|\  BLACK stick    |
  |       / \   figure        |   caption 2:            |       / \  figure         |
  |  "her chibi in my phone"  |   "the chibi will also  |  "my chibi in her phone"  |
  +---------------------------+    walk in the phone    +---------------------------+
                                   and do idle, walking,
                                   and excite/something
                                   (during pop ups)
                                   animation"
```

What the drawing says, item by item:

1. Left phone, labeled "my phone": a black hand-drawn phone outline. Inside it, lower left, a red stick figure labeled "her chibi in my phone". Above and to the right of the figure, a speech bubble with a black outline and a spiky tail pointing toward the figure's head. Inside the bubble is a red zigzag scribble that stands for message content.
2. Right phone, labeled "her phone" (larger text): a red hand-drawn phone outline. Inside it, a black stick figure labeled "my chibi in her phone", with a speech bubble that has a red outline and contains a black zigzag scribble.
3. Two green arrows point from the middle text into the two speech bubbles. Text: "automated chat, picture, gif will pop up in chibi whether it is automated set or random".
4. A second block of text in the middle: "the chibi will also walk in the phone and do idle, walking, and excite/something (during pop ups) animation".

Interpretation of the drawing (the previous AI's reading; confirm with the user):

- The sprite on each phone is the PARTNER's chibi: her chibi lives on his phone, his chibi lives on her phone. So the sprite is like a little avatar of the other person who delivers their messages.
- Color code appears to be: red = her, black = him. A phone's outline is the phone owner's color on the left phone (black = his). The right phone is red (hers). The figure is the other person's color. The bubble outline matches the phone owner and the scribble matches the sender. This is only an inference from colors.
- Every incoming thing (chat message, picture, GIF), whether a scheduled message or a random pop-up, appears as a speech bubble from that chibi.
- The chibi has at least three animation states: idle, walking, and an "excited" state during pop-ups. The user wrote "excite/something", so the exact third animation is not fixed.

---

## 3. The user's screenshot: "No-Code & Low-Code Tech Stack Alignment" (reproduced)

The user uploaded a screenshot of a table as "potentially useful tools". Reproduced as shown:

**No-Code & Low-Code Tech Stack Alignment**

| Application Layer | Leading Digital Tools | Best Use Case for IT MVPs |
|---|---|---|
| Frontend Web / UI | Webflow, Bubble, Softr, Framer | Responsive web applications, landing pages, and customer portals. |
| Mobile Application | FlutterFlow, Adalo, Glide | Cross-platform iOS/Android apps with visual logic builders. |
| Backend & Database | Supabase, Firebase, Airtable, Xano | Relational/NoSQL database management, authentication, and REST APIs. |
| Workflow Automation | Make (Integromat), Zapier, n8n | Connecting webhooks, automating user onboarding, and trigger emails. |

### 3.1 The previous AI's critical assessment of this table against the project

Do not accept this verdict blindly. Re-check it, and tell the user if you disagree.

| Layer | Verdict for THIS project | Reason |
|---|---|---|
| Frontend Web / UI (Webflow, Bubble, Softr, Framer) | Not needed [PROPOSED] | The product is an Android app, not a website. No landing page or customer portal is required. Might be useful later for a download page, but a GitHub release or a direct APK share covers that for free. |
| Mobile Application (FlutterFlow) | Rejected for zero cost [VERIFIED] | FlutterFlow's free plan does not include code download or APK download. Those start on the paid Basic plan. Source: https://docs.flutterflow.io/accounts-billing/plan-comparison and https://www.flutterflow.io/pricing |
| Mobile Application (Adalo) | Rejected for zero cost [VERIFIED] | Free plan lets you build and test only; native publishing needs a paid plan (Builder, listed at $65/month on Adalo's own plan page). Source: https://www.adalo.com/plans/ |
| Mobile Application (Glide) | Rejected [VERIFIED] | Web/PWA only, no native Android app. Source: https://www.adalo.com/compare/free-app-makers/ (a competitor's page, so cross-check Glide's own site) |
| All no-code mobile builders | Technically unsuited [PROPOSED, based on general Android knowledge, not tested] | The core features need native Android capabilities: draw-over-other-apps overlay window, a foreground service, exact alarms, and background push handling. Visual builders generally do not expose these. This is the stronger reason, and it holds even if a builder were free. |
| Backend & Database (Supabase) | KEEP [VERIFIED] | Free plan covers auth, Postgres, realtime, file storage, edge functions. See section 5. |
| Backend & Database (Firebase) | KEEP, but only for push notifications [VERIFIED] | Cloud Messaging is free on the free plan, but Cloud Storage now requires the paid Blaze plan, and Cloud Functions are not on the free plan. See section 5. |
| Backend & Database (Airtable, Xano) | Not evaluated [UNVERIFIED] | Supabase already covers the need. Only revisit if Supabase fails. |
| Workflow Automation (Make, Zapier, n8n) | Probably unnecessary [UNVERIFIED limits] | Scheduling is handled by a database row plus an Edge Function plus a local alarm on the phone. An outside automation tool adds a dependency and possible free-tier limits (not researched). n8n is self-hostable, but that needs a server, which is not free to keep running. Revisit only if the Edge Function approach proves inadequate. |

Net result: the "no-code" framing of the table does not fit this project. The usable parts are Supabase and Firebase (push only). The app itself is written in code with Android Studio (free).

---

## 4. Current status

- [DONE-BY-INSTRUCTION] Phase 1, Step 1: create a Supabase project and run the SQL in section 7.1 (two-email allowlist, messages table, row-level-security policies, realtime). The user has not yet confirmed it ran.
- [DONE-BY-INSTRUCTION] Phase 1, Step 2: install Android Studio (free), create an Empty Activity project in Kotlin named `OurApp` with a package name like `com.yourname.ourapp` (the exact package name must be remembered, because Google login needs it), and run the blank app on the user's phone via USB debugging. The user has not yet confirmed this.
- Not started: Google Cloud OAuth setup, login code, chat screen, and everything in phases 2 to 6.
- Unknown and still needed from the user: the Android version and phone brand of BOTH phones (brand matters for background-kill behavior, see risk R-3). The previous AI asked this once and has not received an answer.

---

## 5. Research findings (zero-cost feasibility)

Overall answer to the user's question "can this be done free?": Yes, with one important catch (Firebase Storage). Date of research: 2026-12-16.

### 5.1 Backend: Supabase free plan [VERIFIED, re-check official page]
- Includes roughly: 1 GB file storage, 50 MB max upload size, about 500 MB database, about 5 GB egress, and about 500,000 Edge Function invocations per month. Free projects pause after about a week of inactivity.
- Sources: https://costbench.com/software/database-as-service/supabase/free-plan/ , https://automationatlas.io/answers/supabase-free-tier-limits-2026/ , official: https://supabase.com/pricing
- [UNVERIFIED] Whether sign-up requires a credit card. Check at sign-up. If it does, tell the user and reconsider.
- Implication: 1 GB is the real ceiling for photos and videos. Compress before upload, cap video length and size, and auto-delete old media (see 8.3).

### 5.2 Firebase [VERIFIED]
- Cloud Storage now needs the Blaze (billing-linked) plan, since early February 2026. Do not use Firebase Storage. Sources: https://dev.to/androve2k/spark-vs-blaze-the-firebase-pricing-guide-i-wish-id-read-sooner-onb , https://www.macrostack.net/pricing/firebase
- Cloud Messaging (FCM) is free on the free (Spark) plan. Cloud Functions are not available on Spark. Source: https://www.macrostack.net/pricing/firebase
- FCM stores undelivered messages for an offline device (time-to-live up to 4 weeks). Source: https://firebase.google.com/docs/cloud-messaging/concept-options.html
- Sending FCM messages must happen from a trusted server environment, never from the phone app. Since Cloud Functions are not free, use a Supabase Edge Function as the sender (see 7.3). [PROPOSED] The Edge Function would use a Firebase service-account key stored as a Supabase secret. Not yet built or tested.
- Pattern for "deliver early, fire later": FCM data message arrives, the app schedules a local alarm. Source: https://medium.com/mindorks/scheduling-fcm-push-notifications-on-device-android-2d3bb9653b4d

### 5.3 Exact timing on the phone [VERIFIED]
- Android 13+ new installs have the exact-alarm permission denied by default, so the app must send the user to the setting. Android 14 changes: https://developer.android.com/about/versions/14/changes/schedule-exact-alarms
- `setExactAndAllowWhileIdle` is the call meant to fire during Doze. Alarms are cleared on reboot, so re-schedule on boot. Background-execution reality incl. phone-brand differences: https://proandroiddev.com/beyond-doze-building-reliable-background-execution-on-modern-android-including-oem-realities-5fa0a6e05672

### 5.4 Overlay sprite [VERIFIED at a high level, not prototyped]
- Needs the "display over other apps" permission (`SYSTEM_ALERT_WINDOW`) plus a foreground service (on Android 14+, a foreground service type must be declared, e.g. `specialUse`). Flutter packages exist for floating bubbles/overlays: https://pub.dev/packages/floating_app_icon , https://pub.dev/documentation/floating_bubble_overlay/1.1.1/
- Play Store policy review is not an issue if the app is never published there. Distribution plan is direct APK sharing between the two phones [PROPOSED].
- [UNVERIFIED] Exact current Android 15/16 restrictions on overlay + foreground service for sideloaded apps. Verify against developer.android.com before coding Phase 4.

### 5.5 GIFs [VERIFIED]
- Google shut down the Tenor API on 2026-06-30. Do not use it. Sources: https://9to5google.com/2026/06/30/google-tenor-api-gif-updates/ , https://agentdeals.dev/tenor-alternatives
- Alternatives reported: Giphy (free API key, rate limited) and Klipy (free tier). Check terms of use for each before relying on them.
- [PROPOSED] A zero-dependency alternative: accept GIFs inserted from the phone keyboard (rich content insertion), plus GIFs the user saves into the app. Not prototyped.

### 5.6 Sprite art [VERIFIED to exist, license must be checked per asset]
- Candidates found: https://opengameart.org/content/hand-drawn-chibi-walking-bases , https://finalbossblues.itch.io/16-char-sprite-collection-modern-chibis-asset-alliance , https://opengameart.org/content/2d-rpg-character-walk-spritesheet , and catalog https://assethoard.com/free-game-assets
- Previous AI told the user that an OpenGameArt chibi base with a walk animation was CC0. The exact page that stated CC0 was not recorded, so VERIFY THE LICENSE on the asset page itself before using any asset. Prefer CC0; if CC-BY, keep the credit text.
- Need: two chibis (one per person) with idle and walk frames. [PROPOSED] Recolor one base for the second character. For the "excited" animation, use a code-driven bounce/squash effect on the idle frame instead of drawing new frames.

### 5.7 Kotlin + Supabase + Google login [VERIFIED pointers]
- Supabase Kotlin client: https://github.com/supabase-community/supabase-kt (modules include auth-kt, postgrest-kt, realtime-kt, storage-kt, functions-kt). Older tutorials call the auth module `gotrue-kt`; it was renamed `auth-kt`, so check the current names and versions on the repo before adding dependencies. Do not hardcode versions from memory.
- Google sign-in on Android uses Credential Manager: https://codelabs.developers.google.com/sign-in-with-google-android
- A community note says to use the Web client ID, not the Android client ID, when exchanging the Google ID token with Supabase [UNVERIFIED, third-party: https://openskillindex.com/skills/majiayu000-claude-skill-registry-android-supabase ]. Confirm in Supabase's Google auth docs.

---

## 6. Proposed architecture [PROPOSED, challenge it]

```
 His phone (Android app)                         Her phone (Android app)
   Chat UI, album, sprite overlay                  Chat UI, album, sprite overlay
        |  \                                            ^   ^
        |   \__ Google Credential Manager login         |   |
        |                                               |   |
        v                                               |   | FCM push (data message)
  +----------------------+  realtime + REST   +---------------------+
  | Supabase (free)      |<------------------>| Supabase (same)     |
  |  Auth (Google)       |                    +---------------------+
  |  Postgres + RLS      |--- DB webhook ---> Edge Function --> FCM (Firebase free plan)
  |  Storage (private)   |                    (holds service-account secret)
  +----------------------+
```

Stack choice [PROPOSED, NOT YET CHALLENGED]:
- Language/tool: native Kotlin in Android Studio, classic View system for the overlay window (it is generally simpler for a service-hosted floating window than newer declarative UI toolkits), with Glide or Coil to display images and GIFs.
- Alternative to debate: Flutter with an overlay plugin. Pros: possibly one UI toolkit, existing plugins. Cons: plugin maintenance risk, the user must learn Dart too, native code is still needed for alarms and the foreground service. The user is a Kotlin beginner either way. Ask the user and decide together; do not assume the first proposal is right.
- Backend: Supabase for auth, database, realtime, storage, and the push-sender Edge Function. Firebase only for FCM.
- Distribution: sideload an APK on both phones. No Play Store. [PROPOSED]

---

## 7. Data design (drafts)

### 7.1 Phase 1 SQL (given to the user; untested by the user)

```sql
-- Only these two emails are allowed (write them in lowercase)
create table allowed_emails (email text primary key);
insert into allowed_emails values ('your@gmail.com'), ('her@gmail.com');
alter table allowed_emails enable row level security;

create function public.is_allowed() returns boolean
language sql security definer set search_path = public as $$
  select exists (
    select 1 from allowed_emails
    where email = lower(auth.jwt() ->> 'email')
  );
$$;

create table messages (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid not null default auth.uid(),
  body text not null,
  created_at timestamptz not null default now()
);
alter table messages enable row level security;

create policy "read" on messages for select using (public.is_allowed());
create policy "send" on messages for insert
  with check (public.is_allowed() and sender_id = auth.uid());

alter publication supabase_realtime add table messages;
```

Security notes given to the user: the anon key may live in the app; the `service_role` key must never be put in the app or shared. A stranger who signs in with Google can authenticate but sees nothing, because every policy requires `is_allowed()`.

### 7.2 Later tables [PROPOSED, UNTESTED sketches]
- `devices(user_id, fcm_token, device_label, updated_at)` for push targets, and for the "one device per account" lock in R6.
- `scheduled_messages(id, sender_id, body, deliver_at timestamptz, created_at)` for R4.
- `media(id, message_id, storage_path, kind, size_bytes, created_at)` for photos/videos/GIFs; Storage bucket private, access via signed URLs.
- `album_items(id, owner_id, storage_path, caption, created_at)`: the shared "cute pics" pool for random sprite pop-ups (R5).
- Chat messages should gain `kind` (text / image / video / gif / emote) and optional `media_id`.

### 7.3 Scheduled message flow (R4) [PROPOSED]
1. Sender writes a row in `scheduled_messages` with `deliver_at`.
2. A database webhook calls an Edge Function that sends an FCM high-priority DATA message (with the full payload and `deliver_at`) to the receiver's token, with the maximum time-to-live.
3. FCM holds it until her phone connects (this is the user's "comes online at 2pm" case).
4. The app's messaging service receives it and sets an exact local alarm for `deliver_at`.
5. When the alarm fires: show a notification, and make the sprite show the bubble.
6. Safety nets: on every app open, sync all future rows from `scheduled_messages` and re-arm alarms; re-arm on boot; if `deliver_at` is further out than FCM's hold time, rely on that app-open sync.
Known weakness: if the user force-stops the app, or the phone brand blocks background work, FCM data messages and alarms can be dropped. See R-3.

### 7.4 Random cute pictures (R5) [PROPOSED]
- Both phones keep a local cache of the shared album. The receiving phone picks a random item from its own cache on a random timer, so it works offline and needs no server calls.
- Only pictures the user chooses to add to the album are used. The app must not read the phone's gallery by itself.
- OPEN: does "a picture of me or her" appear on the viewer's own phone, or only the partner's pictures? Ask the user.

### 7.5 Pairing lock (R6) [PROPOSED]
- Account lock: the two-email allowlist (7.1), enforced in database policies, not just in the app.
- Device lock: store one device record per user and reject a second device. Caveat: any client-side device ID can be faked on a rooted phone. For a two-person private app that is probably acceptable. Discuss with the user before building, since it also blocks the user from switching phones.

---

## 8. Flow plan (phases, steps, done-definitions)

Work in order. After each phase, the app must run on a real phone. Ask the user to confirm before moving on.

### Phase 0: Prerequisites (all free)
Accounts: Google account (exists), Supabase, Firebase (free plan, no billing), GitHub (for code backup and sharing release APKs). Software: Android Studio. A USB cable and a phone with Developer Options and USB debugging on.
Done when: all accounts exist and no billing information was entered anywhere.

### Phase 1: Login, pairing, text chat
1. Supabase project + SQL (7.1). [DONE-BY-INSTRUCTION]
2. Android Studio, blank app runs on phone. [DONE-BY-INSTRUCTION]
3. Google Cloud (free): new project, OAuth consent screen set to External/Testing with BOTH Gmail addresses added as test users, create a Web client ID and an Android client ID (package name plus the debug keystore SHA-1). Put the Web client ID and secret into Supabase, Auth, Providers, Google.
4. Kotlin: add Supabase and Credential Manager dependencies (check current versions), build a minimal "Sign in with Google" button, exchange the Google ID token with Supabase. Teach: what `val`/`var`/`fun` are, what a coroutine is and why network calls need one, and what a Composable or a View is depending on the UI choice made in section 6.
5. Kotlin: a chat screen that loads messages, sends a message, and listens to realtime inserts.
Done when: two phones signed in with the two Gmail accounts can chat live, and a third Google account sees no messages.

### Phase 2: Media chat (photos, videos, GIFs, emotes)
1. Private Storage bucket with policies using `is_allowed()`.
2. Pick image/video, compress (cap image size and video length/size well under the 50 MB limit), upload, send a message row pointing to it.
3. Display with a library that handles GIFs; use signed URLs.
4. GIFs: keyboard insertion and/or Giphy/Klipy (check terms), plus a "saved GIFs" list.
5. Emotes: emoji plus a custom sticker pack from free licensed art (verify licenses).
6. Cleanup job: delete media older than about 30 days from Storage to stay inside 1 GB. Decide the policy with the user, since it deletes memories.
Done when: both phones send and receive each media type; storage use is measured and stays under budget.

### Phase 3: Push + scheduled messages
1. Free Firebase project, add `google-services.json` to the app, receive device tokens, save them in `devices`.
2. Edge Function that sends FCM (service-account secret). Test with a plain message first.
3. `scheduled_messages` flow from 7.3, including the exact-alarm permission prompt, boot re-arm, and app-open sync.
4. Test the user's exact scenario: set for 3pm, receiver phone offline at send time, goes online at 2pm, then offline again; confirm it fires at 3pm.
Done when: the scenario passes on both real phones, including after a reboot.

### Phase 4: Overlay sprite
1. Request the overlay permission, start a foreground service with a persistent notification, and show a small floating window with the sprite.
2. Animate idle and walk from a sprite sheet; move the small window across the screen. The window must be only as large as the sprite so touches elsewhere pass through to the app underneath.
3. Verify license for the chosen art (5.6). Make two characters.
Done when: the chibi walks over other apps and survives the app being closed from recents.

### Phase 5: Pop-ups and random pictures
1. The overlay window expands to show a speech bubble (text, image or GIF), plays the excited animation, then shrinks back. Tapping the bubble opens the full chat.
2. Hook it to incoming chat messages and scheduled messages.
3. Random pop-ups from the local album (7.4) on a random timer.
Done when: all three pop-up sources show a bubble from the partner's chibi, matching the user's sketch in section 2.

### Phase 6: Hardening and distribution
1. Battery: guide both users to turn off battery optimization for the app, and handle phone-brand "auto-start" settings.
2. Back up the code on GitHub; keep the release signing key safe and backed up, because losing it blocks updating the app in place.
3. Share signed APKs directly or via private GitHub releases (verify private-release behavior and size limits).
4. Optional: a simple way to keep the Supabase project from pausing (it is used daily, so likely unnecessary).
Done when: both phones run the app for a week with no missed scheduled messages.

---

## 9. Risks and open questions

| ID | Risk / question | Status |
|---|---|---|
| R-1 | Supabase free storage is 1 GB; heavy video use will exceed it. | Mitigation in Phase 2. Needs a retention policy chosen with the user. |
| R-2 | Supabase free projects pause after inactivity. | Low risk given daily use. |
| R-3 | Phone brands that aggressively kill background apps can break the overlay, alarms, and push. | Need both phones' brand and Android version. Phase 6 guidance. |
| R-4 | Android overlay and foreground-service rules change between versions. | Re-verify before Phase 4. |
| R-5 | Art licenses. | Verify each asset's license page; keep credits if required. |
| R-6 | Privacy of the random pictures. | Only an opt-in album, never the gallery. Confirm the design with the user. |
| R-7 | Free-tier terms can change. | Re-check pricing pages before each phase. |
| R-8 | Native Kotlin vs Flutter was proposed by the AI, never debated. | Decide with the user at the start of Phase 1 step 4. |
| R-9 | Whether Supabase or Firebase sign-up asks for a credit card. | Unverified. Stop and tell the user if so. |
| R-10 | Does the sprite show pictures of the viewer too, or only of the partner? | Ask the user (7.4). |
| R-11 | What the "excited" animation should look like. | User wrote "excite/something". Ask, or propose the bounce effect from 5.6. |
| R-12 | One-device-per-account lock may be too strict and is spoofable. | Discuss (7.5). |

---

## 10. First actions for you

1. Read sections 0 and 4. Greet the user briefly and ask whether Phase 1 steps 1 and 2 (Supabase SQL, blank app on phone) worked. If something failed, ask them to paste the exact error.
2. Ask for both phones' brand and Android version.
3. Raise the Kotlin-versus-Flutter question (R-8) with a short pros and cons, and decide together before writing any UI code.
4. Continue with Phase 1 step 3. Keep each reply short, one checkpoint at a time, and teach each new Kotlin idea the first time it appears.
5. Whenever you cite a limit or price, re-check it first. Recommend nothing that costs money.
