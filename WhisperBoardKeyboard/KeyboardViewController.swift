import UIKit
import SwiftUI
import KeyboardKit

class KeyboardViewController: KeyboardInputViewController {

    override func viewWillSetupKeyboard() {
        super.viewWillSetupKeyboard()

        // Setup the keyboard with the custom SwiftUI view
        setup(with: KeyboardView(controller: self))
    }
}

struct KeyboardView: View {

    unowned var controller: KeyboardInputViewController

    var body: some View {
        VStack(spacing: 0) {
            // Custom Toolbar
            HStack(spacing: 15) {
                Button(action: openApp) {
                    Label("Record", systemImage: "mic.fill")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)

                Button(action: pasteText) {
                    Label("Paste from Whisper", systemImage: "doc.on.clipboard")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .tint(.blue)
            }
            .padding(.horizontal)
            .padding(.vertical, 5)
            .background(Color(.systemGray6))

            // Standard KeyboardKit System Keyboard
            SystemKeyboard(
                controller: controller
            )
        }
    }

    func openApp() {
        guard let url = URL(string: "alexvoice://") else { return }

        // Open the main app
        var responder: UIResponder? = controller
        while responder != nil {
            if let application = responder as? UIApplication {
                application.open(url)
                break
            }
            responder = responder?.next
        }

        // Fallback for Extension Context
        controller.extensionContext?.open(url, completionHandler: nil)
    }

    func pasteText() {
        if let text = UIPasteboard.general.string {
            controller.textDocumentProxy.insertText(text)
        }
    }
}
