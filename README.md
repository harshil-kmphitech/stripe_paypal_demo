# stripe_demo

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

flutter version: 3.27.2

\*\*\*\* Stripe payment integration steps:

1. Add Required Dependencies in pubspec.yaml --> flutter_stripe: ^11.4.0

2. Android Changes
   2.1. Change MainActivity.kt
   Path: android/app/src/main/kotlin/MainActivity.kt
   Replace:
   import io.flutter.embedding.android.FlutterActivity
   class MainActivity: FlutterActivity()
   With:
   import io.flutter.embedding.android.FlutterFragmentActivity
   class MainActivity: FlutterFragmentActivity()

   2.2 change all styles.xml
   Replace this:
    <style name="LaunchTheme" parent="@android:style/Theme.Light.NoTitleBar">
    With:
    <style name="LaunchTheme" parent="Theme.AppCompat.Light.NoActionBar">
    And replace this:
    <style name="NormalTheme" parent="@android:style/Theme.Light.NoTitleBar">
    With:
     <style name="NormalTheme" parent="Theme.MaterialComponents">


3. iOS Changes
   3.1 Add Permission in Info.plist
   <key>NSCameraUsageDescription</key>
   <string>We need camera access to scan your card for faster payments.</string>
