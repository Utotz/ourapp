# HANDOFF v2: Private Two-Person Android App ("couples app")

Written: 2026-12-18. Supersedes `handoff.md` (v1, written 2026-12-16) wherever the two differ. Read v1 too: it holds the full original request, the description of the user's sketch, the reproduced "No-Code & Low-Code Tech Stack Alignment" table, the requirements list R1-R7, and the later phases. This file records what changed since v1, what is done, and exactly where work stopped.

**Instruction to the next AI: do not open with questions.** The user asked for a handoff that lets you start work immediately. Start at section 6 (Step 3: fix the Google provider, then add the Supabase modules). Where you need information from the user, tell them where to look and what to do, and ask them to report back only if something fails. Never invent version numbers; look them up (sources in section 9).

Legend: [USER] = stated by the user. [VERIFIED] = found by web research with a source in section 9. [DONE] = the user reports completing it. [PROPOSED] = a suggestion not yet challenged. [UNVERIFIED] = not confirmed.

---

## 1. How to work with this user (unchanged, restated)

- The user wants a collaborator, not a yes-machine. Brainstorm, reason critically, push back with reasons when you disagree, and change your mind when the user makes a good argument. Both sides can be wrong. Label what you know versus what you are guessing.
- HARD CONSTRAINT [USER]: the project must cost zero. The user is on a very tight budget. Do not recommend paid plans, card-linked services, or anything that could generate a bill. The user explicitly decided against any card-linked service (see section 3).
- The user is a complete beginner in Kotlin and Android. Explain each new concept the first time it appears in plain language, then move on. Give one checkpoint at a time and wait for confirmation that it worked. Do not paste five steps of untested code at once.
- Stored communication preferences: concise output, plain-language explanations, short two-bullet breakdowns where they fit, natural-sounding writing (avoid stock AI phrasing), iterative refinement where the user corrects you directly.
- Look at every screenshot the user sends. Several of this user's problems were visible only in screenshots.
- The user said they will not read long theory; they want clicks, field names, and exact text to paste. Give concrete paths like "Authentication, then Sign In / Providers, then Google".

---

## 2. The project in one paragraph (full details in v1)

A private Android chat app for the user and his girlfriend (her only contact is him and vice versa). Features: text, photos, videos, GIFs, emotes; scheduled automated messages that still arrive if the receiver was offline at send time (deliver early, fire locally at the right time); a walking chibi sprite that floats over other apps and shows the partner's messages and random cute pictures as speech bubbles; only their two Gmail accounts and two devices can be paired. Each phone shows the PARTNER's chibi (his phone shows her chibi, hers shows his). Photos and videos must be private [USER, stated in this session].

---

## 3. What changed since v1 (decision log)

