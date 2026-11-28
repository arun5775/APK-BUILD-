# TKG Futuristic AI Mixed - Flutter Replica

A Flutter-based replica of the original TKG Futuristic AI Mixed Android app, built from reverse-engineered resources and animations.

## Overview

This replica recreates the UI and features of the original Flutter-based Android app (`com.tnm.rixch1`), including:

- **Custom Material Animations**: Checkbox (166ms), Radio (333ms), Switch with ripple effects
- **Custom Shaders**: Ink sparkle and stretch effect fragment shaders
- **Search View**: Animated search with clear/voice actions
- **Tooltip System**: Hover/long-press tooltips with slide animations
- **Preference UI**: Settings-style list with switches, checkboxes, radios, dropdowns
- **Multi-theme Support**: Light/dark themes matching original app
- **Wakelock**: Screen stay-on capability

## Project Structure

```
replica/
├── android/                 # Android configuration
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml
│   │   │   ├── res/
│   │   │   │   ├── values/colors.xml
│   │   │   │   ├── values/styles.xml
│   │   │   │   ├── drawable/launch_background.xml
│   │   │   │   └── mipmap-*/ic_launcher.png
│   │   └── build.gradle
│   ├── build.gradle
│   └── gradle.properties
├── assets/
│   ├── fonts/MaterialIcons-Regular.otf
│   ├── shaders/
│   │   ├── ink_sparkle.frag
│   │   └── stretch_effect.frag
│   └── packages/wakelock_plus/assets/no_sleep.js
├── lib/
│   ├── main.dart                    # App entry point
│   ├── theme/
│   │   ├── app_colors.dart          # Color definitions
│   │   ├── app_text_styles.dart     # Text styles
│   │   └── app_theme.dart           # ThemeData (light/dark)
│   ├── widgets/
│   │   ├── animated_checkbox.dart   # 166ms morph animation
│   │   ├── animated_radio.dart      # 333ms ring+dot animation
│   │   ├── custom_search_view.dart  # Search with voice/clear
│   │   ├── custom_tooltip.dart      # Hover/long-press tooltips
│   │   └── preference_item.dart     # Settings list items
│   ├── painters/
│   │   └── checkbox_painter.dart    # Custom path morphing
│   └── shaders/
│       └── custom_shaders.dart      # Fragment shader loader
├── test/
│   └── widget_test.dart             # Unit/widget tests
├── integration_test/
│   └── app_test.dart                # Integration tests
└── pubspec.yaml
```

## Key Features Implemented

### 1. Animated Checkbox (166ms)
Based on `res/Ke.xml` and `res/80.xml` vector animations:
- Box-to-checkmark path morphing
- Staggered animations (box scale → checkmark draw)
- Material Design 3 styling

### 2. Animated Radio (333ms)
Based on `res/Ol.xml` and `res/K5.xml`:
- Ring scale animation
- Dot elastic animation
- Material Design 3 styling

### 3. Custom Search View
Based on `res/dO.xml` layout:
- Search icon, text field, clear button, voice button
- 48dp height (matching `abc_search_view_preferred_height`)
- Expandable search dialog

### 4. Custom Tooltip
Based on `res/3A.xml` and animations:
- 200ms fade + slide animation
- 16dp vertical offset (matching `tooltip_y_offset_touch`)
- 16dp horizontal / 6.5dp vertical padding

### 5. Preference System
Based on `res/Iy.xml` layout:
- Leading icons with constrained size
- Title/subtitle with ellipsis
- Trailing widgets (switch, checkbox, radio, dropdown)
- Section headers with dividers

### 6. Custom Shaders
From `assets/flutter_assets/shaders/`:
- `ink_sparkle.frag` - Particle/sparkle effect
- `stretch_effect.frag` - Stretch/distortion effect
- Loaded via `FragmentProgram.fromAsset()`

## Building

### Prerequisites
- Flutter SDK 3.22+
- Android SDK 36
- JDK 17+

### Debug Build
```bash
cd replica
flutter pub get
flutter run --debug
```

### Release Build
```bash
flutter build apk --release
flutter build appbundle --release
```

### Testing
```bash
# Unit tests
flutter test

# Integration tests
flutter test integration_test/app_test.dart
```

## Original App Analysis

The replica was built by analyzing the original APK structure:

- **Package**: `com.tnm.rixch1`
- **App Name**: "TKG Futuristic AI Mixed"
- **Framework**: Flutter (libflutter.so, libapp.so, Dart AOT snapshot)
- **Min SDK**: 24, **Target SDK**: 36
- **Architectures**: arm64-v8a, armeabi-v7a, x86_64
- **Permissions**: INTERNET, ACCESS_NETWORK_STATE, WAKE_LOCK
- **Dependencies**: wakelock_plus, androidx libraries

### Resources Extracted
- 14 animated vector drawables (checkbox, radio, switch transitions)
- 4 layout XMLs (search view, tooltip, preference, dropdown)
- 6 string resources (localized)
- 12 custom styles/themes
- 23 dimension values
- 73 drawable resources (multi-density)
- 2 custom fragment shaders
- Material Icons font

## Customization

### Colors
Edit `lib/theme/app_colors.dart` to change the teal accent color.

### Animations
Modify durations in:
- `animated_checkbox.dart` (166ms default)
- `animated_radio.dart` (333ms default)
- `custom_tooltip.dart` (200ms default)

### Shaders
Replace `assets/shaders/*.frag` with custom GLSL shaders.

## License

This is a reverse-engineered replica for educational purposes. Original app copyright belongs to its respective owners.