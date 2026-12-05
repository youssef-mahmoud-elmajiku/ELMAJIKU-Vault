# ELMAJIKU Vault

An offline-first encrypted vault for personal files, built in Flutter. Arabic-first, right-to-left interface, dark theme by default. Everything is encrypted on the device before it is written to storage.

## What works today

- Create a vault with a password, then unlock it later.
- Browse stored files, and open images, video and audio in an in-app viewer.
- Mark files as favourites, search them, move them to trash, and delete them for good.
- Settings screen. The whole interface is RTL.

## How the encryption works

The design lives in `lib/core/crypto/crypto_service.dart`, `lib/core/security/key_management_service.dart` and `lib/features/files/files_provider.dart`.

1. The password is stretched with **Argon2id** (3 iterations, 64 MB memory, parallelism 2, 32-byte output) into a key-encryption key.
2. A random 256-bit **master key** is generated per vault and wrapped with that key-encryption key.
3. Only the wrapped master key and the salt are persisted, in platform secure storage through `flutter_secure_storage` (Keychain on iOS, Keystore-backed on Android).
4. The master key is held in memory only while the vault is unlocked and never written to disk in the clear.
5. Each imported file gets its own random **file encryption key**. The file is encrypted in chunks with **AES-256-GCM**, and that per-file key is itself encrypted with the master key before it is stored next to the file entry.
6. Encrypted blobs use the layout `nonce (12 bytes) + ciphertext + MAC (16 bytes)`.
7. The local index is a Drift/SQLite database with generated DAOs for files and trash.

## Stack

Flutter and Dart 3, Riverpod for state, go_router for navigation, drift with sqlite3_flutter_libs for local storage, `cryptography` for AES-GCM and Argon2id, `flutter_secure_storage` for key material, plus file_picker, video_player and audioplayers for media.

## Screens

`splash → welcome → create vault → unlock → dashboard → files → viewer → trash → settings`, registered in `lib/main.dart`.

## Not implemented yet

- **Biometric unlock.** The unlock screen shows a fingerprint button, but its handler is still a `TODO` and no biometric package is included. Password unlock is the only working path right now.
- Import from other apps or cloud providers, sharing and export flows.
- Any test beyond Flutter's default `widget_test.dart` scaffold.

## Running it

```bash
flutter pub get
flutter run
```

Android, iOS, macOS, Windows and web shells are all present. The app targets Android first.

## Name

The Dart package is `elmajiku_vault`; the app displays as **ELMAJIKU Vault**.
