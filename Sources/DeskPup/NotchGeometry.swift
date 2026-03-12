import Cocoa

struct NotchGeometry {
    let centerX: CGFloat
    let topY: CGFloat
    let hasNotch: Bool

    /// Detect the notch screen and return geometry for positioning.
    static func detect() -> NotchGeometry {
        // Find the screen with a notch (safeAreaInsets.top > 0)
        if let notchScreen = NSScreen.screens.first(where: { $0.safeAreaInsets.top > 0 }) {
            let frame = notchScreen.frame
            let centerX = frame.midX
            // In AppKit coordinates, Y=0 is bottom; menu bar is at top
            let topY = frame.maxY - notchScreen.safeAreaInsets.top
            return NotchGeometry(centerX: centerX, topY: topY, hasNotch: true)
        }

        // Fallback: center of main screen, below menu bar
        if let main = NSScreen.main {
            let frame = main.frame
            return NotchGeometry(
                centerX: frame.midX,
                topY: frame.maxY - 24, // below menu bar
                hasNotch: false
            )
        }

        return NotchGeometry(centerX: 600, topY: 800, hasNotch: false)
    }

    /// Position a panel centered at the notch.
    func position(panel: NSPanel, width: CGFloat, height: CGFloat) {
        let x = centerX - width / 2
        let y = topY - height + (hasNotch ? 8 : 0)
        panel.setFrame(NSRect(x: x, y: y, width: width, height: height), display: true)
    }
}
