import 'package:MARN/features/static_screens/data/models/expansion_model.dart';
import 'package:flutter/material.dart';

const String privacyPolicyLastUpdatedEn = "April 15, 2026";

final List<ExpansionModel> privacyPolicyDataEn = const [
  ExpansionModel(
    icon: Icon(Icons.privacy_tip),
    title: "1. What information do we collect?",
    result:
        "We collect personal information such as your name, email address, "
        "phone number, payment details (for owners), and usage data like "
        "searches, favorites, and messages to improve your experience.",
  ),
  ExpansionModel(
    icon: Icon(Icons.verified_user),
    title: "2. How do we protect your data?",
    result:
        "MARN uses industry-standard encryption (SSL/TLS) for data transmission. "
        "Your passwords are hashed, and we regularly audit our systems "
        "to prevent unauthorized access.",
  ),
  ExpansionModel(
    icon: Icon(Icons.share),
    title: "3. Do we share your information with third parties?",
    result:
        "We only share your data with property owners when you apply for a listing, "
        "or with service providers who help us operate (e.g., hosting, analytics). "
        "We never sell your personal information to anyone.",
  ),
  ExpansionModel(
    icon: Icon(Icons.cookie),
    title: "4. Do we use cookies?",
    result:
        "Yes, we use cookies to remember your login status, save preferences, "
        "and analyze site traffic. You can disable cookies in your browser settings, "
        "but some features may not work properly.",
  ),
  ExpansionModel(
    icon: Icon(Icons.delete_forever),
    title: "5. How can you delete your account?",
    result:
        "Go to Settings > Account > Delete Account. You can also email support@marn.com. "
        "Once deleted, your personal data will be removed within 30 days, "
        "except where we are required to keep records for legal reasons.",
  ),
  ExpansionModel(
    icon: Icon(Icons.update),
    title: "6. How often is this policy updated?",
    result:
        "We update this policy whenever we change how we handle data. "
        "The 'Last Updated' date at the top will always reflect the latest version. "
        "We’ll notify you by email for significant changes.",
  ),
  ExpansionModel(
    icon: Icon(Icons.email),
    title: "7. How can you contact us about privacy?",
    result:
        "Email our Privacy Team at privacy@marn.com or write to: "
        "MARN Privacy, 123 Rental St., Suite 400, Cairo, Egypt. "
        "We respond within 7 business days.",
  ),
  ExpansionModel(
    icon: Icon(Icons.location_on),
    title: "8. Do we collect location data?",
    result:
        "With your permission, we collect your device's approximate location "
        "to show nearby properties and roommate matches. You can disable this "
        "anytime in your device settings.",
  ),
  ExpansionModel(
    icon: Icon(Icons.photo_camera),
    title: "9. Do we access your camera or gallery?",
    result:
        "When you upload profile pictures or property photos, we request "
        "camera/gallery access. We never access these without your action, "
        "and images are stored securely on our servers.",
  ),
  ExpansionModel(
    icon: Icon(Icons.notifications),
    title: "10. How do we use push notifications?",
    result:
        "We send notifications for new matches, messages, application updates, "
        "and saved search alerts. You can customize or disable these in "
        "Settings > Notifications.",
  ),
  ExpansionModel(
    icon: Icon(Icons.analytics),
    title: "11. Do we use analytics tools?",
    result:
        "We use Google Analytics and Firebase Analytics to understand how "
        "users interact with MARN. This helps us improve features and fix bugs. "
        "All analytics data is anonymized.",
  ),
  ExpansionModel(
    icon: Icon(Icons.child_care),
    title: "12. What are our policies for children under 16?",
    result:
        "MARN is not intended for users under 16 years old. We do not knowingly "
        "collect data from minors. If you believe a child has provided us with "
        "personal information, please contact us immediately.",
  ),
  ExpansionModel(
    icon: Icon(Icons.business_center),
    title: "13. How long do we retain your data?",
    result:
        "We keep your personal data as long as your account is active. "
        "After deletion, most data is purged within 30 days. Transaction records "
        "for owners may be kept for up to 7 years for tax/legal compliance.",
  ),
  ExpansionModel(
    icon: Icon(Icons.security),
    title: "14. What happens in case of a data breach?",
    result:
        "We have an incident response plan. If a breach affects your personal data, "
        "we will notify you within 72 hours via email and post a notice on our website. "
        "We also report to relevant authorities as required by law.",
  ),
  ExpansionModel(
    icon: Icon(Icons.translate),
    title: "15. Is this policy available in other languages?",
    result:
        "Currently, our privacy policy is only in English. For Arabic speakers, "
        "we provide a summary translation upon request. The English version "
        "remains the legally binding document.",
  ),
];
