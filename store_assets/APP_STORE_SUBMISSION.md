# App Store submission pack — THE.EX (com.gathera.app)

Version **1.0.0**, build **6**. iPhone only, portrait only.
Everything below is written to be copied straight into App Store Connect.

---

## 1. App Information

| Field | Value |
|---|---|
| Bundle ID | `com.gathera.app` |
| SKU | `THEEX-IOS-001` |
| Primary language | English (U.S.) |
| Primary category | **Lifestyle** |
| Secondary category | **Education** |
| Content rights | Contains no third-party content |
| Age rating | **12+** (Infrequent/Mild Mature or Suggestive Themes → None; set "Unrestricted Web Access" = No) |

> Age rating note: the app is faith-based with user-to-user chat. Answer **Yes** to
> "Does your app contain user-generated content?" and confirm you have moderation
> plus a way to block users and report content — Apple checks this for any chat feature.

---

## 2. Name & subtitle

**App Name** (30 max) — 27 characters:
```
THE.EX: Purpose & Community
```

**Subtitle** (30 max) — 30 characters:
```
Grow in your God-given purpose
```

---

## 3. Promotional text (170 max) — 137 characters

```
Your community, your teaching, your growth — all in one place. Join MAN.EX or GAL.EX and walk boldly in the purpose you were created for.
```

---

## 4. Description (4000 max)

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

---

## 5. Keywords (100 max) — 92 characters

```
faith,purpose,community,christian,mentorship,identity,growth,women,men,event,teaching,cohort
```

> Do **not** repeat words already in the app name or subtitle — Apple indexes those
> separately, so "THE.EX" and "purpose" are already covered by the title fields.

---

## 6. What's New in This Version

```
Welcome to THE.EX 1.0.

This first release brings your whole community into one app:

• Your private community channels and cohort discussions
• The full event schedule, speaker profiles and session details
• The content library — expert talks, guides and resources
• Announcements and event updates as they happen
• Saved sessions and saved content, kept in your profile
• Monthly and yearly membership, managed in-app

Thank you for being part of the first chapter. We're building this with you.
```

---

## 7. URLs

| Field | Value |
|---|---|
| Privacy Policy URL | `https://claude.ai/artifact/Q1CENqa3Tyxf4tdErmY2d5` |
| Support URL | `https://claude.ai/artifact/XVV8c5zRFCBza7QUY7nuWm` |
| Account Deletion URL | `https://claude.ai/artifact/793oro52hSymv229E29dQ6` |
| Marketing URL | leave blank |

All three pages are written, filled in with Shanique Francis's contact details, and
cross-linked. Nothing is left to complete on them.

**One step before you paste them: make each one public.** They are published private by
default. Open each link, use the page's **Share** menu, switch it to anyone-with-the-link,
then confirm in a private browser window that it loads without signing in. A reviewer who
hits a sign-in wall will reject the submission.

Where each one goes:

- **App Store Connect** — Privacy Policy URL and Support URL are on the App Information
  page. There is no separate deletion field; the deletion page is referenced from the
  review notes and linked from the other two pages.
- **Play Console** — Privacy Policy under *App content &gt; Privacy policy*, and the
  deletion URL under *App content &gt; Data safety &gt; Account deletion*. Google requires
  that as its own field, which is why it is its own page.

## 8. App Review Information — **critical**

The app has **no sign-up flow**: a reviewer cannot get in without credentials from you.
Apps that gate everything behind a login are rejected under **Guideline 2.1** unless a
working demo account is supplied. Fill this in exactly:

- **Sign-in required:** Yes
- **Demo account username:** `<paste the demo account email>`
- **Demo account password:** `<paste the demo account password>`

**Notes field** — copy this in and fill the bracketed parts:

```
DEMO ACCOUNT
Email: <email>
Password: <password>
This account is pre-enrolled in a community and cohort, so all tabs are populated.

HOW TO REVIEW
There is no sign-up screen. Members apply at https://the-ex-web.vercel.app/applynow.html
and are emailed credentials once the community team approves them, so the demo account
above is the only way in.

1. Launch the app and sign in with the demo account above.
2. A three-page branded introduction appears (THE.EX, then your community, then a
   feature overview). Tap "Get Started" on each to reach the main app.
3. The bottom tab bar gives access to Home, Schedule, Community, Updates and Profile.

SUBSCRIPTIONS
Profile > Subscription opens the plans screen. Two auto-renewable subscriptions are
offered: Monthly (US$9.99) and Yearly (US$79.99). Both unlock full community access,
the resource library and live monthly calls. Purchases are handled by StoreKit via
RevenueCat. "Restore Purchases" is available on the same screen, and Terms of Use
and Privacy Policy are linked directly beneath the purchase button.
The demo account already has an active entitlement, so no purchase is needed to
review the gated content.

ACCOUNT DELETION
Profile > Delete Account (last row of the profile menu). The dialog explains what is
removed, asks for the account password to re-authenticate, and deletes the Firebase
Auth user and the Firestore user record. A web route is also available at
https://claude.ai/artifact/793oro52hSymv229E29dQ6 for anyone who cannot sign in.

CONTACT
Shanique Francis
shanique.francis@gmail.com
```