| # | Change | Detail |
|---|---|---|
| C1 | Backend decision finalised: **Supabase for everything**, Firebase only for push | v1 already proposed this. In between, the user asked why not Firebase (it has more free GB), then briefly chose "Option B: all-Firebase on the Blaze plan with a card", then reversed after hearing the risks. Final: no card-linked service. |
| C2 | Why not Firebase for storage [VERIFIED] | Firebase's 5 GB of Cloud Storage needs the paid Blaze plan (a billing account). Budget alerts only email, they do not stop charges, and no built-in spend cap exists for Cloud Storage. The documented kill switch (budget -> Pub/Sub -> function that disables billing) has a delay and stops all services in the project. Also: the free allowance only applies to buckets in us-central1, us-east1, or us-west1. The user decided this was too risky. Do not reopen it unless the user does. |
| C3 | Planned upgrade "A+": add **Backblaze B2** later for more media space | B2 gives 10 GB free and reportedly needs no credit card (third-party source; verify on backblaze.com before relying on it). It needs a small server-side piece (presigned URLs, for example via a Supabase Edge Function), so it is a later upgrade only if Supabase's 1 GB runs out. Cloudinary was rejected for privacy (public-style links). [USER] wants photos and videos private. |
| C4 | Supabase key naming | v1 said "anon key". New projects show a **publishable key** (starts `sb_publishable_`), safe inside the app, and a **secret key** (never in the app). |
| C5 | Firebase console menus changed | Authentication is under "Security"; Firestore and Storage under "Databases & Storage". Irrelevant now, because Firebase is only for push later (FCM works on the free Spark plan). Do not use Hosting or App Hosting (they are for websites; App Hosting forces Blaze). |
| C6 | Android Studio **must be a current version** | The user first installed the old "Koala" Android Studio (Android Gradle plugin 8.5.2) to keep their PC light. Gradle failed with 36 errors saying the AndroidX libraries need compileSdk 35-37 and AGP 8.9.1 to 9.1.0. Fix: the user has now installed the latest Android Studio. [USER] Koala is not meaningfully lighter; the emulator is the heavy part and the user runs on a USB phone, so no emulator is needed. Google lists 8 GB RAM and 8 GB free disk as the minimum for Studio alone (16 GB each with the emulator). The user never told us their PC's RAM or disk. Do not ask; just tell them the lighter settings if they report slowness (see 8.4). |
| C7 | supabase-kt version and module names [VERIFIED] | Latest stable is **3.9.0**. A **4.0.0-alpha-1** exists with a different Maven group and package (`io.supabase`); do NOT use the alpha. Module `gotrue-kt` was renamed `auth-kt` in 3.0.0. Min Android SDK is 26. A Ktor client engine is required; use the same Ktor version as supabase-kt. |
| C8 | Login approach changed: **skip `compose-auth`**, use Google Credential Manager directly [PROPOSED] | v1/earlier message told the user to add `compose-auth`. It is a Compose-Multiplatform plugin and a plausible contributor to the newer AndroidX versions that broke Koala (not proven). Supabase's official docs also provide a plain Credential Manager sample for Android that needs fewer dependencies. Use that (code in section 7). The user was told to add `compose-auth` in the previous message; if they did, tell them to remove that one line. |
| C9 | Google Cloud menu naming | The Google login setup lives under **Google Auth Platform** (`console.cloud.google.com/auth/overview`), with pages Branding, Audience, Clients, Data Access, Verification. The user got confused by the old wording and a "Start free trial with $300" banner. Tell them to ignore it: login setup needs no billing. |
| C10 | Memory/handoff convention | v2 is a separate file by the user's request; v1 was not edited. |

---

## 4. Accounts and resources that now exist

