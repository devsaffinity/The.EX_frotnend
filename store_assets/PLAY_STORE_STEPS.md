# Google Play submission — do these in order

Package `com.gathera.app` · version **1.0.0 (9)** · account **The.EX**, ID 7835562479099185267

Everything you need to paste is in this file. Work top to bottom.

---

## Before anything else: the 14-day testing rule

The account is a **Personal account**. Google requires personal developer accounts created
after 13 November 2023 to run a **closed test with at least 12 testers opted in
continuously for 14 days** before they can apply for production access.

So the realistic path is: upload to closed testing → recruit 12 testers → wait 14 days →
apply for production. Plan for weeks, not days. The console's **Production access** page
shows the exact status against this requirement.

**Organization accounts are exempt.** If THE.EX is a registered business, switching the
account type now skips the 14-day wait entirely. After the clock starts is too late to
benefit, so decide before uploading.

---

## Step 1 — Create the app

Play Console → **Create app**

| Field | Value |
|---|---|
| App name | `THE.EX` |
| Default language | English (United States) |
| App or game | App |
| Free or paid | **Free** |

Tick both declarations (developer programme policies, US export laws).

---

## Step 2 — Upload the bundle

**Testing → Closed testing → Create new release.**

The signed bundle is at:

```
/Users/talha/gathera/build/app/outputs/bundle/release/app-release.aab
```

56 MB, version 1.0.0 (9), signed with the upload key.

Accept **Play App Signing** when prompted — Google holds the app signing key and the
keystore in this repo is only the *upload* key. That is the recommended setup and it means
a lost upload key can be reset by Google.

**Release notes:**

```
Welcome to THE.EX 1.0.

• Your private community channels and cohort discussions
• The full event schedule, speaker profiles and session details
• The content library — expert talks, guides and resources
• Announcements and event updates as they happen
• Saved sessions and saved content, kept in your profile
• Monthly and yearly membership, managed in-app
```

---

## Step 3 — Store listing

**Grow → Store presence → Main store listing.**

### App name (30 max)

```
THE.EX
```

### Short description (80 max)

```
Grow in your God-given purpose, with a community that walks it with you.
```

### Full description (4000 max)

```
THE.EX is a purpose-driven platform designed to help you know who you are, grow in your identity, and walk boldly in your God-given purpose.

Through community, teaching, practical tools and real conversations, THE.EX creates intentional spaces for women, men and the next generation to grow — together.

TWO COMMUNITIES, ONE MISSION

GAL.EX — Where Purpose Blooms
A space for women to be seen, supported and equipped to walk boldly in their God-given purpose. Through real conversations, practical tools and a faith-centered community, GAL.EX helps you heal, grow and bloom into the woman you were created to be.

MAN.EX — Where Purpose Is Built
A space for men to be equipped, challenged and supported as they build lives of conviction, discipline and purpose.

WHAT'S INSIDE

Your Community
Join your private circle and cohort discussions. Announcements, general chat, resource channels and sub-groups keep you connected between events — so the momentum doesn't stop when the conference ends.

Event Schedule & Speakers
Browse the full multi-day programme day by day, see who is speaking and where, open session details, and save the sessions you don't want to miss.

Content Library
Expert talks, guides and resources in one place. Watch, read and revisit teaching on identity, purpose, leadership, emotional resilience and more — then save what speaks to you.

Announcements & Updates
Stay on top of the latest event updates, logistics and news, filtered so you only see what is relevant to you.

Your Profile
Track your saved sessions and saved content, manage notifications, and keep your membership in one tap.

MEMBERSHIP

THE.EX membership unlocks full community access, the complete resource library and live monthly calls. Choose a monthly or yearly plan inside the app.

Membership is optional — you can explore the app, view the schedule and see announcements without it.

WHO IT'S FOR

THE.EX is for anyone in a season of becoming: rebuilding after a hard chapter, stepping into leadership, or simply wanting to live with more intention and less noise. If you want growth that is practical, honest and rooted in faith — and a community that walks it with you — you're in the right place.

Download THE.EX and start walking in your purpose.
```

### Graphics

| Asset | File |
|---|---|
| App icon (512×512) | `store_assets/play/icon-512.png` |
| Feature graphic (1024×500) | `store_assets/play/feature-graphic-1024x500.png` |
| Phone screenshots | `store_assets/play/screenshots/` — all 9 |

Play needs at least 2 phone screenshots and accepts up to 8, so upload the first eight in
filename order. Play is far less strict than Apple about exact dimensions, so the 6.9"
captures go in as they are.

| Field | Value |
|---|---|
| App category | Lifestyle |
| Tags | Faith, Community, Personal growth |
| Email | `shanique.francis@gmail.com` |
| Website | `https://the-ex-web.vercel.app/support.html` |

---

## Step 4 — App content declarations

**Policy → App content.** Each is its own form.

### Privacy policy

```
https://the-ex-web.vercel.app/privacy.html
```

### App access

The app has no sign-up screen, so Google cannot review it without credentials. Members
apply through a public web form at `https://the-ex-web.vercel.app/applynow.html`; once the
community team approves the application, the member is emailed their credentials. The app
itself neither registers accounts nor links to that form, which is why Data safety is
answered as "My app does not allow users to create an account" with the web route
described under "How are these accounts created?".

Choose **All or some functionality is restricted** and add an instruction:

