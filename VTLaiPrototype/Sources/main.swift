import Cocoa
import ApplicationServices

@main
class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var paused = false
    var lastCorrection: (app: NSRunningApplication?, range: CFRange)? = nil

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.title = "VTLai"
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Pause", action: #selector(togglePause), keyEquivalent: "p"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(quit), keyEquivalent: "q"))
        statusItem.menu = menu

        // Accessibility permission request
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
        if !AXIsProcessTrustedWithOptions(options) {
            // permission not granted; app stays paused until granted
            paused = true
        }

        // Poll focused element
        Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            self?.checkFocusedField()
        }
    }

    @objc func togglePause() { paused.toggle() }
    @objc func quit() { NSApp.terminate(nil) }

    func checkFocusedField() {
        guard !paused else { return }
        guard AXIsProcessTrusted() else { return }
        guard let frontApp = NSWorkspace.shared.frontmostApplication else { return }
        let appElement = AXUIElementCreateApplication(frontApp.processIdentifier)
        var focused: AnyObject?
        guard AXUIElementCopyAttributeValue(appElement, kAXFocusedUIElementAttribute as CFString, &focused) == .success,
              let element = focused else { return }

        // Skip secure (password) fields
        var role: AnyObject?
        AXUIElementCopyAttributeValue(element, kAXRoleAttribute as CFString, &role)
        var subrole: AnyObject?
        AXUIElementCopyAttributeValue(element, kAXSubroleAttribute as CFString, &subrole)
        if let sr = subrole as? String, sr == "AXSecureTextField" { return }

        // Read selected text range
        var rangeValue: AnyObject?
        guard AXUIElementCopyAttributeValue(element, kAXSelectedTextRangeAttribute as CFString, &rangeValue) == .success else { return }
        var range = CFRange(location: 0, length: 0)
        AXValueGetValue(rangeValue as! AXValue, .cfRange, &range)

        // Read full value
        var value: AnyObject?
        guard AXUIElementCopyAttributeValue(element, kAXValueAttribute as CFString, &value) == .success,
              let text = value as? String else { return }

        // Detect pause in typing: only act if selection at end of a word "teh"
        // Simple heuristic: if the last 3 chars before cursor are "teh", replace.
        let cursor = range.location
        guard cursor >= 3 else { return }
        let ns = text as NSString
        let start = cursor - 3
        guard start >= 0 else { return }
        let slice = ns.substring(with: NSRange(location: start, length: 3))
        guard slice == "teh" else { return }

        // Version check: ensure text unchanged (re-read)
        var value2: AnyObject?
        guard AXUIElementCopyAttributeValue(element, kAXValueAttribute as CFString, &value2) == .success,
              let text2 = value2 as? String, text2 == text else { return }

        // Replace only that word
        let newRange = CFRange(location: start, length: 3)
        var axRange = newRange
        guard let axVal = AXValueCreate(.cfRange, &axRange) else { return }
        AXUIElementSetAttributeValue(element, kAXSelectedTextRangeAttribute as CFString, axVal)
        // Set selected text to "the"
        AXUIElementSetAttributeValue(element, kAXSelectedTextAttribute as CFString, "the" as CFString)

        // Restore cursor after replacement
        var newCursor = start + 3
        var newAxRange = CFRange(location: newCursor, length: 0)
        if let v = AXValueCreate(.cfRange, &newAxRange) {
            AXUIElementSetAttributeValue(element, kAXSelectedTextRangeAttribute as CFString, v)
        }

        lastCorrection = (frontApp, newRange)
    }
}
