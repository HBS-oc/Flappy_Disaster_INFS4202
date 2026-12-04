# flappy_disaster

## Pre-install dependencies:

Run the following commands in your console for the directory:

```bash
flutter pub get firebase_core
flutter pub get cloud-firestore
```

## 1. Add the following to pubsec.yaml:
```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/
  fonts:
    - family: Pix
      fonts:
        - asset: assets/PressStart2P-Regular.ttf
```
## 2. Download the assets folder and its contents and add it to the base directory

## 3. If you run into any issues during runtime just delete the build folder and run again using "flutter run"

```bash
flutter clean
flutter pub get
flutter run
```
