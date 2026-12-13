# Global Study AI — Assignment 2: User Interface and Navigation

**Course:** Mobile Application Development  
**Framework:** Flutter / Dart  
**Platform:** Android  
**Students:** Shazia Sattar and Zaneera Shah

## 1. Updated screen flow

Home → Results → Details → Saved → Tracker / Roadmap. Home → Preferences. Bottom navigation provides Home, Saved and Roadmap. Back navigation returns to the previous screen in the Navigator stack.

## 2. Screens implemented

| Screen | Purpose and implemented UI |
|---|---|
| Home | Welcome panel, scholarship search, featured opportunity cards and bottom navigation. |
| Preferences | Academic qualification, GPA/CGPA, field, degree level and preferred country form with GPA validation. |
| Results | Searchable opportunity list, degree filters and empty state. |
| Details | Programme information, institution, country, degree, eligibility, funding, deadline and Save/Remove action. |
| Saved | Saved opportunity list with remove and open-details actions. |
| Tracker / Roadmap | Progress indicator, six-task checklist and personal notes. |

## 3. Reusable components

AppHeader, PrimaryButton, OpportunityCard, FundingChip, InfoChip, SectionTitle, EmptyState, DetailRow and DropdownMenuField.

## 4. Style guide and tools

- Navy: #183653
- Teal: #167D89
- Background: #F1F5F8
- White rounded cards, Material icons, consistent spacing and touch-friendly controls.
- Tools: Flutter, Dart, GitHub, GitHub Actions, FlutLab and ChatGPT (AI-assisted code/report drafting).

## 5. Contribution table

| Member | Contribution |
|---|---|
| Shazia Sattar | Flutter interface implementation, navigation and project coordination. |
| Zaneera Shah | Requirement review, sample-data verification, usability review and test documentation. |

## 6. Scope and limitations

The application uses hard-coded sample opportunities and temporary in-memory interactions. The preferences form, saved list and roadmap are demonstrative; nothing persists after the app process ends. A database, API integration, authentication and persistent notifications are outside Assignment 2 and are deferred to Assignment 3.

Some dates and eligibility information in sample opportunities are placeholders for interface demonstration. Users must verify current programme details on official sources.

## 7. Test and demonstration evidence

Automated widget tests cover the Home navigation shell, Preferences GPA validation, search-to-results-to-details navigation and Roadmap checklist. GitHub Actions runs Flutter static analysis, widget tests and creates a release APK.

The accompanying PDF report has six illustrative screen mockups. They are not screenshots captured from a running Android device/emulator. For final submission, capture actual runtime screenshots and record a 1–2 minute walkthrough of all six screens.
