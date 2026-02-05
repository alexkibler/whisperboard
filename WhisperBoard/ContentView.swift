import SwiftUI

struct ContentView: View {
    @StateObject var audioRecorder = AudioRecorder()
    @State private var isProcessing = false
    @State private var statusMessage = "Ready"

    var body: some View {
        VStack(spacing: 20) {
            Text("WhisperBoard")
                .font(.largeTitle)
                .bold()

            Text(statusMessage)
                .font(.headline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)

            if isProcessing {
                ProgressView("Transcribing...")
            } else if audioRecorder.isRecording {
                Button(action: stopRecording) {
                    Image(systemName: "stop.circle.fill")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundColor(.red)
                }
                .overlay(
                    PulseAnimation()
                )
            } else {
                Button(action: startRecording) {
                    Image(systemName: "mic.circle.fill")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundColor(.blue)
                }
            }
        }
        .padding()
        .onOpenURL { url in
            if url.scheme == "alexvoice" {
                startRecording()
            }
        }
    }

    func startRecording() {
        Task {
            if await audioRecorder.checkPermissions() {
                await MainActor.run {
                    statusMessage = "Recording..."
                    audioRecorder.startRecording()
                }
            } else {
                await MainActor.run {
                    statusMessage = "Microphone permission denied."
                }
            }
        }
    }

    func stopRecording() {
        audioRecorder.stopRecording()
        statusMessage = "Processing..."
        isProcessing = true

        Task {
            if let url = audioRecorder.recordingURL {
                do {
                    let text = try await NetworkService.uploadAudio(fileURL: url)
                    await MainActor.run {
                        UIPasteboard.general.string = text
                        statusMessage = "Copied to clipboard!\nYou can now return to your app and paste."
                        isProcessing = false
                    }
                } catch {
                    await MainActor.run {
                        statusMessage = "Error: \(error.localizedDescription)"
                        isProcessing = false
                    }
                }
            } else {
                await MainActor.run {
                    statusMessage = "Error: No recording file."
                    isProcessing = false
                }
            }
        }
    }
}

struct PulseAnimation: View {
    @State private var animate = false

    var body: some View {
        Circle()
            .stroke(Color.red, lineWidth: 4)
            .scaleEffect(animate ? 1.5 : 1)
            .opacity(animate ? 0 : 1)
            .animation(Animation.easeInOut(duration: 1).repeatForever(autoreverses: false), value: animate)
            .onAppear {
                animate = true
            }
    }
}
