// ============================================================
// FILE: README.md
// ============================================================
# SecureVault

SecureVault is a personal file vault that utilizes facial recognition and a PIN fallback for access. All stored files are AES-256 encrypted using Java's built-in JCE.

## Prerequisites
- **Java 17 (LTS)** or higher
- **Python 3.8+**
- **OpenCV and face_recognition** (Python libraries):
  ```bash
  pip install opencv-python face_recognition
  ```

## How to Build
Use Gradle wrapper or standard Gradle installation to build the project.
```bash
./gradlew build
```

## How to Run
```bash
./gradlew run
```

## Setup & First Launch
1. Launch the application.
2. The Setup Wizard will guide you through:
   - Registering your face via your system's webcam.
   - Setting a secure PIN as a fallback mechanism.
3. Once setup is complete, you can import, view, and safely manage your files.

## Architecture & Security Decisions
- **Java 70% / Python 20%**: The core logic, encryption, database, and UI are entirely powered by Java and JavaFX. Python is exclusively used as a standalone subprocess (`scripts/face_lock.py`) strictly for face feature extraction and matching.
- **AES-256-GCM Encryption**: All imported files are encrypted using `AES/GCM/NoPadding`. Every file requires a new, randomly generated 12-byte IV which is prepended to the ciphertext.
- **Local KeyStore**: Cryptographic keys are stored within a local PKCS12 `Vault.keystore` file. The local password is derived from the user's PIN digest. 
- **In-Memory Decryption**: Files are never decrypted back to disk. They are transformed to a `byte[]` in memory and handed directly to components (like JavaFX `ImageView` or PDFBox) for viewing. The byte buffer is strictly zeroed out afterward.
- **Timeout Constraints**: Python face-auth matching has an enforced 15-second Java-managed timeout limit. Inactivity on the JavaFX interface exceeding 60 seconds automatically triggers a vault lock event. Screen capture has been blocked globally using native integrations.