- **Supabase** project (free plan): the dashboard shows organization "Utotz's Org" and project "Utotz's Project" (branch `main`, labeled PRODUCTION), not a project literally named OurApp. Region was intended to be Singapore [UNVERIFIED which was chosen]. Authentication page showed no users yet. Supabase asked for no card [USER did not report one].
- **Google Cloud** project named `OurApp` (project ID `ourapp-518008`, project number `1091117006161`, as seen in the user's screenshot). Billing not enabled. [DONE] Google Auth Platform set up in Testing mode with test users (the user reports finishing "until pasting the IDs"). A **Web** OAuth client and an **Android** OAuth client exist [DONE per the user: "i pasted two first is web, next android"].
- **Firebase** project `OurApp` on the free **Spark** plan, unused so far. Reserved for push notifications (FCM) in Phase 3. No billing account was added.
- **Android Studio**: latest version installed [USER]. No project confirmed yet in the new Studio.
- **GitHub**: not set up yet.

---

## 5. Progress so far on Phase 1 (login, pairing, text chat)

| Step | Status |
|---|---|
| Part 1: Supabase project, SQL (two-email allowlist `allowed_emails`, `is_allowed()` function, `messages` table with row-level-security policies, realtime) | [DONE] per the user, though they never explicitly confirmed the SQL ran. First action in section 6.1 is a one-glance check in Table Editor. The SQL is in v1 section 7.1. |
| Part 2 steps 1-5: Google Cloud project, Auth Platform (External, Testing, both Gmail addresses as test users, `openid` scope), Web client (redirect URI = Supabase callback URL), Android client (package name + SHA-1) | [DONE] per the user. |
| Part 2 step 6: paste the Client IDs into Supabase, Authentication, Providers, Google | **BLOCKED.** The user pasted two Client IDs (Web first, then Android, comma-separated, no space), then entered "one client ID only from the web app" in another field. After saving, the provider list still shows **Google: Disabled** (Email shows enabled). See 6.1. |
| Part 3: add Supabase modules, Kotlin serialization plugin, Ktor engine to the Android project | **BLOCKED.** The user does not know where those lines go. See 6.2. |
| Parts 4-5: login screen and chat screen | Not started. |

---

## 6. WHERE WE LEFT OFF: do these now, in order

### 6.1 Fix "Google is Disabled" in Supabase (diagnose, do not ask)

Most likely causes, in order [PROPOSED, not confirmed]: (a) the enable switch inside the Google provider panel is off; (b) the **Client Secret** field is empty or contains a Client ID instead of a secret. The user's wording suggests they may have put the Web client ID where the secret belongs.

Tell the user to do exactly this:
1. Supabase dashboard, **Authentication**, then **Sign In / Providers** (the page lists providers), expand **Google**.
2. Turn **on** the switch "Enable Sign in with Google" (top of the panel).
3. **Client IDs** field: `WEBCLIENTID.apps.googleusercontent.com,ANDROIDCLIENTID.apps.googleusercontent.com`. Web first, no spaces, both ending in `.apps.googleusercontent.com`. [VERIFIED rule: Web client ID first when several are listed.]
4. **Client Secret** field: the secret of the **Web** client. It is a different string from the ID and usually begins `GOCSPX-`. It is NOT the Client ID and NOT the Android client's anything.
5. Leave **Skip nonce check** OFF. Leave "Allow users without an email" OFF.
6. Click **Save**. Then refresh the page and confirm Google shows as Enabled. If a red error toast appears, read it and fix what it says.
7. If the secret is no longer visible in Google: Google Auth Platform, **Clients**, open the Web client, and add or reveal a new secret, then paste the new one. [UNVERIFIED: Google may show a secret only once at creation; the user may need to generate a new one.]
8. Callback URL sanity check: the Web client in Google must list Supabase's callback URL (shown in the Google panel) under Authorized redirect URIs. Authorized JavaScript origins are not needed for a native Android app.

Also check once, in **Table Editor**, that tables `allowed_emails` (with the two lowercase Gmail rows) and `messages` exist.

Optional hardening [PROPOSED, UI names unverified]: under the Email provider, turn off new email sign-ups. Our row-level-security already blocks strangers (every policy requires `is_allowed()`), so this is defense in depth only.

### 6.2 Create or confirm the Android project, then add the modules

The user does not know where the dependency lines go. Explain the three files, using the new Studio's layout (Project view set to "Android"; the files are under **Gradle Scripts**):

- `libs.versions.toml` (the version catalog; list of versions, libraries, plugins)
- `build.gradle.kts (Project: OurApp)` (the root file)
- `build.gradle.kts (Module :app)` (the file that holds `dependencies { }`)

**Project settings (check before anything else):**
1. Package name (`applicationId`, visible in `build.gradle.kts (Module :app)`) must equal the package name registered in the **Android** OAuth client in Google. Language Kotlin, minimum SDK **API 26** (supabase-kt requires 26). If the new project's package differs from what the Android client holds, do not rebuild: create a second Android client in Google for the new package and append its Client ID to the Supabase Client IDs field (comma-separated, after the Web one).
2. SHA-1: the debug key is stored on the PC (the debug keystore in the user's `.android` folder), so it is normally the same across projects on the same PC. To re-check, open the **Terminal** tab at the bottom of Studio and run `gradlew signingReport` (Windows: `.\gradlew signingReport`). Compare the SHA-1 under the **debug** variant with the one in the Android client. Only the APK signed with that same key will work on the girlfriend's phone, so the user must send her the APK they build (not rebuild on another PC).
3. Run the blank app on the user's phone once before adding libraries. The phone must show "Allow USB debugging?" and the user taps Allow. This isolates problems: blank app OK means any later failure comes from the new libraries.

**Edits (do them one at a time, then press "Sync Project with Gradle Files", the elephant icon):**

(a) `AndroidManifest.xml`: add this line above the `<application` tag:
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

(b) `libs.versions.toml`: find the `[versions]` section; note the line `kotlin = "x.y.z"` (do not change it). In the `[plugins]` section add:
```toml
kotlin-serialization = { id = "org.jetbrains.kotlin.plugin.serialization", version.ref = "kotlin" }
```
If the file has no `kotlin` version entry, tell the user to look in the same file for the version used by the Compose plugin line (it normally says `version.ref = "kotlin"`), and reuse that reference.

(c) `build.gradle.kts (Project)`: inside its `plugins { }` block add (matching the style of the lines already there, which use `apply false`):
```kotlin
alias(libs.plugins.kotlin.serialization) apply false
```

(d) `build.gradle.kts (Module :app)`: in the `plugins { }` block at the top add:
```kotlin
alias(libs.plugins.kotlin.serialization)
```
and in the `dependencies { }` block add the lines below. Look up current values first (section 9) instead of guessing:
```kotlin
// Supabase (stable 3.9.0; do not use the 4.0.0 alpha)
implementation(platform("io.github.jan-tennert.supabase:bom:3.9.0"))
implementation("io.github.jan-tennert.supabase:auth-kt")
implementation("io.github.jan-tennert.supabase:postgrest-kt")
implementation("io.github.jan-tennert.supabase:realtime-kt")
// storage-kt is only needed in Phase 2; add it then

// Ktor engine, required. Use the SAME Ktor version that supabase-kt 3.9.0 uses.
implementation("io.ktor:ktor-client-okhttp:KTOR_VERSION")

// Google sign-in via Credential Manager (use latest stable of each)
implementation("androidx.credentials:credentials:CRED_VERSION")
implementation("androidx.credentials:credentials-play-services-auth:CRED_VERSION")
implementation("com.google.android.libraries.identity.googleid:googleid:GOOGLEID_VERSION")
```
Where to find `KTOR_VERSION`: supabase-kt's `gradle/libs.versions.toml` at tag 3.9.0 on GitHub, or the README badge. The README of an earlier snapshot showed Ktor 3.4.x [UNVERIFIED for 3.9.0]; the 4.0.0-alpha-1 notes list Ktor 3.6.1, so 3.9.0 is older than that. Where to find the credentials versions: developer.android.com/jetpack/androidx/releases/credentials and developers.google.com/identity/android-credential-manager/releases. Check that each library's required `compileSdk` is not higher than the project's `compileSdk` (in the `android { }` block).

(e) Do NOT add `compose-auth` (C8).

(f) After syncing, if the build reports "duplicate META-INF files", add inside `android { }`:
```kotlin
packaging { resources { excludes += "/META-INF/{AL2.0,LGPL2.1}" } }
```
(the new templates often already contain it).

**If Gradle sync fails with errors the above does not cover:** tell the user to paste the full error text plus the contents of the three files into the chat; do not guess. The previous failure (36 AAR-metadata errors) is a sign of an old AGP, not of anything the user did wrong.

**Checkpoint 3:** blank app plus libraries syncs and runs on the phone with no errors.

---

## 7. Draft code for Parts 4-5 [PROPOSED, UNTESTED: verify imports and signatures against the supabase-kt 3.9.0 docs before giving it to the user]

Reference: https://supabase.com/docs/reference/kotlin/introduction and the Supabase "Sign in with Google" guide (Kotlin Android section). Packages in 3.9.0 are `io.github.jan.supabase...`; let Android Studio auto-import (Alt+Enter).

**Config.kt** (the publishable key is designed to be public, but keep the repo private anyway; never put the secret key anywhere):
```kotlin
object Config {
    const val SUPABASE_URL = "https://YOUR-PROJECT-REF.supabase.co"
    const val SUPABASE_KEY = "sb_publishable_..."
    const val GOOGLE_WEB_CLIENT_ID = "....apps.googleusercontent.com" // the WEB client, never the Android one
}
```

**Supabase.kt**:
```kotlin
val supabase = createSupabaseClient(
    supabaseUrl = Config.SUPABASE_URL,
    supabaseKey = Config.SUPABASE_KEY
) {
    install(Auth)
    install(Postgrest)
    install(Realtime)
}
```

**Login button** (adapted from the official sample: the Web client ID goes in `setServerClientId`; a hashed nonce goes to Google and the raw nonce goes to Supabase):
```kotlin
@Composable
fun GoogleSignInButton() {
    val scope = rememberCoroutineScope()
    val context = LocalContext.current
    Button(onClick = {
        val rawNonce = UUID.randomUUID().toString()
        val hashedNonce = MessageDigest.getInstance("SHA-256")
            .digest(rawNonce.toByteArray())
            .joinToString("") { "%02x".format(it) }
        val option = GetGoogleIdOption.Builder()
            .setFilterByAuthorizedAccounts(false)
            .setServerClientId(Config.GOOGLE_WEB_CLIENT_ID)
            .setNonce(hashedNonce)
            .build()
        val request = GetCredentialRequest.Builder().addCredentialOption(option).build()
        scope.launch {
            try {
                val result = CredentialManager.create(context).getCredential(context, request)
                val token = GoogleIdTokenCredential.createFrom(result.credential.data).idToken
                supabase.auth.signInWith(IDToken) {
                    idToken = token
                    provider = Google
                    nonce = rawNonce
                }
            } catch (e: Exception) {
                // show e.message in a Toast or Text so failures are visible
            }
        }
    }) { Text("Sign in with Google") }
}
```
Imports to expect: `io.github.jan.supabase.auth.providers.Google`, `io.github.jan.supabase.auth.providers.builtin.IDToken`, `androidx.credentials.*`, `com.google.android.libraries.identity.googleid.*`.

**Deciding which screen to show** (observe the session instead of relying on callbacks):
```kotlin
val status by supabase.auth.sessionStatus.collectAsState()
when (status) {
    is SessionStatus.Authenticated -> ChatScreen()
    is SessionStatus.NotAuthenticated -> GoogleSignInButton()
    else -> CircularProgressIndicator()
}
```

**Chat data model and calls** (the table has `sender_id` defaulting to `auth.uid()`, so inserts only send `body`):
```kotlin
@Serializable
data class Message(
    val id: String,
    @SerialName("sender_id") val senderId: String,
    val body: String,
    @SerialName("created_at") val createdAt: String
)
@Serializable
data class NewMessage(val body: String)

suspend fun loadMessages(): List<Message> =
    supabase.from("messages").select { order("created_at", Order.ASCENDING) }.decodeList()

suspend fun sendMessage(text: String) {
    supabase.from("messages").insert(NewMessage(text))
}
```
Realtime pattern (verify against the Realtime wiki on GitHub, https://github.com/supabase-community/supabase-kt/wiki/Realtime):
```kotlin
val channel = supabase.channel("messages")
val inserts = channel.postgresChangeFlow<PostgresAction.Insert>(schema = "public") { table = "messages" }
inserts.onEach { newMessages += it.decodeRecord<Message>() }.launchIn(scope)
channel.subscribe()
```

Kotlin concepts to teach as they appear: `val`/`var`, `fun`, null safety (`?`), `data class`, `@Serializable`, coroutines (`suspend`, `launch`, why network calls need them), Compose state (`remember`, `mutableStateOf`, `collectAsState`), `try/catch`.

**Phase 1 acceptance test:** both phones sign in with the two Gmail accounts; a message typed on one appears on the other live; a third Google account that tries to sign in (or is not in `allowed_emails`) sees no messages.

---

## 8. What remains overall (after Phase 1; details in v1 section 8, with these updates)

1. Phase 2 (media): private Supabase Storage bucket with policies using `is_allowed()`, signed URLs, client-side compression, size and video-length caps (the free plan allows 50 MB per file and about 1 GB total), a cleanup policy (for example delete media older than about 30 days, chosen with the user), GIFs via the phone keyboard or Giphy/Klipy (Tenor shut down 2026-06-30). Emotes: emoji plus a licensed sticker pack.
2. Phase 3 (push + scheduled messages): Firebase free Spark project, FCM data message sent by a Supabase Edge Function (service-account key stored as a Supabase secret), receiver schedules an exact local alarm, re-arm on reboot and on app open. Exact-alarm permission must be requested on Android 13+.
3. Phase 4-5 (overlay sprite and pop-ups): `SYSTEM_ALERT_WINDOW` plus a foreground service; two recolored CC0 chibi sprites (verify the license on each asset page); "excited" animation as a code-driven bounce; random pops from a synced opt-in album, never from the phone's gallery.
4. Phase 6: battery-optimization guidance for both phones, GitHub backup with a private repo, safe storage of the release signing key, APK sharing.
5. "A+" upgrade: Backblaze B2 for extra media space only if the 1 GB runs out.

### 8.4 If the user's PC is slow [PROPOSED]
Close browsers while building; never launch the emulator; in Studio use Help, then Change Memory Settings (IDE heap about 2 GB on an 8 GB PC); optionally set `org.gradle.jvmargs=-Xmx2048m` in `gradle.properties`. Do not suggest Koala again (C6).

---

## 9. Sources (re-check anything price- or version-related before relying on it)

- Supabase Sign in with Google (Android code, Client IDs order, scopes): https://supabase.com/docs/guides/auth/social-sign-in/auth-google
- supabase-kt repo and releases (latest stable 3.9.0; 4.0.0-alpha-1 is a pre-release with new Maven group): https://github.com/supabase-community/supabase-kt and https://github.com/supabase-community/supabase-kt/releases
- supabase-kt v4 upgrade guide (for later only): https://supabase.com/docs/reference/kotlin/v4/upgrade-guide
- Supabase free plan limits: https://supabase.com/pricing , https://costbench.com/software/database-as-service/supabase/free-plan/
- Firebase pricing/Storage on Blaze: https://firebase.google.com/pricing , https://firebase.google.com/docs/storage/faqs-storage-changes-announced-sept-2024 ; bucket locations for the free allowance: https://firebase.google.com/docs/storage/locations
- Disable billing with budget notifications (documented kill switch, with delay caveat): https://docs.cloud.google.com/billing/docs/how-to/disable-billing-with-notifications
- Android Studio system requirements: https://developer.android.com/studio/install
- Credential Manager releases: https://developer.android.com/jetpack/androidx/releases/credentials and https://developers.google.com/identity/android-credential-manager/releases
- Exact alarms (Android 14): https://developer.android.com/about/versions/14/changes/schedule-exact-alarms
- Backblaze B2 free tier (third-party summary, verify on backblaze.com): https://hackceleration.com/labs/free/object-storage
- Tenor shutdown: https://9to5google.com/2026/06/30/google-tenor-api-gif-updates/

---

## 10. Open items the next AI should handle without interrogating the user

| Item | How to handle |
|---|---|
| User's Android and brand of both phones | Not yet known. Needed only for Phase 3-6 (battery-kill behavior). Ask once, casually, at the end of Phase 1, not before. |
| User's PC RAM and disk | Unknown. Do not ask; give 8.4 only if they complain. |
| Which Supabase region was chosen | Not important now. |
| Whether the SQL ran | Check via Table Editor (6.1). |
| Sprite art license page | Verify at Phase 4 time. |
| Kotlin vs Flutter debate (R-8 in v1) | Effectively settled by the user's choice to use Android Studio and Kotlin. Revisit only if the overlay proves painful. |
| Pairing lock details (one device per account) | Discuss at Phase 3 (v1 section 7.5). |
| "Excited" animation design and whether pop-ups show pictures of the viewer too | Decide with the user in Phase 5 (v1 R-10, R-11). |
