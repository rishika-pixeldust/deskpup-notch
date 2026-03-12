import SwiftUI

/// The main Dynamic Island-style pill view.
struct PillView: View {
    @ObservedObject var pet: PetState

    // Hover state
    @State private var isHovered = false

    private var pillWidth: CGFloat { pet.isExpanded ? 340 : 200 }
    private var pillHeight: CGFloat { pet.isExpanded ? 280 : 38 }

    var body: some View {
        ZStack(alignment: .top) {
            // Pill background
            RoundedRectangle(cornerRadius: pet.isExpanded ? 22 : 19)
                .fill(Color.black)
                .overlay(
                    RoundedRectangle(cornerRadius: pet.isExpanded ? 22 : 19)
                        .strokeBorder(
                            LinearGradient(
                                colors: [
                                    moodAccentColor.opacity(isHovered ? 0.6 : 0.2),
                                    moodAccentColor.opacity(isHovered ? 0.3 : 0.05),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
                .shadow(color: moodAccentColor.opacity(0.2), radius: isHovered ? 12 : 4)

            if pet.isExpanded {
                expandedContent
            } else {
                collapsedContent
            }

            // Floating particles
            ForEach(pet.particles) { particle in
                Text(particle.emoji)
                    .font(.system(size: max(8, CGFloat(particle.life) * 0.5)))
                    .opacity(Double(particle.life) / 30.0)
                    .offset(x: particle.x, y: particle.y - 20)
            }
        }
        .frame(width: pillWidth, height: pillHeight)
        .animation(.spring(response: 0.4, dampingFraction: 0.75), value: pet.isExpanded)
        .animation(.easeInOut(duration: 0.2), value: isHovered)
        .onHover { hovering in
            isHovered = hovering
        }
        .onTapGesture {
            if pet.isExpanded {
                // Don't collapse during a trick
                if pet.activeTrick == nil {
                    pet.isExpanded = false
                }
            } else {
                pet.isExpanded = true
                pet.clickReaction()
                // Auto-collapse (but not during tricks)
                DispatchQueue.main.asyncAfter(deadline: .now() + 8) {
                    if pet.isExpanded && pet.activeTrick == nil {
                        pet.isExpanded = false
                    }
                }
            }
        }
    }

    // MARK: - Collapsed

    private var collapsedContent: some View {
        HStack(spacing: 8) {
            // Walking pet
            PixelPetView(pet: pet, size: 28)
                .offset(x: pet.walkOffset)

            VStack(alignment: .leading, spacing: 1) {
                Text(pet.name)
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                if let speech = pet.speechText {
                    Text(speech.prefix(28) + (speech.count > 28 ? "..." : ""))
                        .font(.system(size: 9, design: .rounded))
                        .foregroundColor(.gray)
                        .lineLimit(1)
                } else {
                    Text("\(pet.mood.emoji) \(pet.mood.label)")
                        .font(.system(size: 9, design: .rounded))
                        .foregroundColor(.gray)
                }
            }

            Spacer()

            // Level badge
            Text("Lv.\(pet.level)")
                .font(.system(size: 9, weight: .semibold, design: .rounded))
                .foregroundColor(moodAccentColor)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(moodAccentColor.opacity(0.15))
                .clipShape(Capsule())
        }
        .padding(.horizontal, 12)
        .frame(height: 38)
    }

    // MARK: - Expanded

    private var expandedContent: some View {
        VStack(spacing: 8) {
            // Top section: dog + info
            HStack(alignment: .top, spacing: 12) {
                PixelPetView(pet: pet, size: 85)
                    .padding(.top, 2)

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(pet.name)
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        Text("Lv.\(pet.level)")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .foregroundColor(moodAccentColor)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(moodAccentColor.opacity(0.15))
                            .clipShape(Capsule())
                    }

                    Text("\(pet.mood.emoji) \(pet.mood.label)")
                        .font(.system(size: 12, design: .rounded))
                        .foregroundColor(.gray)

                    // XP bar
                    let xpNeeded = pet.level * 50
                    let xpFrac = min(1.0, Double(pet.xp) / Double(xpNeeded))
                    HStack(spacing: 4) {
                        Text("XP")
                            .font(.system(size: 9, weight: .medium, design: .rounded))
                            .foregroundColor(.gray)
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.white.opacity(0.1))
                                Capsule().fill(moodAccentColor)
                                    .frame(width: geo.size.width * xpFrac)
                            }
                        }
                        .frame(height: 6)
                        Text("\(pet.xp)/\(xpNeeded)")
                            .font(.system(size: 8, design: .rounded))
                            .foregroundColor(.gray)
                    }
                    .frame(width: 140)
                }
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)

            // Stat bars
            VStack(spacing: 6) {
                StatBar(label: "Hunger", value: pet.hunger, color: .red, icon: "🍖")
                StatBar(label: "Energy", value: pet.energy, color: .cyan, icon: "⚡")
                StatBar(label: "Happy", value: pet.happiness, color: .yellow, icon: "😊")
                StatBar(label: "Health", value: pet.health, color: .pink, icon: "❤️")
            }
            .padding(.horizontal, 16)

            // Speech bubble
            if let speech = pet.speechText {
                Text(speech)
                    .font(.system(size: 11, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .transition(.scale.combined(with: .opacity))
            }

            // Action buttons
            HStack(spacing: 8) {
                ActionButton(icon: "🍖", label: "Feed") { pet.feed() }
                ActionButton(icon: "🎾", label: "Play") { pet.play() }
                ActionButton(icon: "🐾", label: "Pet") { pet.pet() }
                ActionButton(icon: "💤", label: "Sleep") {
                    if pet.mood == .sleeping { pet.wake() }
                    else { pet.sleep() }
                }
                Menu {
                    ForEach(allTricks) { trick in
                        Button("\(trick.icon) \(trick.name)") {
                            pet.doTrick(trick)
                            // Keep expanded while trick plays
                            DispatchQueue.main.asyncAfter(deadline: .now() + trick.kind.duration + 1) {
                                if pet.isExpanded { pet.isExpanded = false }
                            }
                        }
                    }
                } label: {
                    VStack(spacing: 2) {
                        Text("🎪")
                            .font(.system(size: 16))
                        Text("Tricks")
                            .font(.system(size: 8, weight: .medium, design: .rounded))
                            .foregroundColor(.gray)
                    }
                    .frame(width: 48, height: 40)
                    .background(Color.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .menuStyle(.borderlessButton)
                .frame(width: 48)
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 10)
        }
    }

    // MARK: - Accent Color

    private var moodAccentColor: Color {
        switch pet.mood {
        case .idle: .white
        case .happy: .pink
        case .sleeping: .cyan
        case .eating: .orange
        case .playing: .green
        case .angry: .red
        case .sick: .green
        case .barking: .yellow
        }
    }
}

// MARK: - Stat Bar

struct StatBar: View {
    let label: String
    let value: Double
    let color: Color
    let icon: String

    var body: some View {
        HStack(spacing: 6) {
            Text(icon)
                .font(.system(size: 10))
                .frame(width: 14)
            Text(label)
                .font(.system(size: 9, weight: .medium, design: .rounded))
                .foregroundColor(.gray)
                .frame(width: 42, alignment: .leading)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.1))
                    Capsule().fill(color.opacity(0.8))
                        .frame(width: geo.size.width * value / 100)
                        .animation(.easeInOut(duration: 0.5), value: value)
                }
            }
            .frame(height: 8)
            Text("\(Int(value))")
                .font(.system(size: 9, weight: .medium, design: .rounded))
                .foregroundColor(.gray)
                .frame(width: 22, alignment: .trailing)
        }
    }
}

// MARK: - Action Button

struct ActionButton: View {
    let icon: String
    let label: String
    let action: () -> Void
    @State private var isPressed = false

    var body: some View {
        Button(action: {
            isPressed = true
            action()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { isPressed = false }
        }) {
            VStack(spacing: 2) {
                Text(icon)
                    .font(.system(size: 16))
                Text(label)
                    .font(.system(size: 8, weight: .medium, design: .rounded))
                    .foregroundColor(.gray)
            }
            .frame(width: 48, height: 40)
            .background(Color.white.opacity(isPressed ? 0.2 : 0.08))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .scaleEffect(isPressed ? 0.9 : 1.0)
            .animation(.spring(response: 0.2), value: isPressed)
        }
        .buttonStyle(.plain)
    }
}
