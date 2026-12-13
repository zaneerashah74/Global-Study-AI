# Global Study AI — Assignment 2

Flutter/Dart Android application prototype based on the approved Assignment 1 concept.

## Student details
1. **Zaneera Shah** — Registration No. **B24S0371CS020**
2. **Shazia Sattar** — Registration No. **B24S0290CS043**

## Repository
https://github.com/zaneerashah74/Global-Study-AI

## Screens
Home, Preferences, Results, Details, Saved, and Tracker/Roadmap.

## Run locally
Install Flutter, then run:
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Android APK
The GitHub Actions workflow creates the Android platform project on a hosted runner, runs static analysis and widget tests, captures the six Flutter screens, and builds a release APK. Open **Actions** and select the latest **Build Global Study AI Android APK** run. Download:
- `Global-Study-AI-release-apk` — Android APK ZIP artifact (extract to get `app-release.apk`)
- `Global-Study-AI-screen-captures` — six Flutter widget-rendered screen captures

## Assignment 2 scope
The interface uses static, hard-coded sample records and temporary in-memory interactions. It does not use a database, REST API, authentication or persistent storage. These belong to Assignment 3. Demonstration deadline fields say to check the current official call; requirements and deadlines must be verified with the official programme source.

## Navigation
Home → Results → Details → Saved → Tracker / Roadmap. Home → Preferences. Bottom navigation provides Home, Saved and Roadmap.

## Reusable components
AppHeader, PrimaryButton, OpportunityCard, FundingChip, InfoChip, SectionTitle, EmptyState, DetailRow and DropdownMenuField.

## Style guide
Navy `#183653`, teal `#167D89`, background `#F1F5F8`, Material 3, white rounded cards, consistent spacing and touch-friendly controls.

## Team responsibilities
- **Zaneera Shah:** requirement review, sample-data verification, usability review, test documentation and repository/build coordination.
- **Shazia Sattar:** Flutter interface and navigation work, based on the responsibilities recorded in Assignment 1.

## Tools and AI disclosure
Flutter, Dart, GitHub, GitHub Actions, FlutLab and ChatGPT-assisted code/report drafting and review.

## Submission reminder
Assignment 2 also requires a 1–2 minute screen recording showing all screens and navigation paths. Use the script in `docs/VIDEO_WALKTHROUGH_SCRIPT.md`. The PDF uses Flutter-rendered screen captures from the widget test viewport, not a physical-device recording.
