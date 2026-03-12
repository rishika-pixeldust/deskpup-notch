import SwiftUI
import Combine

// MARK: - Pet Species

enum PetSpecies: String, Codable, CaseIterable, Identifiable {
    case dog, cat, bunny, hamster, fox

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .dog: "Dog"
        case .cat: "Cat"
        case .bunny: "Bunny"
        case .hamster: "Hamster"
        case .fox: "Fox"
        }
    }

    var icon: String {
        switch self {
        case .dog: "🐶"
        case .cat: "🐱"
        case .bunny: "🐰"
        case .hamster: "🐹"
        case .fox: "🦊"
        }
    }

    var defaultName: String {
        switch self {
        case .dog: "Buddy"
        case .cat: "Whiskers"
        case .bunny: "Bun Bun"
        case .hamster: "Peanut"
        case .fox: "Rusty"
        }
    }

    var sound: String {
        switch self {
        case .dog: "Woof!"
        case .cat: "Meow!"
        case .bunny: "*nose wiggle*"
        case .hamster: "*squeak!*"
        case .fox: "Yip!"
        }
    }
}

enum PetMood: String, Codable, CaseIterable {
    case idle, happy, sleeping, eating, playing, angry, sick, barking

    var emoji: String {
        switch self {
        case .idle: "😊"
        case .happy: "🥰"
        case .sleeping: "😴"
        case .eating: "🍖"
        case .playing: "🎾"
        case .angry: "😤"
        case .sick: "🤒"
        case .barking: "🐕"
        }
    }

    var label: String {
        switch self {
        case .idle: "Chillin'"
        case .happy: "Happy!"
        case .sleeping: "Zzz..."
        case .eating: "Nom nom"
        case .playing: "Playing!"
        case .angry: "Hungry!"
        case .sick: "Sick..."
        case .barking: "Woof!"
        }
    }
}

enum TrickKind: String, CaseIterable {
    case sit, shake, rollOver, spin, speak, highFive, beg, playDead

    var name: String {
        switch self {
        case .sit: "Sit"
        case .shake: "Shake"
        case .rollOver: "Roll Over"
        case .spin: "Spin"
        case .speak: "Speak"
        case .highFive: "High Five"
        case .beg: "Beg"
        case .playDead: "Play Dead"
        }
    }

    var icon: String {
        switch self {
        case .sit: "🐕"
        case .shake: "🐾"
        case .rollOver: "🔄"
        case .spin: "💫"
        case .speak: "🔊"
        case .highFive: "✋"
        case .beg: "🙏"
        case .playDead: "💀"
        }
    }

    var energyCost: Double {
        switch self {
        case .sit: 5
        case .shake: 5
        case .rollOver: 10
        case .spin: 8
        case .speak: 3
        case .highFive: 5
        case .beg: 6
        case .playDead: 8
        }
    }

    var happinessBoost: Double {
        switch self {
        case .sit: 8
        case .shake: 10
        case .rollOver: 12
        case .spin: 10
        case .speak: 5
        case .highFive: 12
        case .beg: 10
        case .playDead: 15
        }
    }

    var response: String {
        switch self {
        case .sit: "*sits like a good pup!*"
        case .shake: "*offers paw* Nice to meet you!"
        case .rollOver: "*rolls over* Ta-da!"
        case .spin: "*spins in a circle* Wheee!"
        case .speak: "WOOF WOOF WOOF!"
        case .highFive: "*jumps for high five!* ✋🐾"
        case .beg: "*sits up, paws together* Please?"
        case .playDead: "*flops over dramatically* ...💀"
        }
    }

    var duration: Double {
        switch self {
        case .sit: 2.0
        case .shake: 2.0
        case .rollOver: 2.5
        case .spin: 1.8
        case .speak: 1.5
        case .highFive: 2.0
        case .beg: 2.5
        case .playDead: 3.0
        }
    }
}

