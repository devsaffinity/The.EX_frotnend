# Production submission — do these in order

App **Gathera** &middot; Apple ID **6766537087** &middot; bundle `com.gathera.app` &middot; team **FBJ5PHS9DX** (Shanique Francis)
Submitting **version 1.0.0, build 9**, which is uploaded and processing. Steps 0 and 1 are done;
your part starts at **Step 3**.

Everything you need to paste is in this one file. Work top to bottom.

---

## Steps 0 and 1 — Certificate and upload: DONE

Build **1.0.0 (9)** was signed and uploaded to App Store Connect on 5 October 2026.
Builds 7 and 8 were rejected by Apple's automated validation with **ITMS-91061:
Missing privacy manifest**, because `connectivity_plus` ships no
`PrivacyInfo.xcprivacy`. The package was unused anywhere in the app, so it was
removed outright rather than upgraded. Build numbers 7 and 8 are burned and cannot
be reused.
Apple's own confirmation: `Uploaded Runner` / `Upload succeeded` / `** EXPORT SUCCEEDED **`.

Once Shanique Francis's Admin account was signed in to Xcode, `xcodebuild -exportArchive`
with `-allowProvisioningUpdates` created the distribution signing identity and the App
Store provisioning profile itself, signed the archive and uploaded it in one pass. Nothing
was left in the local keychain, because Xcode used cloud-managed signing — that is normal
and nothing needs fixing.

To repeat this for a future build, after bumping the version in `pubspec.yaml`:

```
cd /Users/talha/gathera
flutter build ios --release --no-codesign
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner -configuration Release \
  -destination 'generic/platform=iOS' \
  -archivePath "$HOME/Library/Developer/Xcode/Archives/$(date +%F)/Gathera.xcarchive" \
  archive DEVELOPMENT_TEAM=FBJ5PHS9DX
xcodebuild -exportArchive \
  -archivePath "$HOME/Library/Developer/Xcode/Archives/$(date +%F)/Gathera.xcarchive" \
  -exportOptionsPlist ios/ExportOptions.plist \
  -exportPath /tmp/export -allowProvisioningUpdates
```

Processing takes 5–30 minutes. The build shows as *Processing* in TestFlight until ready,
and cannot be attached to a version before then.

**Start your part at Step 3.**

---

## Step 2 — Answer the TestFlight compliance prompt

When build 7 finishes processing, TestFlight may ask about encryption. Answer **No** —
the app uses only standard HTTPS. `ITSAppUsesNonExemptEncryption` is already set to
`false` in `Info.plist`, so this prompt should be skipped automatically.

---

## Step 3 — Create the App Store version

App Store Connect → **Gathera** → **Distribution** → **+ Version or Platform** → **iOS**.
Enter version number:

```
1.0.0
```

---

## Step 4 — Paste the listing

### Promotional Text (170 max)

```
Your community, your teaching, your growth — all in one place. Join MAN.EX or GAL.EX and walk boldly in the purpose you were created for.
```

### Description (4000 max)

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

### Keywords (100 max)

```
faith,purpose,community,christian,mentorship,identity,growth,women,men,event,teaching,cohort
```

### What's New in This Version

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

### Support URL

```
https://claude.ai/artifact/XVV8c5zRFCBza7QUY7nuWm
```

### Marketing URL

Leave blank.

---

## Step 5 — Upload the screenshots

This app's record only offers the **iPhone 6.5" Display** slot in the iPhone tab, which
takes 1242 × 2688 or 1284 × 2778. Apple requires one iPhone size and scales it for every
other device, so filling 6.5" is complete on its own.

Drag all nine from:

```
/Users/talha/gathera/store_assets/screenshots/6.5-inch/
```

These are 1284 × 2778. The 6.9" originals (1320 × 2868) are kept alongside in
`screenshots/6.9-inch/` for if that slot ever appears, or for the Play Store, which
accepts any reasonable size.

They upload in filename order, which is the order they should appear:

| # | File | Shows |
|---|---|---|
| 1 | `01_welcome_theex.png` | THE.EX introduction |
| 2 | `02_home.png` | Home — countdown, content library, quick actions |
| 3 | `03_profile.png` | Profile — avatar, name, email, menu |
| 4 | `04_schedule.png` | Event Schedule — day tabs and sessions |
| 5 | `05_community.png` | Your Community — channels and sub-groups |
| 6 | `06_membership.png` | Subscription Plans — monthly and yearly |
| 7 | `07_content_library.png` | Content Library listing |
| 8 | `08_brand.png` | GAL.EX brand introduction |
| 9 | `09_brand2.png` | Welcome aboard — feature overview |

All are 1284 × 2778, RGB, no alpha. No app preview video is needed.

---

## Step 6 — Attach the subscriptions to this submission

**Skip this and the app ships without working purchases.** Configured products are not
reviewed unless you attach them to a version.

