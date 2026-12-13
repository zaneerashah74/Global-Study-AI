# Build the Android APK using GitHub Actions

The repository contains the Android APK build workflow at .github/workflows/build-android-apk.yml.

1. Open the repository's **Actions** tab.
2. Select **Build Global Study AI Android APK**.
3. Select **Run workflow** if a run has not already started automatically.
4. Open the latest run and wait for the build job to finish successfully.
5. Download the artifact named **Global-Study-AI-release-apk**.
6. Extract the downloaded ZIP. The Android package is app-release.apk.

The workflow runs on a GitHub-hosted Ubuntu runner, installs Java and Flutter, generates Android platform scaffolding, resolves packages, runs static analysis and widget tests, builds the release APK and uploads it as an Actions artifact.

A compiled APK is not included in the Git repository. The APK becomes available only after the hosted build succeeds. If the workflow fails, inspect its build log and resolve the reported error before distributing the APK.