struct Trick: Identifiable {
    let id = UUID()
    let kind: TrickKind
    var name: String { kind.name }
    var icon: String { kind.icon }
    var energyCost: Double { kind.energyCost }
    var happinessBoost: Double { kind.happinessBoost }
    var response: String { kind.response }
}

let allTricks: [Trick] = TrickKind.allCases.map { Trick(kind: $0) }

/// Describes the dog's current pose for the renderer.
struct DogPose {
    var bodyTilt: Double = 0        // body rotation in degrees (-30 = sitting back)
    var headTilt: Double = 0        // head tilt degrees
    var frontLeftLeg: Double = 0    // 0=normal, 1=fully raised
    var frontRightLeg: Double = 0
    var backLeftLeg: Double = 0     // 0=normal, 1=crouched
    var backRightLeg: Double = 0
    var jumpHeight: Double = 0      // 0=ground, 1=max jump
    var rollAngle: Double = 0       // degrees rotation for roll over
    var mouthOpen: Double = 0       // 0=closed, 1=wide open
    var tailWagSpeed: Double = 1.0  // multiplier
    var tailUp: Double = 0         // 0=normal, 1=straight up
    var earPerk: Double = 0        // 0=normal, 1=perked up
    var squish: Double = 0         // -1=squished, 0=normal, 1=stretched
    var opacity: Double = 1.0
    var eyeType: EyeType = .normal
    var showBarkLines: Bool = false
    var showTongue: Bool = false

    enum EyeType {
        case normal, happy, closed, angry, dead, pleading
    }
}

let clickReactions = [
    "Woof! 🐶", "*tilts head*", "*sniffs your hand*", "Bark bark!",
    "*panting happily*", "Pet me more!", "*rolls over*", "Hehe! That tickles!",
    "*licks your finger*", "I love you! 💕", "*spins in circle*",
    "Arf arf!", "*wiggles butt*", "Play with me!!", "*boops your nose*",
]

let moodChatter: [PetMood: [String]] = [
    .idle: ["*yawn*", "*looks around*", "*scratches ear*", "...", "*sniffs the air*", "*chases own tail*", "Bored... play with me?"],
    .sleeping: ["*mumbles*", "zzz... treats... zzz...", "*twitches paw*", "*dreaming of squirrels*"],
    .happy: ["Life is great!", "*happy dance*", "I love being your pup!", "Best day ever!", "*zooooomies*"],
    .angry: ["FEED ME! 😤", "*growls at food bowl*", "I'm SO hungry...", "Grrrr..."],
    .sick: ["*whimper*", "I don't feel so good...", "Need... food... and rest...", "*sad eyes*"],
]

@MainActor
class PetState: ObservableObject, Identifiable {
    let petId: String
    @Published var species: PetSpecies
    @Published var name: String {
        didSet { save() }
    }
    @Published var hunger: Double = 30
    @Published var energy: Double = 80
    @Published var happiness: Double = 70
    @Published var health: Double = 90
    var id: String { petId }
    @Published var mood: PetMood = .idle
    @Published var xp: Int = 0
    @Published var level: Int = 1
    @Published var speechText: String? = nil
    @Published var isExpanded: Bool = false
    @Published var particles: [Particle] = []

    // Animation state
    @Published var tailPhase: Double = 0
    @Published var blinkTimer: Double = 0
    @Published var isBlinking: Bool = false
    @Published var breathPhase: Double = 0
    @Published var walkOffset: CGFloat = 0
    @Published var walkDirection: CGFloat = 1
    @Published var walkPhase: Double = 0  // leg animation during walk

    // Trick animation
    @Published var activeTrick: TrickKind? = nil
    @Published var trickPhase: Double = 0  // 0 to 1 over trick duration
    @Published var currentPose: DogPose = DogPose()

    // Eating animation
    @Published var eatPhase: Double = 0

    private var decayTimer: Timer?
    private var animTimer: Timer?
    private var speechTimer: Timer?
    private var chatterTimer: Timer?
    private var saveTimer: Timer?
    private var walkTimer: Timer?