1. On the version page, scroll to **In-App Purchases and Subscriptions**.
2. Click the **+** and tick both the monthly and yearly products.
3. Open each product and confirm it has a localised **display name** and **description**.
4. The **subscription group** needs one **review screenshot**. Use:
   `store_assets/screenshots/6.5-inch/06_membership.png`

---

## Step 7 — General App Information

| Field | Value |
|---|---|
| Primary category | Lifestyle |
| Secondary category | Education |
| Content rights | Contains no third-party content |

### Privacy Policy URL

```
https://claude.ai/artifact/Q1CENqa3Tyxf4tdErmY2d5
```

Before pasting: open the link, use the page's **Share** menu, set it to anyone-with-the-link,
and confirm it loads in a private browser window. A reviewer hitting a sign-in wall is an
automatic rejection. The support URL in Step 4 needs the same check.

---

## Step 8 — Age rating

Click **Edit** next to Age Rating and answer:

- Everything on the violence, sexual content, drugs, gambling and horror lists: **None**.
- **Unrestricted Web Access**: **No**.
- **Does your app contain user-generated content?**: **Yes** — the app has community chat.

Answering yes to user-generated content means Apple expects moderation, a way to block
another member, and a way to report content. The app has no in-app block or report control,
so say in the review notes (Step 9) that moderation is handled by the community team and
reports go through Help & Support. If review pushes back, that is the thing they will ask
for.

Expected result: **12+**.

---

## Step 9 — App Review Information

The app has no sign-up, so a reviewer cannot get in without credentials. Apps that gate
everything behind a login are rejected under Guideline 2.1 unless a working demo account is
supplied.

- **Sign-in required**: Yes
- **User name**: `<demo account email>`
- **Password**: `<demo account password>`

Use a dedicated demo account rather than a personal one — the reviewer will post messages
and open everything in it. It must be pre-enrolled in a community and cohort so every tab
has content, and it should already have an active entitlement so the paid content is
visible without a purchase.

### Notes

```
DEMO ACCOUNT
The account above is pre-enrolled in a community and cohort, so all tabs are populated,
and it has an active entitlement so the membership content is visible without purchasing.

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
RevenueCat. "Restore Purchases" is on the same screen, and Terms of Use and Privacy
Policy are linked directly beneath the purchase button.

ACCOUNT DELETION
Profile > Delete Account, the last row of the profile menu. The dialog explains what is
removed, asks for the account password to re-authenticate, then deletes the Firebase
Auth user and the Firestore user record. A web route is also published at
https://claude.ai/artifact/793oro52hSymv229E29dQ6 for anyone who cannot sign in.

USER-GENERATED CONTENT
Community channels are private to enrolled members and are moderated by the community
team, who can remove posts and revoke accounts. Members report content through
Profile > Help & Support.

CONTACT
Shanique Francis
shanique.francis@gmail.com
```

---

## Step 10 — App Privacy

App Store Connect → **App Privacy** → **Edit**. Answer **Yes** to data collection, then
tick these. For every one: **linked to the user = Yes**, **used for tracking = No**,
purpose **App Functionality**.

| Category | Data type |
|---|---|
| Contact Info | Email Address, Name |
| User Content | Photos or Videos, Audio Data, Other User Content |
| Identifiers | User ID, Device ID |
| Purchases | Purchase History |

Do **not** tick Location, Contacts, Browsing History, Search History, Diagnostics or
Advertising Data — none are collected.

Final question, **"Do you or your third-party partners use data for tracking purposes?"** →
**No**. There is no ad SDK in the build.

---

## Step 11 — Submit

1. **Build**: click **+** next to Build and pick **1.0.0 (9)**.
2. **Version Release**: *Automatically release this version* (or set a date).
3. **Export Compliance**: should not be asked. If it is, answer **No**.
4. **Add for Review** → **Submit to App Review**.

First reviews typically take 24–48 hours.

---

## If it comes back rejected

The three most likely reasons, in order:

1. **Guideline 2.1 — demo account doesn't work.** Test the credentials on a fresh device
   before submitting. This is the single most common rejection for login-gated apps.
2. **Guideline 1.2 / 5.1.1 — user-generated content.** If they want an in-app block and
   report control, it has to be built. Reply in Resolution Center first; sometimes the
   moderation explanation is accepted.
3. **Guideline 3.1.2 — subscription metadata.** Usually means a product is missing its
   description or the group is missing its review screenshot. Fix in the product, no new
   build needed.

Metadata rejections do not need a new build. Only a code change does.

---

## One warning from the upload

Apple accepted the build but returned:

> Deployment target too low. Your app targets iOS 13.0. Starting in April 2027, iOS apps
> must target 15.0 or later to be uploaded to App Store Connect or submitted for distribution.

This does not block this submission. It becomes a hard blocker in **April 2027**, so raise
`IPHONEOS_DEPLOYMENT_TARGET` to 15.0 before then. Doing it now is a one-line change in the
Xcode project plus a `pod install`, but it drops support for iOS 13 and 14 devices, so it
is a product decision rather than a cleanup.
