# View Email (Flutter)

This repository contains a Flutter app that loads a serialized Protocol Buffers (`.pb`) email from local assets, verifies the email body and attachment using SHA-256, and displays verification status.

A minimal Flutter app implementing the "View Email" practical test:

- Loads a local `assets/sample_email.pb` Protocol Buffers binary file.
- Decodes it into an `EmailMessage`.
- Computes SHA-256 hashes for the body and attached image bytes.
- Shows separate verification badges for body and image.
- Uses Riverpod for state management.
- Supports Dark mode (Bonus)
- Supports Localizations (Bonus)
- Supports viewing attachment, plus download (Extra)

## Run

```bash
flutter pub get
flutter run
```

## Protocol Buffers

Proto schema is in `protos/email_message.proto`.
Generated Dart model is committed under `lib/data/models/protos/email_message.pb.dart` to keep the project self-contained.

## Sample PB file

A sample serialized protobuf message is provided at:

- `assets/sample_email.pb`

If you want to regenerate it, see `tool/generate_sample_email.dart`.

## Packages used

- `flutter_riverpod`: state management
- `protobuf`: Protocol Buffers decoding
- `crypto`: SHA-256 hashing
- `intl` + `flutter_localizations`: localization
