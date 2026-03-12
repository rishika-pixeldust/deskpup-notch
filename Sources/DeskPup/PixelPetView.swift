import SwiftUI

// MARK: - Sprite Data

struct SpriteFrames {
    let standing: [String]
    let walk1: [String]
    let walk2: [String]
    let sit: [String]
    let paw: [String]
}

// MARK: - Dog Sprites

private let dogStanding: [String] = [
    "..oo...oo...",
    ".obbo.obbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbbnbo...",
    "...obxbo....",
    "...occco....",
    "..obbbbbo...",
    ".obblllbbo..",
    "oobbbbbbbo..",
    "obo.ob.ob...",
    ".o..oo.oo...",
]

private let dogWalk1: [String] = [
    "..oo...oo...",
    ".obbo.obbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbbnbo...",
    "...obxbo....",
    "...occco....",
    "..obbbbbo...",
    ".obblllbbo..",
    "oobbbbbbbo..",
    "obo.ob..ob..",
    ".o..oo..oo..",
]

private let dogWalk2: [String] = [
    "..oo...oo...",
    ".obbo.obbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbbnbo...",
    "...obxbo....",
    "...occco....",
    "..obbbbbo...",
    ".obblllbbo..",
    "oobbbbbbbo..",
    "obo..ob.ob..",
    ".o...oo.oo..",
]

private let dogSit: [String] = [
    "..oo...oo...",
    ".obbo.obbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbbnbo...",
    "...obxbo....",
    "...occco....",
    "..obbbbbo...",
    ".obbblllbbo.",
    "oobbbbbbboo.",
    "obo.obo.ob..",
    ".o..oo..oo..",
]

private let dogPaw: [String] = [
    "..oo...oo...",
    ".obbo.obbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbbnbo...",
    "...obxbo....",
    "...occco....",
    "..obbbbbo.b.",
    ".obblllbboo.",
    "oobbbbbbbo..",
    "obo.ob......",
    ".o..oo......",
]

// MARK: - Cat Sprites

private let catStanding: [String] = [
    ".oo.....oo..",
    ".obbo..obbo.",
    ".opbo..obpo.",
    "..obbbbbo...",
    "..obwebweo..",
    "...obbno....",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbo..",
    ".obbbbbbbooo",
    "..ob.ob.obo.",
    "..oo.oo..o..",
]

private let catWalk1: [String] = [
    ".oo.....oo..",
    ".obbo..obbo.",
    ".opbo..obpo.",
    "..obbbbbo...",
    "..obwebweo..",
    "...obbno....",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbo..",
    ".obbbbbbbooo",
    "..ob..ob.obo",
    "..oo..oo..o.",
]

private let catWalk2: [String] = [
    ".oo.....oo..",
    ".obbo..obbo.",
    ".opbo..obpo.",
    "..obbbbbo...",
    "..obwebweo..",
    "...obbno....",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbo..",
    ".obbbbbbbooo",
    "...ob.ob.obo",
    "...oo.oo..o.",
]

private let catSit: [String] = [
    ".oo.....oo..",
    ".obbo..obbo.",
    ".opbo..obpo.",
    "..obbbbbo...",
    "..obwebweo..",
    "...obbno....",
    "...obxbo....",
    "..obbbbbo...",
    ".obbblllbbo.",
    ".obbbbbbbooo",
    "..ooboobobo.",
    "..oo.oo..o..",
]

private let catPaw: [String] = [
    ".oo.....oo..",
    ".obbo..obbo.",
    ".opbo..obpo.",
    "..obbbbbo...",
    "..obwebweo..",
    "...obbno....",
    "...obxbo....",
    "..obbbbbo.b.",
    ".obblllbboo.",
    ".obbbbbbbooo",
    "..ob.ob..obo",
    "..oo.oo...o.",
]

// MARK: - Bunny Sprites

private let bunnyStanding: [String] = [
    "..ob...ob...",
    "..ob...ob...",
    "..ob...ob...",
    ".opbo.opbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbpnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbao.",
    "..ob.ob.....",
    "..oo.oo.....",
]

private let bunnyWalk1: [String] = [
    "..ob...ob...",
    "..ob...ob...",
    "..ob...ob...",
    ".opbo.opbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbpnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbao.",
    "..ob..ob....",
    "..oo..oo....",
]

