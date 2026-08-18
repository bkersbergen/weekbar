import Cocoa

class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private var timer: Timer?

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        updateWeekLabel()

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Info", action: #selector(showInfo), keyEquivalent: ""))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit WeekBar", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem.menu = menu

        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
            self?.updateWeekLabel()
        }
    }

    private func updateWeekLabel() {
        let week = Calendar.current.component(.weekOfYear, from: Date())
        if let button = statusItem.button {
            button.title = "W\(week)"
            button.toolTip = weekToolTip()
        }
    }

    @objc private func showInfo() {
        let alert = NSAlert()
        alert.messageText = "WeekBar"
        alert.informativeText = "By BKersbergen\n\nhttps://github.com/bkersbergen/weekbar"
        alert.addButton(withTitle: "View on GitHub")
        alert.addButton(withTitle: "Close")
        NSApp.activate(ignoringOtherApps: true)
        if alert.runModal() == .alertFirstButtonReturn {
            NSWorkspace.shared.open(URL(string: "https://github.com/bkersbergen/weekbar")!)
        }
    }

    private func weekToolTip() -> String {
        let cal = Calendar.current
        let now = Date()
        let week = cal.component(.weekOfYear, from: now)
        let year = cal.component(.yearForWeekOfYear, from: now)
        return "Week \(week) of \(year) · BKersbergen"
    }
}
