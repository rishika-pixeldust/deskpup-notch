import Cocoa
import SwiftUI

@MainActor
class AppDelegate: NSObject, NSApplicationDelegate {
    private var panel: NotchPanel!
    private var pet: PetState!
    private var monitor: ActivityMonitor!
    private var statusItem: NSStatusItem?
    private var trackingArea: NSTrackingArea?

    func applicationDidFinishLaunching(_ notification: Notification) {
        pet = PetState()
        monitor = ActivityMonitor()
        monitor.pet = pet
        monitor.start()

        // Create the panel with max size to accommodate expand/collapse
        let maxW: CGFloat = 360
        let maxH: CGFloat = 300
        panel = NotchPanel(contentRect: NSRect(x: 0, y: 0, width: maxW, height: maxH))

        // SwiftUI hosting view
        let pillView = PillView(pet: pet)
        let hostingView = NSHostingView(rootView: pillView)
        hostingView.frame = NSRect(x: 0, y: 0, width: maxW, height: maxH)
        panel.contentView = hostingView

        // Position at notch
        let geo = NotchGeometry.detect()
        geo.position(panel: panel, width: maxW, height: maxH)

        panel.orderFrontRegardless()

        // Menu bar status item (for quit and rename)
        setupStatusItem()

        // Greeting
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
            pet.showSpeech("Woof! I'm \(pet.name)! 🐶", duration: 5)
        }
    }

    private func setupStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = statusItem?.button {
            button.title = "🐶"
        }
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "DeskPup", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())

        let feedItem = NSMenuItem(title: "Feed 🍖", action: #selector(feedPet), keyEquivalent: "f")
        feedItem.target = self
        menu.addItem(feedItem)

        let playItem = NSMenuItem(title: "Play 🎾", action: #selector(playPet), keyEquivalent: "p")
        playItem.target = self
        menu.addItem(playItem)

        let petItem = NSMenuItem(title: "Pet 🐾", action: #selector(petPet), keyEquivalent: "e")
        petItem.target = self
        menu.addItem(petItem)

        menu.addItem(NSMenuItem.separator())

        let sleepItem = NSMenuItem(title: "Sleep/Wake 💤", action: #selector(toggleSleep), keyEquivalent: "s")
        sleepItem.target = self
        menu.addItem(sleepItem)

        menu.addItem(NSMenuItem.separator())

        // Tricks submenu
        let tricksItem = NSMenuItem(title: "Tricks 🎪", action: nil, keyEquivalent: "")
        let tricksMenu = NSMenu()
        for (i, trick) in allTricks.enumerated() {
            let item = NSMenuItem(title: "\(trick.icon) \(trick.name)", action: #selector(doTrickAction(_:)), keyEquivalent: "")
            item.target = self
            item.tag = i
            tricksMenu.addItem(item)
        }
        tricksItem.submenu = tricksMenu
        menu.addItem(tricksItem)

        menu.addItem(NSMenuItem.separator())

        let renameItem = NSMenuItem(title: "Rename ✏️", action: #selector(renamePet), keyEquivalent: "r")
        renameItem.target = self
        menu.addItem(renameItem)

        let statsItem = NSMenuItem(title: "Show Stats 📊", action: #selector(showStats), keyEquivalent: "i")
        statsItem.target = self
        menu.addItem(statsItem)

        menu.addItem(NSMenuItem.separator())

        let quitItem = NSMenuItem(title: "Quit", action: #selector(quitApp), keyEquivalent: "q")
        quitItem.target = self
        menu.addItem(quitItem)

        statusItem?.menu = menu
    }

    // MARK: - Actions

    @objc private func feedPet() { pet.feed() }
    @objc private func playPet() { pet.play() }
    @objc private func petPet() { pet.pet() }

    @objc private func toggleSleep() {
        if pet.mood == .sleeping { pet.wake() }
        else { pet.sleep() }
    }

    @objc private func doTrickAction(_ sender: NSMenuItem) {
        let index = sender.tag
        guard index < allTricks.count else { return }
        pet.doTrick(allTricks[index])
    }

    @objc private func renamePet() {
        let alert = NSAlert()
        alert.messageText = "Rename Your Pup"
        alert.informativeText = "Current name: \(pet.name)"
        alert.addButton(withTitle: "OK")
        alert.addButton(withTitle: "Cancel")
        let input = NSTextField(frame: NSRect(x: 0, y: 0, width: 200, height: 24))
        input.stringValue = pet.name
        alert.accessoryView = input
        if alert.runModal() == .alertFirstButtonReturn {
            let newName = input.stringValue.trimmingCharacters(in: .whitespaces)
            if !newName.isEmpty {
                pet.name = String(newName.prefix(20))
                pet.showSpeech("I'm \(pet.name) now! 🐶", duration: 4)
                pet.spawnParticles(emojis: ["⭐", "✨", "🌟"], count: 3)
            }
        }
    }

    @objc private func showStats() {
        pet.isExpanded = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 8) { [self] in
            pet.isExpanded = false
        }
    }

    @objc private func quitApp() {
        pet.save()
        NSApp.terminate(nil)
    }

    func applicationWillTerminate(_ notification: Notification) {
        pet.save()
    }
}