private let bunnyWalk2: [String] = [
    "..ob...ob...",
    "..ob...ob...",
    "..ob...ob...",
    ".opbo.opbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbpnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbao.",
    "...ob.ob....",
    "...oo.oo....",
]

private let bunnySit: [String] = [
    "..ob...ob...",
    "..ob...ob...",
    "..ob...ob...",
    ".opbo.opbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbpnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obbblllbbao",
    "..ooboobo...",
    "..oo.oo.....",
]

private let bunnyPaw: [String] = [
    "..ob...ob...",
    "..ob...ob...",
    "..ob...ob...",
    ".opbo.opbo..",
    "..obbbbbo...",
    "..obwebweo..",
    "..obbpnbo...",
    "...obxbo..b.",
    "..obbbbbo...",
    ".obblllbbao.",
    "..ob.ob.....",
    "..oo.oo.....",
]

// MARK: - Hamster Sprites

private let hamsterStanding: [String] = [
    "............",
    "...oo..oo...",
    "..obbo.obbo.",
    "..obbbbbbbo.",
    "..obwebwebo.",
    "..opbbnbbpo.",
    "..obbbxbbbo.",
    "..obbbbbbbo.",
    ".obblllllbo.",
    ".obbbbbbbo..",
    "..ob..ob....",
    "..oo..oo....",
]

private let hamsterWalk1: [String] = [
    "............",
    "...oo..oo...",
    "..obbo.obbo.",
    "..obbbbbbbo.",
    "..obwebwebo.",
    "..opbbnbbpo.",
    "..obbbxbbbo.",
    "..obbbbbbbo.",
    ".obblllllbo.",
    ".obbbbbbbo..",
    "..ob...ob...",
    "..oo...oo...",
]

private let hamsterWalk2: [String] = [
    "............",
    "...oo..oo...",
    "..obbo.obbo.",
    "..obbbbbbbo.",
    "..obwebwebo.",
    "..opbbnbbpo.",
    "..obbbxbbbo.",
    "..obbbbbbbo.",
    ".obblllllbo.",
    ".obbbbbbbo..",
    "...ob..ob...",
    "...oo..oo...",
]

private let hamsterSit: [String] = [
    "............",
    "...oo..oo...",
    "..obbo.obbo.",
    "..obbbbbbbo.",
    "..obwebwebo.",
    "..opbbnbbpo.",
    "..obbbxbbbo.",
    "..obbbbbbbo.",
    ".obblllllbo.",
    ".obbbbbbbbo.",
    "..ooboobo...",
    "..oo.oo.....",
]

private let hamsterPaw: [String] = [
    "............",
    "...oo..oo...",
    "..obbo.obbo.",
    "..obbbbbbbo.",
    "..obwebwebo.",
    "..opbbnbbpo.",
    "..obbbxbbbo.",
    "..obbbbbbbo.",
    ".obblllllbo.",
    ".obbbbbbbo.b",
    "..ob..ob....",
    "..oo..oo....",
]

// MARK: - Fox Sprites

private let foxStanding: [String] = [
    ".oo.....oo..",
    "obbo...obbo.",
    "oddo...oddo.",
    ".obbbbbbbo..",
    ".obwebwebo..",
    "..obbbnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbo..",
    "oobbbbbbboo.",
    "obo.ob.ob.o.",
    "ao..oo.oo...",
]

private let foxWalk1: [String] = [
    ".oo.....oo..",
    "obbo...obbo.",
    "oddo...oddo.",
    ".obbbbbbbo..",
    ".obwebwebo..",
    "..obbbnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbo..",
    "oobbbbbbboo.",
    "obo.ob..ob.o",
    "ao..oo..oo..",
]

private let foxWalk2: [String] = [
    ".oo.....oo..",
    "obbo...obbo.",
    "oddo...oddo.",
    ".obbbbbbbo..",
    ".obwebwebo..",
    "..obbbnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obblllbbo..",
    "oobbbbbbboo.",
    "obo..ob.ob.o",
    "ao...oo.oo..",
]

private let foxSit: [String] = [
    ".oo.....oo..",
    "obbo...obbo.",
    "oddo...oddo.",
    ".obbbbbbbo..",
    ".obwebwebo..",
    "..obbbnbo...",
    "...obxbo....",
    "..obbbbbo...",
    ".obbblllbbo.",
    "oobbbbbbboo.",
    "obo.obo.ob..",
    "ao..oo..oo..",
]

