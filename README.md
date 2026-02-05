# WhisperBoard

WhisperBoard is a custom iOS Keyboard that offloads voice-to-text to a self-hosted OpenAI-compliant Whisper server.

## Prerequisites

- Xcode 15+
- iOS 17+
- A self-hosted Whisper server (compatible with OpenAI API `POST /v1/audio/transcriptions`).

## Setup Instructions

### 1. Create Xcode Project
1. Open Xcode and create a new **App** project.
2. Name it `WhisperBoard`.
3. Organization Identifier: `com.alex`.
4. Interface: SwiftUI.
5. Language: Swift.

### 2. Add Keyboard Extension
1. In Xcode, go to **File > New > Target**.
2. Select **Custom Keyboard Extension**.
3. Name it `WhisperBoardKeyboard`.
4. (Optional) Activate the scheme when asked.

### 3. Add Dependencies
1. Select the Project in the Project Navigator.
2. Go to **Package Dependencies**.
3. Click `+` and add `https://github.com/KeyboardKit/KeyboardKit.git`.
4. Add the `KeyboardKit` product to the `WhisperBoardKeyboard` target.

### 4. Install Source Files
Copy the generated source files into your project folders, replacing existing ones:

**WhisperBoard (Main App)**
- `WhisperBoardApp.swift` -> `WhisperBoard/`
- `ContentView.swift` -> `WhisperBoard/`
- `AudioRecorder.swift` -> `WhisperBoard/`
- `NetworkService.swift` -> `WhisperBoard/`
- `Info.plist` -> `WhisperBoard/` (Update the Project settings Info tab or replace the file physically)

**WhisperBoardKeyboard (Extension)**
- `KeyboardViewController.swift` -> `WhisperBoardKeyboard/`
- `Info.plist` -> `WhisperBoardKeyboard/` (Ensure `RequestsOpenAccess` is YES)

### 5. Configuration
1. **URL Types**: In the Main App Target -> Info -> URL Types, add a URL Scheme `alexvoice`. (Already in `Info.plist`).
2. **Microphone**: Ensure `NSMicrophoneUsageDescription` is in the Main App `Info.plist`.
3. **Open Access**: In the Extension `Info.plist`, ensure `RequestsOpenAccess` is `YES`.

### 6. Server Configuration
1. Open `WhisperBoard/NetworkService.swift`.
2. Update `serverURL` to point to your self-hosted Whisper instance.
3. Update `apiKey` if required.

## Usage
1. Build and run the Main App on your device.
2. Grant Microphone permission when prompted (or when you first tap Record).
3. Go to **Settings > General > Keyboard > Keyboards > Add New Keyboard...** and add **WhisperBoard**.
4. Tap **WhisperBoard** in the list and toggle **Allow Full Access** (Required to open the main app).
5. Open any app (e.g., Messages).
6. Switch to the WhisperBoard keyboard.
7. Tap the **Mic** button.
   - This opens the Main App.
   - Recording starts automatically (or tap Record).
   - Tap Stop when done.
   - Text is transcribed and copied to clipboard.
8. Use the breadcrumb to return to Messages.
9. Tap **Paste from Whisper** on the keyboard toolbar.
