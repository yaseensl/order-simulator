# Order Simulator

Flutter/Dart educational demo for practicing food ordering in English. Simulated Starbucks and In-N-Out menus, Provider-backed carts, text translation, and editable order practice notes. No real purchases or payments. Not affiliated with either restaurant.

## Run locally

Install Flutter and a supported device/emulator. From the project root:

```sh
flutter pub get
flutter analyze
flutter run
```

The demo now starts without Firebase or an API key. Profiles, carts and notes are held in memory only. Translation is network-dependent and sends entered text to the translation service; do not enter sensitive data. Cart-to-note generation uses deterministic English templates, not AI. Existing Firebase and ChatGPT prototype files are retained as historical code, not enabled in the demo. Do not add private API keys to client applications.

The original project uses older dependencies; use a compatible Flutter 3.x SDK if dependency resolution fails. Review Firebase rules and add authentication before enabling any cloud writes.

## Test manually

- Enter a demo name and two languages; search stores.
- Browse both menus, choose a drink size, add/remove items and verify totals.
- Generate order sentences from nonempty carts, then edit/search/delete notes.
- Translate text, clear input and test network failure.
- Edit a local profile and log out.

Restaurant names, logos and menu imagery are used for an educational simulation. Check permission to redistribute third-party assets before public distribution.
