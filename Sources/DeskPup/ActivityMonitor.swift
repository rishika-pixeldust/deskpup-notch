import Cocoa

/// Monitors the frontmost application and generates suggestions.
@MainActor
class ActivityMonitor: ObservableObject {
    @Published var currentApp: String = ""
    private var timer: Timer?
    private var appStartTime = Date()
    private var lastSuggestionTime = Date.distantPast

    private let appComments: [String: [String]] = [
        "Code": ["VS Code! Writing something cool?", "Debug mode activated! 🐛", "Remember to save!"],
        "Xcode": ["Building an app? Exciting!", "May your builds be swift! ⚡"],
        "Terminal": ["Command line wizard! 🧙", "sudo give me treats!"],
        "iTerm2": ["Terminal power user! 💪", "What are we deploying?"],
        "Safari": ["Browsing the web! 🌐", "Don't fall down the rabbit hole!"],
        "Google Chrome": ["Chrome eating RAM... I'm hungry too!", "Careful, tabs multiply!"],
        "Arc": ["Arc browser! Fancy! ✨", "Browsing in style!"],
        "Slack": ["Chatting with the team!", "Any good memes? 😄"],
        "Discord": ["Discord time!", "Gaming or chatting?"],
        "Messages": ["Who are you texting? 👀", "Say hi from me! 🐶"],
        "Spotify": ["Ooh, music! 🎵", "What are we listening to?", "Good taste!"],
        "Music": ["Apple Music! 🎵", "Music makes coding better!"],
        "Figma": ["Designing something beautiful? 🎨"],
        "Finder": ["Looking for something?", "Organizing files!"],
        "Notes": ["Taking notes! Smart! 📝"],
        "zoom.us": ["Meeting time! You look great!", "Remember to unmute! 🎤"],
        "Claude": ["Talking to my AI friend! 🤖", "Claude is great! But I'm cuter!"],
    ]

    private let defaultComments = [
        "Working hard, I see!", "What are you up to?",
        "I'm here if you need me! 🐾", "Keep up the good work!",
    ]

    private let breakReminders = [
        "You've been working a while! Take a break? 🐾",
        "Woof! Time to stretch your legs!",
        "Even good doggos need rest. You too!",
        "Your eyes need a break! Look away for 20 seconds!",
        "Stand up! Stretch! Pet me! 🐶",
    ]

    private let quotes = [
        "You're doing great! 🐾", "Every line of code counts!",
        "Progress, not perfection!", "You've got this! 🐶",
        "Don't forget to hydrate! 💧", "You make the world better!",
    ]

    weak var pet: PetState?

    func start() {
        timer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.check() }
        }
    }

    private func check() {
        guard let pet = pet, Date().timeIntervalSince(lastSuggestionTime) > 120 else { return }

        let app = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
        if app != currentApp {
            currentApp = app
            appStartTime = Date()
            if Double.random(in: 0...1) < 0.4 {
                let comments = appComments[app] ?? defaultComments
                pet.showSpeech(comments.randomElement()!, duration: 6)
                lastSuggestionTime = Date()
                return
            }
        }

        // Break reminder
        let timeOnApp = Date().timeIntervalSince(appStartTime)
        if timeOnApp > 7200 {
            pet.showSpeech(breakReminders.randomElement()!, duration: 8)
            appStartTime = Date()
            lastSuggestionTime = Date()
            return
        }

        // Random quote
        if Double.random(in: 0...1) < 0.05 {
            pet.showSpeech(quotes.randomElement()!, duration: 6)
            lastSuggestionTime = Date()
        }
    }
}