private let foxPaw: [String] = [
    ".oo.....oo..",
    "obbo...obbo.",
    "oddo...oddo.",
    ".obbbbbbbo..",
    ".obwebwebo..",
    "..obbbnbo...",
    "...obxbo....",
    "..obbbbbo.b.",
    ".obblllbboo.",
    "oobbbbbbboo.",
    "obo.ob......",
    "ao..oo......",
]

// MARK: - Sprite Lookup

func getSprites(for species: PetSpecies) -> SpriteFrames {
    switch species {
    case .dog:
        return SpriteFrames(standing: dogStanding, walk1: dogWalk1, walk2: dogWalk2, sit: dogSit, paw: dogPaw)
    case .cat:
        return SpriteFrames(standing: catStanding, walk1: catWalk1, walk2: catWalk2, sit: catSit, paw: catPaw)
    case .bunny:
        return SpriteFrames(standing: bunnyStanding, walk1: bunnyWalk1, walk2: bunnyWalk2, sit: bunnySit, paw: bunnyPaw)
    case .hamster:
        return SpriteFrames(standing: hamsterStanding, walk1: hamsterWalk1, walk2: hamsterWalk2, sit: hamsterSit, paw: hamsterPaw)
    case .fox:
        return SpriteFrames(standing: foxStanding, walk1: foxWalk1, walk2: foxWalk2, sit: foxSit, paw: foxPaw)
    }
}

// MARK: - Color Palettes

func getBasePalette(for species: PetSpecies) -> [Character: Color] {
    switch species {
    case .dog:
        return [
            "o": Color(red: 0.35, green: 0.22, blue: 0.12),
            "b": Color(red: 0.58, green: 0.40, blue: 0.26),
            "d": Color(red: 0.40, green: 0.25, blue: 0.14),
            "l": Color(red: 0.87, green: 0.72, blue: 0.55),
            "w": Color.white,
            "e": Color(red: 0.08, green: 0.06, blue: 0.06),
            "n": Color(red: 0.12, green: 0.10, blue: 0.10),
            "p": Color(red: 0.85, green: 0.55, blue: 0.55),
            "c": Color(red: 0.90, green: 0.25, blue: 0.25),
            "a": Color(red: 0.87, green: 0.72, blue: 0.55),
            "x": Color(red: 0.58, green: 0.40, blue: 0.26),
        ]
    case .cat:
        return [
            "o": Color(red: 0.25, green: 0.25, blue: 0.28),
            "b": Color(red: 0.55, green: 0.55, blue: 0.60),
            "d": Color(red: 0.35, green: 0.35, blue: 0.38),
            "l": Color(red: 0.90, green: 0.90, blue: 0.92),
            "w": Color.white,
            "e": Color(red: 0.15, green: 0.50, blue: 0.15),
            "n": Color(red: 0.85, green: 0.55, blue: 0.55),
            "p": Color(red: 0.85, green: 0.55, blue: 0.55),
            "c": Color(red: 0.30, green: 0.45, blue: 0.80),
            "a": Color(red: 0.90, green: 0.90, blue: 0.92),
            "x": Color(red: 0.55, green: 0.55, blue: 0.60),
        ]
    case .bunny:
        return [
            "o": Color(red: 0.60, green: 0.58, blue: 0.55),
            "b": Color(red: 0.92, green: 0.90, blue: 0.88),
            "d": Color(red: 0.75, green: 0.73, blue: 0.70),
            "l": Color(red: 0.98, green: 0.96, blue: 0.95),
            "w": Color.white,
            "e": Color(red: 0.45, green: 0.15, blue: 0.15),
            "n": Color(red: 0.90, green: 0.55, blue: 0.60),
            "p": Color(red: 0.90, green: 0.60, blue: 0.65),
            "c": Color(red: 0.60, green: 0.30, blue: 0.70),
            "a": Color(red: 1.0, green: 1.0, blue: 1.0),
            "x": Color(red: 0.92, green: 0.90, blue: 0.88),
        ]
    case .hamster:
        return [
            "o": Color(red: 0.50, green: 0.32, blue: 0.15),
            "b": Color(red: 0.85, green: 0.60, blue: 0.25),
            "d": Color(red: 0.65, green: 0.42, blue: 0.18),
            "l": Color(red: 0.95, green: 0.92, blue: 0.85),
            "w": Color.white,
            "e": Color(red: 0.08, green: 0.06, blue: 0.06),
            "n": Color(red: 0.40, green: 0.25, blue: 0.15),
            "p": Color(red: 0.95, green: 0.65, blue: 0.65),
            "c": Color(red: 0.30, green: 0.65, blue: 0.35),
            "a": Color(red: 0.95, green: 0.92, blue: 0.85),
            "x": Color(red: 0.85, green: 0.60, blue: 0.25),
        ]
    case .fox:
        return [
            "o": Color(red: 0.50, green: 0.20, blue: 0.05),
            "b": Color(red: 0.85, green: 0.40, blue: 0.10),
            "d": Color(red: 0.15, green: 0.12, blue: 0.10),
            "l": Color(red: 0.95, green: 0.92, blue: 0.88),
            "w": Color.white,
            "e": Color(red: 0.65, green: 0.45, blue: 0.10),
            "n": Color(red: 0.10, green: 0.08, blue: 0.08),
            "p": Color(red: 0.85, green: 0.55, blue: 0.55),
            "c": Color(red: 0.30, green: 0.55, blue: 0.30),
            "a": Color(red: 1.0, green: 1.0, blue: 1.0),
            "x": Color(red: 0.85, green: 0.40, blue: 0.10),
        ]
    }
}