---

## 9. Things to settle before you hit Submit

These are the items most likely to get this build bounced. Work through them in order.

1. **Account deletion — done.**
   Profile now ends with a **Delete Account** row. It opens a dialog that states what is
   removed, warns that an App Store subscription is billed separately and is not
   cancelled by deleting the account, takes the password to re-authenticate (Firebase
   refuses `User.delete()` on a stale session), then deletes the Firestore user document
   and the Auth user and returns to login. A web deletion page backs it up for anyone
   who cannot sign in.

2. **Submit the subscriptions *with* this build.**
   In-app purchases you have configured in App Store Connect are not reviewed
   automatically — on the version page, scroll to "In-App Purchases and Subscriptions"
   and explicitly attach both products to this submission. Each also needs a
   localised display name, description, and a **subscription group** review screenshot.

3. **Subscription metadata on the product itself.**
   Apple requires, per subscription: title, duration, price, and that the app's binary
   shows all of it before purchase. Your plans screen already does this correctly.

4. **App name vs. home-screen name.**
   The icon and all in-app branding say **THE.EX**, but the installed app is labelled
   **Gathera** (`CFBundleDisplayName`). Apple allows this, but it confuses users and
   reviewers. Consider changing the display name to `THE.EX` before archiving.

5. **Distribution certificate.**
   Your keychain has Apple *Development* certificates only — no Apple *Distribution*
   certificate — which is why `flutter build ipa` failed to export earlier. Create one
   in Xcode (Settings > Accounts > Manage Certificates > + > Apple Distribution) under
   team **FBJ5PHS9DX**, then archive and upload from Xcode Organizer.

6. **Content library test data — done.** The placeholder record is gone and
   `07_content_library.png` has been retaken.

7. **Keep the in-app policy text in step with the published one.**
   `Profile > Legal & Policies` renders its own static text and does not link out. Once
   the privacy page is public, either point that screen at the published URL or make
   sure its wording matches, so a reviewer comparing the two does not find a conflict.

---

## 10. App Privacy answers

Based on what the app actually does (Firebase Auth, Cloud Firestore, Firebase Storage,
RevenueCat purchases, image picker, audio recording):

| Data type | Collected | Linked to user | Used for tracking | Purpose |
|---|---|---|---|---|
| Email address | Yes | Yes | No | App Functionality |
| Name | Yes | Yes | No | App Functionality |
| Photos | Yes | Yes | No | App Functionality (profile photo, chat attachments) |
| Audio Data | Yes | Yes | No | App Functionality (voice notes in chat) |
| User Content (messages) | Yes | Yes | No | App Functionality |
| Purchase History | Yes | Yes | No | App Functionality (entitlement checks) |
| User ID | Yes | Yes | No | App Functionality |
| Device ID | Yes | Yes | No | App Functionality (single-device session guard) |
| Crash Data / Diagnostics | No | — | — | — |

**Tracking:** answer **No** to "Do you or your third-party partners use data for
tracking?" — there is no ad SDK or cross-app tracking in this build.

**Encryption:** `ITSAppUsesNonExemptEncryption` is already set to `false` in
`Info.plist`, so App Store Connect will not ask the export-compliance question.

---

## 11. Assets in this folder

```
store_assets/
├── icon/
│   └── AppIcon-1024.png                 1024×1024, RGB, no alpha
└── screenshots/6.9-inch/                all 1320×2868, RGB, no alpha
    ├── 01_welcome_theex.png             THE.EX introduction
    ├── 02_home.png                      Home — countdown, content library, quick actions
    ├── 03_profile.png                   Profile — avatar, name, email, menu
    ├── 04_schedule.png                  Event Schedule — day tabs and sessions
    ├── 05_community.png                 Your Community — channels and sub-groups
    ├── 06_membership.png                Subscription Plans — monthly and yearly
    ├── 07_content_library.png           Content Library listing
    ├── 08_brand.png                     GAL.EX brand introduction
    └── 09_brand2.png                    Welcome aboard — feature overview
```

**Uploading screenshots:** App Store Connect requires the 6.9" set only — it scales
these down for every smaller iPhone automatically. Upload in the order above; the
first three are what most people see in search results, so keep Welcome, Community
and Membership near the front if you reorder.

**Web pages:** the source for the three published pages lives in `docs/` —
`privacy.html`, `support.html` and `delete-account.html`. They are self-contained HTML,
so you can drop them on your own domain later and repoint the store fields without
rewriting anything.

**App icon:** the 1024 icon is uploaded as part of the build (it lives in the asset
catalogue), so there is no separate upload step. `AppIcon-1024.png` is here as your
master copy.
