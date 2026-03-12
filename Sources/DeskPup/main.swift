import Cocoa

// AppDelegate is @MainActor, and NSApplication.shared is MainActor-safe.
// We use MainActor.assumeIsolated since main.swift runs on the main thread.
MainActor.assumeIsolated {
    let app = NSApplication.shared
    let delegate = AppDelegate()
    app.delegate = delegate
    app.setActivationPolicy(.accessory)
    app.run()
}