// MARK: - Pixel Pet View

struct PixelPetView: View {
    @ObservedObject var pet: PetState
    let size: CGFloat

    var body: some View {
        Canvas { ctx, sz in
            let frame = selectFrame()
            let palette = buildPalette()
            let spriteH = frame.count
            let spriteW = frame.first?.count ?? 12
            let pxSize = min(sz.width / CGFloat(spriteW), sz.height / CGFloat(spriteH))
            let ox = (sz.width - CGFloat(spriteW) * pxSize) / 2
            let oy = (sz.height - CGFloat(spriteH) * pxSize) / 2
            let flip = pet.walkDirection < 0

            let bobY = computeBob(pxSize: pxSize)
            let jumpY = computeJump(pxSize: pxSize)

            // Trick rotations
            var didRotate = false
            if let trick = pet.activeTrick {
                let t = pet.trickPhase
                var angle = 0.0
                switch trick {
                case .rollOver:
                    angle = t * 360
                    didRotate = true
                case .spin:
                    angle = t * 720
                    didRotate = true
                case .playDead:
                    if t < 0.3 { angle = t / 0.3 * 90 }
                    else if t < 0.8 { angle = 90 }
                    else { angle = 90 * max(0, 1.0 - (t - 0.8) / 0.2) }
                    didRotate = true
                default: break
                }
                if didRotate {
                    ctx.translateBy(x: sz.width / 2, y: sz.height / 2)
                    ctx.rotate(by: .degrees(angle))
                    ctx.translateBy(x: -sz.width / 2, y: -sz.height / 2)
                }
            }

            // Shadow
            if !didRotate {
                let shadowW = pxSize * CGFloat(spriteW) * 0.5
                let shadowY = oy + CGFloat(spriteH) * pxSize + pxSize
                ctx.fill(
                    Ellipse().path(in: CGRect(x: sz.width / 2 - shadowW / 2,
                                               y: shadowY + jumpY,
                                               width: shadowW, height: pxSize * 1.5)),
                    with: .color(.white.opacity(0.06))
                )
            }

            // Draw pixels
            for (row, line) in frame.enumerated() {
                for (col, ch) in line.enumerated() {
                    guard ch != Character(".") else { continue }
                    guard let color = palette[ch] else { continue }
                    let drawCol = flip ? (spriteW - 1 - col) : col
                    let x = ox + CGFloat(drawCol) * pxSize
                    let y = oy + CGFloat(row) * pxSize + bobY + jumpY
                    ctx.fill(
                        Rectangle().path(in: CGRect(x: x, y: y,
                                                     width: pxSize + 0.5, height: pxSize + 0.5)),
                        with: .color(color)
                    )
                }
            }

            // ZZZ overlay for sleeping
            if pet.mood == .sleeping && !didRotate {
                let zx = flip ? ox + 2 * pxSize : ox + CGFloat(spriteW - 2) * pxSize
                let zy = oy + bobY
                let zBob = sin(pet.breathPhase * 1.5) * pxSize
                ctx.draw(
                    Text("z").font(.system(size: pxSize * 2.5, weight: .bold)).foregroundColor(.cyan.opacity(0.8)),
                    at: CGPoint(x: zx, y: zy + zBob))
                ctx.draw(
                    Text("Z").font(.system(size: pxSize * 3, weight: .bold)).foregroundColor(.cyan.opacity(0.6)),
                    at: CGPoint(x: zx + pxSize * 2, y: zy - pxSize * 3 - zBob))
            }

            // Bark lines for speak/barking
            if (pet.activeTrick == .speak || pet.mood == .barking) && !didRotate {
                let bx = flip ? ox - pxSize : ox + CGFloat(spriteW) * pxSize
                let by = oy + pxSize * 3 + bobY + jumpY
                for i in 0..<3 {
                    let lineY = by + CGFloat(i) * pxSize * 1.5
                    let lineW = pxSize * (2 + CGFloat(i))
                    let lineX = flip ? bx - lineW : bx
                    ctx.fill(
                        Rectangle().path(in: CGRect(x: lineX, y: lineY,
                                                     width: lineW, height: pxSize * 0.7)),
                        with: .color(.white.opacity(0.6 - Double(i) * 0.15))
                    )
                }
            }
        }
        .frame(width: size, height: size)
    }

