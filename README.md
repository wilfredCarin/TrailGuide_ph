# TrailGuide PH

**Offline hiking navigation for Philippine trails.**
Find the way to the summit, hear where to turn, and do it all without mobile data.

![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?logo=flutter&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Android%20first-3DDC84?logo=android&logoColor=white)
![Status](https://img.shields.io/badge/status-in%20development-orange)
![Phase](https://img.shields.io/badge/phase-1%20screens-blue)

> *TrailGuide PH is a working title. The final name is still being decided.*

---

## Screenshots

*Add screenshots here once the screens are confirmed running. Save them in `docs/screenshots/` and link them below.*

| Welcome | Home | Trail detail | Live navigation |
|---|---|---|---|
| ![Welcome](docs/screenshots/welcome.png) | ![Home](docs/screenshots/home.png) | ![Trail detail](docs/screenshots/trail-detail.png) | ![Navigation](docs/screenshots/navigation.png) |

---

## What is it?

TrailGuide PH is a mobile app that helps hikers find a trail and follow it to the top, even where there is no signal. Hikers download a map of the area before the hike, then use GPS and spoken directions on the trail. GPS works without mobile data, so the app can keep guiding when Google Maps and other online apps cannot.

## Why build it?

Many popular Philippine hikes have weak or missing coverage in the big trail apps, and the trail itself often has no phone signal at all. A hiker standing at the base of a peak, with no data and no map, has to rely on luck or on whoever is nearby.

The idea started with a simple example: wanting to hike to the top of **Osmeña Peak** in Dalaguete, Cebu, but not knowing the trail and having no signal to look it up. That problem is the premise of the whole app.

*[Add your personal story here: why this matters to you, a hike that inspired it, who it is for.]*

## Features

**Built so far (Phase 1: screens and design)**
- Welcome, log in and sign up screens, with form checks
- Home screen with search, filters and trail cards
- Trail detail screen
- Live navigation screen
- Voice settings screen (voice, speed, off-trail alerts)
- Dashboard and community screens

**Planned**
- Downloadable offline maps
- Live GPS position without mobile data
- Trail following with off-trail warnings
- Spoken turn-by-turn directions with customizable voices
- Accounts and a trail catalog
- Community trails: record, share and browse (a TrailGuide Plus subscription)
- An online AI assistant for trail questions
- iOS version

The screens currently use **sample data** and a **drawn placeholder map**. Real maps, GPS and voice arrive in Phase 2.

## Built with

| Area | Tool |
|---|---|
| App framework | [Flutter](https://flutter.dev) and Dart |
| Editor | Android Studio |
| Version control | Git and GitHub |
| Planned maps | MapLibre with OpenStreetMap data |
| Planned voice | The phone’s built-in text-to-speech (`flutter_tts`) |
| Planned backend | Supabase (PostgreSQL with PostGIS) |
| Planned subscriptions | Google Play and App Store billing, via RevenueCat |

## How it was built

1. **Planning.** The idea, features, tech choices, costs and legal checklist were worked out first, with the help of the AI assistant Claude.
2. **Design.** A mockup of nine screens set the look: forest green and cream, with a gold highlight for paid features.
3. **Code.** The screens were written in Flutter, organized into separate files for models, widgets, screens and services. Abstract classes and interfaces (`TrailRepository`, `VoiceGuide`) make it easy to swap sample data for real data later.
4. **Tracking.** Progress is tracked by phase in a spreadsheet, from setup (Phase 0) to launch (Phase 5).

*[Edit this section to describe your own process in your own words.]*

## Timeline

| When | What |
|---|---|
| Dec 16, 2026 | Idea and development setup (Android Studio, Flutter, Git) |
| Dec 17, 2026 | Design mockup and the first Flutter screens |
| Dec 18, 2026 | First runs on the Android emulator, progress tracker |
| Next | Finish and test Phase 1, then start Phase 2 (offline maps and GPS) |

## Roadmap

- [x] **Phase 0:** Setup and tools
- [ ] **Phase 1:** Screens and design *(in progress)*
- [ ] **Phase 2:** Core offline hiking: maps, GPS, trail following, voice
- [ ] **Phase 3:** Accounts and backend
- [ ] **Phase 4:** Community trails and Plus subscription
- [ ] **Phase 5:** AI assistant, iOS and launch

## Project structure

```
lib/
  main.dart
  core/       colors, theme, navigation helper, app services, validators
  models/     Trail, CommunityTrail, HikeStats, OfflineMap, VoiceOption
  data/       TrailRepository (interface) and SampleTrailRepository
  services/   VoiceGuide (interface) and SilentVoiceGuide
  widgets/    reusable buttons, cards, fields and the map drawing
  screens/    all screens and tabs
```

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an editor such as Android Studio.

```
git clone https://github.com/YOUR-USERNAME/YOUR-REPO-NAME.git
cd YOUR-REPO-NAME
flutter pub get
flutter run
```

To preview quickly in a browser instead of a phone: `flutter run -d chrome`.

## Data and attribution

Map data will come from [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors, licensed under the ODbL. Trail data will be recorded or contributed with permission. Data from other trail apps is not copied.

## Safety

TrailGuide PH is a **guide only**. Always check weather and trail conditions, tell someone your plan, and use a registered local guide where one is required. Do not rely on an app as your only navigation.

## Contributing

This is an early personal project. Ideas and feedback are welcome through GitHub Issues.

## License

*Not decided yet. A license will be added before the code is opened for reuse.*

## Author

*Wilfred John R. Carin*, LinkedIn: www.linkedin.com/in/wilfred-john-carin-68a671207