- Name: `Member sign-in`
- Username / password: the demo account
- Instructions:

```
There is no public sign-up; accounts are created by the community team. Sign in with the
credentials above. A three-page branded introduction appears — tap "Get Started" on each
to reach the main app. The bottom tab bar gives access to Home, Schedule, Community,
Updates and Profile.
```

### Ads

**No**, the app does not contain ads.

### Content rating

Complete the questionnaire. Category **All Other App Types** — not Social or
Communication, which is for apps whose primary purpose is meeting or communicating with
people. Chat is one of five tabs here, and the questionnaire still asks about user
interaction and shared content separately, so nothing is under-declared. Answers match
the Apple age rating:

- Violence, sexuality, profanity, drugs, gambling: **No** to all
- **Does the app allow users to interact or exchange content?** **Yes**
- **Can users share their location?** No
- **Does the app allow users to share personal information with strangers?** No — channels
  are private to enrolled members, not open to the public
- **Does the app contain user-generated content?** **Yes**
- Moderation: say that channels are private to enrolled members, moderated by the
  community team, with in-app report and block controls on every message

### Target audience and content

- Target age groups: **13–15, 16–17, 18+** (do not tick anything under 13 — the privacy
  policy states the app is not for under-13s, and ticking a child band triggers Google's
  Families policy)
- Appeals to children: **No**

### Data safety

Data collected, all **linked to the user**, none used for tracking, all for **App
functionality**:

| Category | Types |
|---|---|
| Personal info | Name, Email address, User IDs |
| Photos and videos | Photos |
| Audio | Voice or sound recordings |
| Messages | Other in-app messages |
| App activity | Other actions (saved sessions and content) |
| Device or other IDs | Device or other IDs |
| Financial info | Purchase history |

- Is data encrypted in transit? **Yes**
- Can users request data deletion? **Yes** — and give the deletion URL:

```
https://the-ex-web.vercel.app/delete-account.html
```

### Government apps / financial features / health

**No** to all three.

---

## Step 5 — Subscriptions and RevenueCat

**The Android build cannot sell anything today.** `lib/constants/revenuecat_config.dart`
has `_androidKey = ''`, so on a release Android build `isConfigured` is false and
`PurchaseService.init()` returns before configuring RevenueCat. The app runs, but
`isPremium` stays false, no packages load, and the plans screen is empty. Fixing it needs
the key below and a new bundle.

Work through these in order; 3 is the one with a long lead time.

### 1. Create the products in Play

**Monetise → Products → Subscriptions.** A bundle must already be uploaded to a track, so
do the closed-testing upload first.

| Product ID | Base plan | Price |
|---|---|---|
| `the_ex_premium_monthly` | Monthly, auto-renewing | US$9.99 |
| `the_ex_premium_yearly` | Yearly, auto-renewing | US$79.99 |

The app does not hardcode product IDs — it reads whatever is in the current RevenueCat
offering and switches on package type — so the IDs only need to be consistent between Play
and RevenueCat. Give each a name, a description and availability in all countries.

### 2. Service account for Play billing

**Setup → API access** → create a Google Cloud service account, grant it permission to
view financial data and manage orders and subscriptions, then download the JSON key.

### 3. Connect RevenueCat

RevenueCat dashboard → **Project settings → Apps → + Google Play**:

- Package name `com.gathera.app`
- Upload the service account JSON from step 2
- Copy the **`goog_…` public SDK key** it generates

**Google's permissions take up to 36 hours to propagate.** Until they do, purchases fail
with an auth error even when everything looks correct. Start this early.

### 4. Put the key in the app

Send the `goog_…` key over; it goes into `_androidKey` in
`lib/constants/revenuecat_config.dart`, then the version is bumped and the bundle rebuilt.
Only the public SDK key belongs in the app — never the secret `sk_…` key, which grants
full account access and is extractable from the binary.

### 5. Products and offerings in RevenueCat

Register both Play products, attach them to the **`premium`** entitlement, and add them to
the **current offering** in the **Monthly** and **Annual** package slots — the same slots
the iOS products use. The plans screen reads `offerings.current.availablePackages` and
labels each row from its package type, so a product outside the current offering simply
will not appear.

### Before you start: the Quarterly question

App Store Connect has three subscriptions — Monthly, Quarterly and Yearly — but the plans
screen only renders Monthly and Yearly, so Quarterly is not in the current offering. Settle
with Shanique whether it is meant to be sold before building the Play catalogue, so the two
stores do not drift apart.

## Step 6 — Closed test, then production

1. Roll out the closed-testing release.
2. Add at least **12 testers** (Testing → Closed testing → Testers). They must each opt in
   through the test link and stay opted in.
3. Wait **14 days** with those testers opted in continuously.
4. **Production access** → apply. Google reviews the application.
5. Once granted: **Production → Create new release** → reuse the same bundle → roll out.

Reviews on Play typically take a few days for a new app, and longer for a first release
from a new personal account.

---

## Notes on the signing key

`android/upload-keystore.jks` and `android/key.properties` are both gitignored and exist
only on this machine.

**Back them both up now**, somewhere that is not this laptop — a password manager is the
right place for `key.properties`, since it holds the password in plain text. If the
keystore is lost before Play App Signing is enrolled, the app can never be updated. After
enrolment Google can reset a lost upload key, which is the main reason to accept Play App
Signing in Step 2.
