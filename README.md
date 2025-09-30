# community_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


**Features Implemented:**
Collapsible header with hero image using SliverAppBar
Pinned tab bar with Feed/Media/Events sections
Custom scroll view for smooth scrolling experience
Post cards with user info, content, media, and actions
Verified badges and admin labels
Responsive design (tested on 360×800 and 390×844)
Theme-based color and text styling
No third-party UI libraries used

**Tech Stack**
Flutter Version: 3.24.4 (Stable Channel)
Dart Version: 3.5.4
Dependencies: Material Design only (no third-party UI kits)

**Prerequisites**
Flutter SDK 3.24.0 or higher
Dart 3.5.0 or higher
Android Studio / VS Code with Flutter extensions
iOS Simulator / Android Emulator

**Installation Steps
**
Clone the repository
git clone https://github.com/piperfresh/community_feed.git

Install dependencies
flutter pub get

Run the app
flutter run

**Design Specifications**
Responsive Breakpoints

Small: 360×800 (Tested)
Medium: 390×844 (Tested)
No overflows on either device size


**Key Implementation Details**

CustomScrollView with Slivers
Used CustomScrollView for efficient scrolling:
SliverAppBar for collapsible header
SliverPersistentHeader for pinned tab bar
SliverList for feed posts

Responsive Design
Used MediaQuery for responsive sizing
Relative units (percentages) for flexible layouts
Tested on multiple device sizes without overflow

Theme Management
Centralized ThemeData configuration
Color tokens defined as constants
Text styles defined in theme
No hardcoded colors in widgets

**Time Breakdow**n
TaskTime Spent
UI Analysis & Planning 30 mins
CustomScrollView Implementation 3.5 hours
Post Card Component 1 hour
Theme Setup & Styling 45 mins
Responsive Testing 45 mins
Documentation & Screenshots 30 mins
Total~ 7 hours
