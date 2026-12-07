/// The text of the Privacy Policy shown under Profile > Legal & Policies.
/// Edit the wording here; the screen draws whatever blocks are listed.
sealed class PolicyBlock {
  const PolicyBlock();
}

class PolicyHeading extends PolicyBlock {
  final String text;
  const PolicyHeading(this.text);
}

class PolicyParagraph extends PolicyBlock {
  final String text;
  const PolicyParagraph(this.text);
}

class PolicyBullets extends PolicyBlock {
  final List<String> items;
  const PolicyBullets(this.items);
}

/// A two-column table: [rows] are (left, right) pairs under [headers].
class PolicyTable extends PolicyBlock {
  final List<String> headers;
  final List<List<String>> rows;
  const PolicyTable({required this.headers, required this.rows});
}

class PrivacyPolicyContent {
  const PrivacyPolicyContent._();

  static const String brandLine = 'THE.EX · MAN.EX · GAL.EX';
  static const String title = 'Privacy Policy';
  static const String dates =
      'Effective 29 September 2026 · Last updated 29 September 2026';
  static const String contactEmail = 'shanique.francis@gmail.com';

  static const List<PolicyBlock> blocks = <PolicyBlock>[
    PolicyParagraph(
      'THE.EX is a membership app for a faith-based community. This policy '
      'explains what the app collects, why it needs each piece, who it is '
      'shared with, and how you get it deleted. It covers the THE.EX iOS and '
      'Android apps, including the MAN.EX and GAL.EX communities inside them.',
    ),
    PolicyHeading('Who we are'),
    PolicyParagraph(
      'THE.EX is operated by Shanique Francis, in Bridgeport, Connecticut, '
      'United States, who is the data controller for the information '
      'described here. For anything in this policy, write to '
      '$contactEmail.',
    ),
    PolicyHeading('What we collect'),
    PolicyParagraph(
      'Your account is created for you by the community team — there is no '
      'public sign-up in the app. Everything below is either given to us when '
      'your account is set up, entered by you afterwards, or produced by '
      'using the app.',
    ),
    PolicyTable(
      headers: <String>['Information', 'Why we hold it'],
      rows: <List<String>>[
        <String>[
          'Name and email address',
          'To identify your account and sign you in',
        ],
        <String>[
          'Password',
          'Held only by Firebase Authentication as a hash. We never see it.',
        ],
        <String>[
          'Profile photo',
          'Shown on your profile and beside your messages, if you add one',
        ],
        <String>[
          'Community and cohort',
          'To place you in MAN.EX or GAL.EX and show the right event content',
        ],
        <String>[
          'Messages, photos and voice notes you send',
          'To deliver them to the community channels you post in',
        ],
        <String>[
          'Saved sessions and saved content',
          'To show your saved items back to you across devices',
        ],
        <String>[
          'Subscription and purchase status',
          'To unlock membership content you have paid for',
        ],
        <String>[
          'Device identifier, platform and session ID',
          'To keep one account signed in on one device at a time',
        ],
      ],
    ),
    PolicyHeading('What we do not collect'),
    PolicyBullets(<String>[
      'No advertising identifiers, ad networks or analytics profiling.',
      'No location data. The app never asks for it.',
      'No contacts, calendar or health data.',
      'No payment card details — see Payments below.',
    ]),
    PolicyHeading('Permissions the app asks for'),
    PolicyParagraph(
      'Each of these is requested only at the moment you use the feature, and '
      'you can refuse. The rest of the app keeps working if you do.',
    ),
    PolicyBullets(<String>[
      'Photo library — to attach a photo to your profile or a message.',
      'Camera — to take a photo for the same purpose.',
      'Microphone — to record a voice note in a community chat.',
    ]),
    PolicyHeading('Payments'),
    PolicyParagraph(
      'Membership is sold as an auto-renewing subscription through the Apple '
      'App Store or Google Play. Your card details go to Apple or Google and '
      'never reach us. We use RevenueCat to check whether your subscription '
      'is active; it receives an anonymous app user ID and the purchase '
      'status tied to it, not your payment details.',
    ),
    PolicyParagraph(
      'Cancelling a subscription is handled in your App Store or Google Play '
      'account settings. Deleting your THE.EX account does not cancel a '
      'subscription — cancel it separately, or you will keep being billed.',
    ),
    PolicyHeading('Who your information is shared with'),
    PolicyParagraph(
      'We do not sell your data and we do not share it for advertising. It '
      'reaches only:',
    ),
    PolicyBullets(<String>[
      'Google Firebase (Authentication, Cloud Firestore, Cloud Storage) — '
          'hosts your account, profile, messages and uploads.',
      'RevenueCat — verifies subscription entitlements.',
      'Apple and Google — process subscription payments.',
      'Other members — anything you post in a community channel is visible '
          'to the other members of that channel, along with your name and '
          'profile photo.',
      'The community team — administrators can see member accounts and '
          'moderate posted content.',
    ]),
    PolicyParagraph(
      'We will also disclose information where the law requires it, or where '
      'it is necessary to protect someone’s safety.',
    ),
    PolicyHeading('Where your information is held'),
    PolicyParagraph(
      'Your data is held by Google Firebase on Google Cloud servers, '
      'primarily in the United States. If you use THE.EX from outside the '
      'United States, your information is transferred there and handled '
      'under United States law, which may give it different protection from '
      'the law where you live. Where data leaves the United Kingdom or '
      'European Economic Area, the transfer relies on the Standard '
      'Contractual Clauses that Google Cloud applies to its customers.',
    ),
    PolicyHeading('How long we keep it'),
    PolicyBullets(<String>[
      'Your account and profile — until you delete your account.',
      'Community messages — messages stay in the channel for the community '
          'record even after you leave, but they are detached from your '
          'account. Ask us if you want specific posts removed.',
      'Purchase records — kept as long as tax and accounting law requires, '
          'typically six years.',
      'Backups — deleted data can persist in encrypted backups for up to 30 '
          'days before it is overwritten.',
    ]),
    PolicyHeading('Deleting your account'),
    PolicyParagraph(
      'In the app: open Profile, scroll to Delete Account, confirm with your '
      'password. Your account, profile and saved items are removed '
      'immediately.',
    ),
    PolicyParagraph(
      'Without the app: use the account deletion request page or email '
      '$contactEmail from your account address. We respond within 30 days.',
    ),
    PolicyHeading('Your rights'),
    PolicyParagraph(
      'Wherever you live, you can ask us for a copy of your data, ask us to '
      'correct it, ask us to delete it, or object to a particular use. Write '
      'to $contactEmail and we will respond within 30 days. There is no '
      'charge, and we will not treat you differently for asking.',
    ),
    PolicyParagraph(
      'If you are in the European Economic Area or the United Kingdom, you '
      'also have the right to restrict processing, to data portability, and '
      'to complain to your national data protection authority. If you are in '
      'a United States state with its own privacy law, such as California or '
      'Connecticut, you have the right to know what we hold, to correct or '
      'delete it, and to appeal a refusal. We do not sell personal '
      'information and we do not share it for targeted advertising, so there '
      'is nothing to opt out of.',
    ),
    PolicyHeading('Children'),
    PolicyParagraph(
      'THE.EX is not for children under 13, and we do not knowingly hold '
      'data about them. Accounts are provisioned by the community team, who '
      'verify membership. If you believe a child’s data is in the app, '
      'contact us and we will remove it.',
    ),
    PolicyHeading('Security'),
    PolicyParagraph(
      'Traffic between the app and our servers is encrypted in transit. '
      'Passwords are hashed by Firebase Authentication and are not readable '
      'by us or by the community team. Access to member records is limited '
      'to administrators who need it. No system is perfectly secure, so '
      'please use a password you do not reuse elsewhere.',
    ),
    PolicyHeading('Changes to this policy'),
    PolicyParagraph(
      'If we change how we handle your information we will update this page '
      'and move the “last updated” date. Significant changes will also be '
      'announced inside the app before they take effect.',
    ),
    PolicyHeading('Contact'),
    PolicyParagraph(
      'Shanique Francis\n'
      'Harlem Ave\n'
      'Bridgeport, CT 06606-4537\n'
      'United States\n'
      '$contactEmail',
    ),
  ];
}