    // MARK: - Frame Selection

    private func selectFrame() -> [String] {
        let sprites = getSprites(for: pet.species)

        if let trick = pet.activeTrick {
            switch trick {
            case .sit: return sprites.sit
            case .shake, .highFive: return sprites.paw
            case .beg: return sprites.sit
            case .speak: return sprites.standing
            case .rollOver, .spin, .playDead: return sprites.standing
            }
        }

        switch pet.mood {
        case .sleeping:
            return sprites.sit
        case .eating:
            return sprites.standing
        case .playing, .happy:
            let frame = Int(pet.walkPhase * 2) % 2
            return frame == 0 ? sprites.walk1 : sprites.walk2
        case .idle, .angry, .sick, .barking:
            if !pet.isExpanded {
                let frame = Int(pet.walkPhase) % 2
                return frame == 0 ? sprites.walk1 : sprites.walk2
            }
            return sprites.standing
        }
    }

    // MARK: - Palette

    private func buildPalette() -> [Character: Color] {
        var pal = getBasePalette(for: pet.species)

        // Eye modifications
        switch currentEyeState() {
        case .closed:
            pal[Character("w")] = pal[Character("b")]
            pal[Character("e")] = pal[Character("o")]
        case .happy:
            pal[Character("w")] = pal[Character("b")]
        case .angry:
            pal[Character("w")] = Color.red.opacity(0.7)
        case .normal:
            break
        }

        // Mouth open
        if isMouthOpen() {
            pal[Character("x")] = Color(red: 0.3, green: 0.1, blue: 0.12)
        }

        // Blinking
        if pet.isBlinking && pet.activeTrick == nil {
            pal[Character("w")] = pal[Character("b")]
            pal[Character("e")] = pal[Character("o")]
        }

        return pal
    }

    private enum EyeState { case normal, closed, happy, angry }

    private func currentEyeState() -> EyeState {
        if let trick = pet.activeTrick {
            switch trick {
            case .playDead: return .closed
            case .beg: return .happy
            default: return .happy
            }
        }
        switch pet.mood {
        case .sleeping, .sick: return .closed
        case .happy, .playing, .eating: return .happy
        case .angry: return .angry
        default: return .normal
        }
    }

    private func isMouthOpen() -> Bool {
        if let trick = pet.activeTrick, trick == .speak {
            return sin(pet.trickPhase * .pi * 6) > 0
        }
        if pet.mood == .barking { return sin(pet.tailPhase * 4) > 0 }
        if pet.mood == .eating { return sin(pet.eatPhase * 3) > 0 }
        return false
    }

    // MARK: - Animation Offsets

    private func computeBob(pxSize: CGFloat) -> CGFloat {
        if pet.mood == .sleeping { return 0 }
        return sin(pet.breathPhase) * pxSize * 0.5
    }

    private func computeJump(pxSize: CGFloat) -> CGFloat {
        if let trick = pet.activeTrick {
            let t = pet.trickPhase
            switch trick {
            case .highFive: return -sin(t * .pi) * pxSize * 4
            case .beg: return -sin(t * .pi * 4) * pxSize * 0.5
            case .speak: return -max(0, sin(t * .pi * 6)) * pxSize
            default: return 0
            }
        }
        if pet.mood == .happy || pet.mood == .playing {
            return -abs(sin(pet.tailPhase * 2)) * pxSize * 1.5
        }
        return 0
    }
}