    private let stateURL: URL

    init(petId: String = "default", species: PetSpecies = .dog) {
        self.petId = petId
        self.species = species
        self.name = species.defaultName
        let dir = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".deskpup")
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        self.stateURL = dir.appendingPathComponent("pet_\(petId).json")
        load()
        startTimers()
    }

    // MARK: - Actions

    func feed() {
        hunger = max(0, hunger - 30)
        health = min(100, health + 5)
        addXP(3)
        setTempMood(.eating, duration: 3)
        showSpeech(["Yum! 🍖", "*munch munch*", "More please!! 🤤", "So good!", "Best meal ever!"].randomElement()!, duration: 3)
        spawnParticles(emojis: ["🍖", "🦴", "🍗"], count: 4)
    }

    func play() {
        happiness = min(100, happiness + 25)
        energy = max(0, energy - 15)
        addXP(3)
        setTempMood(.playing, duration: 4)
        showSpeech(["Woof woof! 🎾", "*catches ball!*", "*zoooomies*", "So fun! 🎉", "*jumps with joy*"].randomElement()!, duration: 4)
        spawnParticles(emojis: ["🎾", "🎉", "⚡", "🌈"], count: 4)
    }

    func pet() {
        happiness = min(100, happiness + 15)
        addXP(3)
        setTempMood(.happy, duration: 3)
        showSpeech(["*happy tail wag* 🐾", "*leans into hand*", "That's the spot! 💕", "*belly rub time*", "More pets! 🥰"].randomElement()!, duration: 3)
        spawnParticles(emojis: ["❤️", "💕", "💖", "💗"], count: 5)
    }

    func sleep() {
        setTempMood(.sleeping, duration: 30)
        showSpeech("Good night... zzz 💤", duration: 3)
        spawnParticles(emojis: ["💤", "😴", "🌙"], count: 2)
    }

    func wake() {
        energy = min(100, energy + 50)
        mood = .idle
        updateMood()
        showSpeech("*yawn* Good morning! ☀️", duration: 3)
        spawnParticles(emojis: ["☀️", "⭐", "✨"], count: 3)
    }

    func doTrick(_ trick: Trick) {
        guard energy >= trick.energyCost else {
            showSpeech("Too tired... 😴", duration: 2)
            return
        }
        if mood == .sleeping {
            showSpeech("*snore* ...zzz...", duration: 2)
            return
        }
        guard activeTrick == nil else { return } // already doing a trick

        energy = max(0, energy - trick.energyCost)
        happiness = min(100, happiness + trick.happinessBoost)
        addXP(5)
        setTempMood(.playing, duration: trick.kind.duration + 0.5)
        showSpeech(trick.response, duration: trick.kind.duration + 1)
        spawnParticles(emojis: ["⭐", "✨", "🌟", "💫"], count: 4)

        // Start trick animation
        activeTrick = trick.kind
        trickPhase = 0
    }

    func clickReaction() {
        guard mood != .sleeping else {
            showSpeech("*snore* ...zzz...", duration: 2)
            return
        }
        addXP(1)
        showSpeech(clickReactions.randomElement()!, duration: 3)
        spawnParticles(emojis: ["❤️", "💕"], count: 2)
    }

    // MARK: - Speech & Particles

    func showSpeech(_ text: String, duration: TimeInterval) {
        speechText = text
        speechTimer?.invalidate()
        speechTimer = Timer.scheduledTimer(withTimeInterval: duration, repeats: false) { [weak self] _ in
            Task { @MainActor in
                self?.speechText = nil
            }
        }
    }

    func spawnParticles(emojis: [String], count: Int) {
        for _ in 0..<count {
            particles.append(Particle(
                emoji: emojis.randomElement()!,
                x: CGFloat.random(in: -30...30),
                y: CGFloat.random(in: -10...10),
                vx: CGFloat.random(in: -1.5...1.5),
                vy: CGFloat.random(in: -2.5 ... -0.5)
            ))
        }
    }

    // MARK: - XP & Level

    private func addXP(_ amount: Int) {
        xp += amount
        let needed = level * 50
        if xp >= needed {
            xp -= needed
            level += 1
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                showSpeech("LEVEL UP! Lv.\(level)! ⭐", duration: 4)
                spawnParticles(emojis: ["⭐", "🌟", "✨", "🎉", "🏆"], count: 6)
            }
        }
    }

    // MARK: - Mood

    private var tempMoodTimer: Timer?
    private func setTempMood(_ m: PetMood, duration: TimeInterval) {
        mood = m
        tempMoodTimer?.invalidate()
        tempMoodTimer = Timer.scheduledTimer(withTimeInterval: duration, repeats: false) { [weak self] _ in
            Task { @MainActor in self?.updateMood() }
        }
    }

    private func updateMood() {
        if health < 30 { mood = .sick }
        else if hunger > 80 { mood = .angry }
        else if energy < 20 { mood = .sleeping }
        else if happiness > 70 { mood = .happy }
        else { mood = .idle }
    }

    // MARK: - Decay

    private func decay() {
        if mood == .sleeping {
            energy = min(100, energy + 3)
            hunger = min(100, hunger + 1)
            happiness = max(0, happiness - 0.3)
        } else {
            hunger = min(100, hunger + 2)
            energy = max(0, energy - 1)
            happiness = max(0, happiness - 1)
        }

        if hunger > 70 || energy < 15 {
            health = max(0, health - 1)
        } else if hunger < 50 && energy > 40 {
            health = min(100, health + 0.5)
        }

        // Only update mood if not in a temporary state
        if tempMoodTimer == nil || !(tempMoodTimer?.isValid ?? false) {
            updateMood()
        }
    }

    // MARK: - Animation

    private func animTick() {
        let dt = 1.0 / 30.0
        tailPhase += 0.15
        breathPhase += 0.05
        blinkTimer += dt
        walkPhase += 0.1

        if blinkTimer > 3.0 + Double.random(in: 0...2) {
            isBlinking = true
            blinkTimer = 0
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { [self] in
                isBlinking = false
            }
        }

        // Eating animation
        if mood == .eating {
            eatPhase += 0.2
        }

        // Trick animation progress
        if let trick = activeTrick {
            let speed = 1.0 / (trick.duration * 30.0)
            trickPhase += speed
            if trickPhase >= 1.0 {
                trickPhase = 0
                activeTrick = nil
            }
        }

        // Compute pose
        computePose()

        // Update particles
        particles = particles.compactMap { p in
            var p = p
            p.life -= 1
            if p.life <= 0 { return nil }
            p.x += p.vx
            p.y += p.vy
            p.vy -= 0.03
            return p
        }
    }

    // MARK: - Pose computation

    private func computePose() {
        var pose = DogPose()

        // Base mood pose
        switch mood {
        case .idle:
            pose.eyeType = .normal
            pose.tailWagSpeed = 0.8
            pose.showTongue = false
        case .happy:
            pose.eyeType = .happy
            pose.tailWagSpeed = 2.5
            pose.tailUp = 0.5
            pose.showTongue = true
            pose.earPerk = 0.5
        case .sleeping:
            pose.eyeType = .closed
            pose.tailWagSpeed = 0
            pose.bodyTilt = 5
            pose.headTilt = 10
        case .eating:
            pose.eyeType = .happy
            pose.mouthOpen = abs(sin(eatPhase * 3)) // chewing
            pose.headTilt = sin(eatPhase) * 5
            pose.tailWagSpeed = 1.5
        case .playing:
            pose.eyeType = .happy
            pose.tailWagSpeed = 3.0
            pose.tailUp = 0.7
            pose.showTongue = true
            pose.earPerk = 0.8
            pose.jumpHeight = abs(sin(tailPhase * 2)) * 0.3
        case .angry:
            pose.eyeType = .angry
            pose.tailWagSpeed = 0.3
            pose.earPerk = 1.0
            pose.mouthOpen = 0.3
        case .sick:
            pose.eyeType = .closed
            pose.tailWagSpeed = 0.2
            pose.headTilt = -8
            pose.bodyTilt = 3
        case .barking:
            pose.eyeType = .normal
            pose.mouthOpen = abs(sin(tailPhase * 4)) // barking
            pose.showBarkLines = true
            pose.tailWagSpeed = 2.0
            pose.earPerk = 1.0
        }

        // Override with trick animation
        if let trick = activeTrick {
            let t = trickPhase
            let smoothIn = min(1.0, t * 3.0) // quick ramp up
            let smoothOut = max(0.0, 1.0 - (t - 0.7) * 3.33) // ramp down last 30%
            let envelope = min(smoothIn, smoothOut)

            switch trick {
            case .sit:
                pose.bodyTilt = -25 * envelope
                pose.backLeftLeg = 0.8 * envelope
                pose.backRightLeg = 0.8 * envelope
                pose.headTilt = 10 * envelope
                pose.earPerk = envelope
                pose.eyeType = .happy
                pose.tailUp = 0.3 * envelope

            case .shake:
                // Sit first, then extend paw
                let sitAmount = min(1.0, t * 4.0)
                let pawAmount = max(0.0, min(1.0, (t - 0.25) * 4.0)) * smoothOut
                pose.bodyTilt = -20 * min(sitAmount, smoothOut)
                pose.backLeftLeg = 0.6 * min(sitAmount, smoothOut)
                pose.backRightLeg = 0.6 * min(sitAmount, smoothOut)
                pose.frontRightLeg = pawAmount
                pose.headTilt = 5 * envelope
                pose.eyeType = .happy

            case .rollOver:
                // Full 360 roll
                pose.rollAngle = t * 360
                pose.eyeType = t < 0.8 ? .happy : .normal
                pose.showTongue = true
                // Squish at bottom of roll
                let rollPos = (t * 360).truncatingRemainder(dividingBy: 360)
                if rollPos > 90 && rollPos < 270 {
                    pose.squish = -0.2
                }

            case .spin:
                // We'll use walkDirection flipping to simulate spin
                let spins = 2.0
                let angle = t * 360 * spins
                pose.rollAngle = 0 // no roll, we handle spin via direction
                pose.tailWagSpeed = 4.0
                pose.eyeType = .happy
                pose.showTongue = true
                // Simulate by rapidly changing walkDirection
                pose.headTilt = 0
                pose.earPerk = 1
                // Use jumpHeight to show bouncing during spin
                pose.jumpHeight = abs(sin(t * .pi * spins * 2)) * 0.2
                // We need a way to tell the view to flip - use rollAngle for horizontal spin
                pose.rollAngle = angle

            case .speak:
                // Bark animation - head tilts back, mouth opens wide repeatedly
                let barkCycle = sin(t * .pi * 6)
                pose.mouthOpen = max(0, barkCycle)
                pose.headTilt = -8 * abs(barkCycle)
                pose.showBarkLines = abs(barkCycle) > 0.5
                pose.earPerk = 1.0
                pose.tailWagSpeed = 2.0
                pose.jumpHeight = max(0, barkCycle) * 0.1

            case .highFive:
                // Jump up + extend paw
                let jumpCurve = sin(t * .pi) // up and back down
                pose.jumpHeight = jumpCurve * 0.6
                pose.frontRightLeg = min(1.0, t * 3.0) * smoothOut
                pose.earPerk = 1.0
                pose.eyeType = .happy
                pose.showTongue = true
                pose.squish = -jumpCurve * 0.15 // squish on landing
                pose.tailUp = 0.8

            case .beg:
                // Sit up on back legs, front paws together
                pose.bodyTilt = -35 * envelope
                pose.backLeftLeg = 1.0 * envelope
                pose.backRightLeg = 1.0 * envelope
                pose.frontLeftLeg = 0.7 * envelope
                pose.frontRightLeg = 0.7 * envelope
                pose.headTilt = 12 * envelope
                pose.eyeType = .pleading
                pose.earPerk = 0.3
                // Tiny wobble
                pose.bodyTilt += sin(t * .pi * 6) * 2 * envelope

            case .playDead:
                // Flop to side
                let flopSpeed = min(1.0, t * 4.0)
                let stayDead = t > 0.3 && t < 0.8 ? 1.0 : (t >= 0.8 ? max(0, 1.0 - (t - 0.8) * 5) : flopSpeed)
                pose.rollAngle = 90 * stayDead
                pose.eyeType = stayDead > 0.5 ? .dead : .normal
                pose.tailWagSpeed = 0
                pose.opacity = t > 0.3 && t < 0.75 ? 0.85 : 1.0
                // Tongue out when "dead"
                pose.showTongue = stayDead > 0.5
            }
        }

        // Apply blinking (override eye type momentarily)
        if isBlinking && activeTrick == nil {
            pose.eyeType = .closed
        }

        currentPose = pose
    }

    // MARK: - Walking (collapsed pill)

    private func walkTick() {
        guard !isExpanded && mood != .sleeping else { return }
        // Small chance to change direction or stop
        if Int.random(in: 0...60) == 0 {
            walkDirection *= -1
        }
        walkOffset += walkDirection * 0.4
        walkOffset = max(-25, min(25, walkOffset))
    }

    // MARK: - Idle Chatter

    private func chatterTick() {
        guard Double.random(in: 0...1) < 0.15 else { return }
        guard speechText == nil else { return }
        let chatters = moodChatter[mood] ?? moodChatter[.idle]!
        showSpeech(chatters.randomElement()!, duration: 4)
        if mood == .happy {
            spawnParticles(emojis: ["⭐", "✨"], count: 2)
        }
    }

    // MARK: - Timers

    private func startTimers() {
        decayTimer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.decay() }
        }
        animTimer = Timer.scheduledTimer(withTimeInterval: 1.0/30.0, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.animTick() }
        }
        chatterTimer = Timer.scheduledTimer(withTimeInterval: 45, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.chatterTick() }
        }
        saveTimer = Timer.scheduledTimer(withTimeInterval: 300, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.save() }
        }
        walkTimer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.walkTick() }
        }
    }

    // MARK: - Persistence

    private struct SaveData: Codable {
        var name: String
        var species: PetSpecies
        var hunger, energy, happiness, health: Double
        var xp, level: Int
        var savedAt: Date
    }

    func save() {
        let data = SaveData(
            name: name, species: species, hunger: hunger, energy: energy,
            happiness: happiness, health: health,
            xp: xp, level: level, savedAt: Date()
        )
        if let encoded = try? JSONEncoder().encode(data) {
            try? encoded.write(to: stateURL, options: .atomic)
        }
    }

    private func load() {
        guard let data = try? Data(contentsOf: stateURL),
              let saved = try? JSONDecoder().decode(SaveData.self, from: data) else { return }
        name = saved.name
        species = saved.species
        hunger = saved.hunger
        energy = saved.energy
        happiness = saved.happiness
        health = saved.health
        xp = saved.xp
        level = saved.level

        // Apply catch-up decay
        let elapsed = Date().timeIntervalSince(saved.savedAt) / 60
        let ticks = min(Int(elapsed), 60)
        for _ in 0..<ticks { decay() }
        updateMood()
    }
}

// MARK: - Particle

struct Particle: Identifiable {
    let id = UUID()
    let emoji: String
    var x: CGFloat
    var y: CGFloat
    var vx: CGFloat
    var vy: CGFloat
    var life: Int = 30
}
