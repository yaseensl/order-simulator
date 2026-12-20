# Order Simulator

![Order Simulator](lib/images/order%20simulator%20logo.png)

Order Simulator is a cross-platform mobile application designed to help English-language learners build confidence when ordering food and drinks. The app combines simulated restaurant menus, interactive shopping carts, English translation, and sentence practice in a single interface.

## Features

- **Restaurant Simulation:** Browse Starbucks and In-N-Out inspired menus with product images, categories, and prices.
- **Order Customization:** Select drink sizes, add or remove items, and review order totals.
- **Sentence Generation:** Convert selected cart items into English ordering phrases using predefined templates.
- **Language Translation:** Translate text into English with automatic source-language detection.
- **Practice Notes:** Create, edit, search, sort, and delete practice sentences.
- **User Profiles:** Set language preferences and manage a local demo profile.

## Technical Overview

The application uses Flutter's widget-based architecture, with separate modules for restaurant menus, user onboarding, translation, and sentence practice. Provider and ChangeNotifier manage cart state and dynamically update the interface as orders change. Translation requests are debounced to reduce unnecessary network calls.

## Getting Started

### Prerequisites

- Flutter SDK
- Compatible Dart 3.x SDK (3.0.5 or later, below 4.0.0)
- Android emulator, iOS simulator, or supported physical device
- Internet connection for dependencies and translation

### Installation

```bash
git clone https://github.com/yaseensl/order-simulator.git
cd order-simulator
flutter pub get
flutter run
```

To run static analysis:

```bash
flutter analyze
```

## Project Structure

| Directory | Purpose |
|---|---|
| `lib/login/` | User onboarding |
| `lib/main_pages/` | Restaurant selection, translation, and profiles |
| `lib/starbucks/` | Coffee menu and order customization |
| `lib/in_n_out/` | Restaurant menu and cart management |
| `lib/sentence_generator/` | Sentence practice and note editing |
| `lib/assets/` | Application assets and fonts |
| `lib/images/` | Logos and images |

## Future Improvements

- Speech recognition and pronunciation practice
- Conversational ordering exercises
- Persistent practice history
- Authenticated cloud synchronization
- Automated unit and widget testing

## About the Simulation

This application is an independent educational project and is not affiliated with Starbucks or In-N-Out. No real orders or payments are processed.

Demo profiles, carts, and notes are stored in memory. Translation requires an internet connection and sends entered text to an external service. Firebase and ChatGPT integrations remain experimental and are not enabled in the demo.

**Technologies:** Flutter, Dart, Provider, ChangeNotifier, Material Design, Google Translator, Git, GitHub. Firebase and ChatGPT SDK are included as experimental integrations.
