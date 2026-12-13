# Global Study AI — Assignment 2: User Interface and Navigation

**Course:** Mobile Application Development  
**Framework:** Flutter / Dart  
**Platform:** Android

## Student details

| Order | Student | Registration number |
|---:|---|---|
| 1 | **Zaneera Shah** | **B24S0371CS020** |
| 2 | **Shazia Sattar** | **B24S0290CS043** |

Shazia Sattar's registration number is transcribed from the Assignment 1 title page. Zaneera Shah's registration number is the one supplied for this Assignment 2 update.

## 1. Updated screen flow

Home → Results → Details → Saved → Tracker / Roadmap. Home → Preferences. Bottom navigation provides Home, Saved and Roadmap. Back navigation returns to the previous screen in the Navigator stack.

## 2. Screens implemented

| Screen | Purpose and implemented UI |
|---|---|
| Home | Welcome panel, scholarship search, featured opportunity cards and bottom navigation. |
| Preferences | Academic qualification, GPA/CGPA, field, degree level and preferred country form with GPA validation and visible error states. |
| Results | Searchable opportunity list, degree chips, country filter, funding-type filter and empty state. |
| Details | Programme information, institution, country, degree, eligibility, funding, deadline and Save/Remove action. |
| Saved | Saved opportunity list with remove and open-details actions; includes an empty state. |
| Tracker / Roadmap | Progress indicator, six-task checklist and personal notes. |

## 3. Navigation

- Home search / Explore all → Results.
- Select a result card → Details.
- Save / remove a programme in Details → Saved list state.
- Home settings icon → Preferences.
- Bottom tabs → Home, Saved and Roadmap.
- App-bar back navigation returns to the previous Navigator route.

## 4. Reusable components

AppHeader, PrimaryButton, OpportunityCard, FundingChip, InfoChip, SectionTitle, EmptyState, DetailRow and DropdownMenuField. The shared card, header, primary action, chip and form-field widgets are reused across screens.

## 5. Style guide and UI quality

- Navy: #183653
- Teal: #167D89
- Background: #F1F5F8
- Material 3 controls, white rounded cards, consistent spacing and readable typography.
- Scrollable screen layouts support different viewport heights; primary actions and form controls use standard touch-friendly Flutter controls. Empty list/results and GPA validation states are implemented.

## 6. Tools and version control

Flutter, Dart, GitHub, GitHub Actions, FlutLab and ChatGPT (AI-assisted code/report drafting and review). Source, tests, documentation and the Android APK build workflow are maintained in:

https://github.com/zaneerashah74/Global-Study-AI

The GitHub Actions workflow generates Android platform scaffolding on a hosted runner, runs `flutter analyze` and `flutter test`, captures Flutter widget screenshots, builds a release APK and uploads downloadable artifacts.

## 7. Contribution table

| Member | Contribution / assigned responsibility |
|---|---|
| **Zaneera Shah — B24S0371CS020** | Requirement and usability review, sample-data checking, test documentation, repository coordination and build verification. |
| **Shazia Sattar — B24S0290CS043** | Flutter interface and navigation responsibilities carried forward from the Assignment 1 team plan; review of screen design and project coordination. |

## 8. Scope, testing and evidence

The application uses hard-coded sample opportunity records and temporary in-memory interactions only. Preferences, saved items and roadmap notes are demonstrative and are not persisted after the app process ends. A database, REST API, authentication and persistent notifications are outside Assignment 2 and are deferred to Assignment 3.

Programme deadlines in the sample records are now stated as “Check current annual call” or “Varies by programme” rather than asserting unverified dates. Eligibility, awards and application dates must be checked on the linked official programme information before real-world use.

Automated widget tests cover the Home navigation shell, Preferences GPA validation, search-to-results-to-details navigation, country/funding filters and Roadmap checklist. A separate GitHub Actions test produces six Flutter-rendered screen captures (one per screen). These are screenshots of the Flutter widget tree in a phone-sized test viewport, not photographs or recordings from a physical Android handset.

## 9. Remaining hand-in item

The course brief also requires a 1–2 minute screen recording walking through all screens and navigation paths. The recording must be made from the running Android app and submitted with the PDF and GitHub link.
