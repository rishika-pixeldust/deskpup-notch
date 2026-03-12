import SwiftUI

/// Realistic animated dog drawn with SwiftUI Canvas, driven by DogPose.
struct DogView: View {
    @ObservedObject var pet: PetState
    let size: CGFloat

    private var s: CGFloat { size / 90.0 }

    var body: some View {
        Canvas { ctx, canvasSize in
            let pose = pet.currentPose
            let s = self.s
            let cx = canvasSize.width / 2
            let cy = canvasSize.height * 0.55

            // Breathing
            let breathY = sin(pet.breathPhase) * 1.2 * s

            // Jump offset
            let jumpY = -pose.jumpHeight * 25 * s

            // Squish/stretch
            let scaleX: CGFloat = 1.0 + pose.squish * 0.3
            let scaleY: CGFloat = 1.0 - pose.squish * 0.2

            let facingLeft = pet.walkDirection < 0
            let dir: CGFloat = facingLeft ? -1 : 1

            // Apply roll transform
            if abs(pose.rollAngle) > 0.1 {
                // For spin trick: we interpret rollAngle > 180 as flipping
                let angle = Angle.degrees(pose.rollAngle)
                ctx.translateBy(x: cx, y: cy + jumpY)
                ctx.rotate(by: angle)
                ctx.translateBy(x: -cx, y: -(cy + jumpY))
            }

            // Apply overall transforms
            ctx.translateBy(x: cx, y: cy + jumpY + breathY)
            ctx.scaleBy(x: scaleX, y: scaleY)
            ctx.translateBy(x: -cx, y: -(cy + jumpY + breathY))

            let drawY = cy + jumpY + breathY

            // === SHADOW ===
            let shadowY = cy + 18 * s
            let shadowW = 30 * s * (1.0 - pose.jumpHeight * 0.5)
            ctx.fill(
                Ellipse().path(in: CGRect(x: cx - shadowW, y: shadowY, width: shadowW * 2, height: 5 * s)),
                with: .color(Color.white.opacity(0.06))
            )

            // === TAIL ===
            drawTail(ctx: &ctx, cx: cx, cy: drawY, s: s, dir: dir, pose: pose)

            // === BACK LEGS ===
            drawLeg(ctx: &ctx, x: cx - 12 * s * dir, y: drawY + 6 * s,
                    s: s, raised: pose.backLeftLeg, isBack: true)
            drawLeg(ctx: &ctx, x: cx - 7 * s * dir, y: drawY + 6 * s,
                    s: s, raised: pose.backRightLeg, isBack: true)

            // === BODY ===
            drawBody(ctx: &ctx, cx: cx, cy: drawY, s: s, dir: dir, pose: pose)

            // === FRONT LEGS ===
            drawLeg(ctx: &ctx, x: cx + 10 * s * dir, y: drawY + 6 * s,
                    s: s, raised: pose.frontLeftLeg, isBack: false)
            drawLeg(ctx: &ctx, x: cx + 15 * s * dir, y: drawY + 6 * s,
                    s: s, raised: pose.frontRightLeg, isBack: false)

            // === HEAD ===
            drawHead(ctx: &ctx, cx: cx, cy: drawY, s: s, dir: dir, pose: pose)

            // === BARK LINES ===
            if pose.showBarkLines {
                drawBarkLines(ctx: &ctx, cx: cx, cy: drawY, s: s, dir: dir)
            }

            // Walk animation: tiny bounce for front/back leg pairs
            // (already handled by breath + jumpHeight)
        }
        .frame(width: size, height: size)
        .opacity(pet.currentPose.opacity)
    }

    // MARK: - Body

    private func drawBody(ctx: inout GraphicsContext, cx: CGFloat, cy: CGFloat,
                          s: CGFloat, dir: CGFloat, pose: DogPose) {
        // Main body - rounder, more natural
        let bodyW: CGFloat = 36 * s
        let bodyH: CGFloat = 24 * s
        let bodyX = cx - bodyW / 2 - 2 * s * dir
        let bodyY = cy - 10 * s

        // Fur-colored body
        ctx.fill(
            Ellipse().path(in: CGRect(x: bodyX, y: bodyY, width: bodyW, height: bodyH)),
            with: .color(DogColors.body)
        )

        // Chest/belly - lighter underside
        let bellyW: CGFloat = 22 * s
        let bellyH: CGFloat = 14 * s
        ctx.fill(
            Ellipse().path(in: CGRect(x: cx - bellyW / 2, y: cy - 2 * s, width: bellyW, height: bellyH)),
            with: .color(DogColors.belly)
        )

        // Chest fluff (small arcs at the front)
        let chestX = cx + 12 * s * dir
        let chestY = cy - 4 * s
        for i in 0..<3 {
            let offset = CGFloat(i - 1) * 4 * s
            var fluff = Path()
            fluff.addArc(center: CGPoint(x: chestX, y: chestY + offset),
                        radius: 3 * s,
                        startAngle: .degrees(dir > 0 ? -60 : 120),
                        endAngle: .degrees(dir > 0 ? 60 : 240),
                        clockwise: dir < 0)
            ctx.stroke(fluff, with: .color(DogColors.belly), lineWidth: 1.5 * s)
        }

        // Collar
        let collarY = cy - 5 * s
        let collarX = cx + 8 * s * dir
        ctx.fill(
            Capsule().path(in: CGRect(x: collarX - 8 * s, y: collarY, width: 16 * s, height: 4 * s)),
            with: .color(DogColors.collar)
        )
        // Collar tag
        ctx.fill(
            Circle().path(in: CGRect(x: collarX - 2 * s, y: collarY + 3 * s, width: 4 * s, height: 4 * s)),
            with: .color(DogColors.collarTag)
        )
    }

    // MARK: - Legs

    private func drawLeg(ctx: inout GraphicsContext, x: CGFloat, y: CGFloat,
                         s: CGFloat, raised: Double, isBack: Bool) {
        let legH = 14 * s * (1.0 - raised * 0.6)
        let legW = 6 * s
        let color = isBack ? DogColors.bodyDark : DogColors.body

        // Leg raised = shorter + angled outward
        let offsetX = raised * 8 * s
        let offsetY = -raised * 10 * s

        let legRect = CGRect(x: x - legW / 2 + offsetX, y: y + offsetY, width: legW, height: legH)
        ctx.fill(RoundedRectangle(cornerRadius: 3 * s).path(in: legRect), with: .color(color))

        // Paw
        let pawY = y + offsetY + legH - 2 * s
        let pawRect = CGRect(x: x - legW / 2 - 1 * s + offsetX, y: pawY, width: legW + 2 * s, height: 5 * s)
        ctx.fill(Ellipse().path(in: pawRect), with: .color(DogColors.paw))

        // Toe lines
        for t in [-1.5, 0, 1.5] as [CGFloat] {
            var toe = Path()
            toe.move(to: CGPoint(x: x + t * s + offsetX, y: pawY + 1 * s))
            toe.addLine(to: CGPoint(x: x + t * s + offsetX, y: pawY + 3.5 * s))
            ctx.stroke(toe, with: .color(DogColors.bodyDark), lineWidth: 0.7 * s)
        }
    }

    // MARK: - Head

    private func drawHead(ctx: inout GraphicsContext, cx: CGFloat, cy: CGFloat,
                          s: CGFloat, dir: CGFloat, pose: DogPose) {
        let headCX = cx + 20 * s * dir
        let headCY = cy - 12 * s
        // Ear flop amount based on perk
        let earFlop = 1.0 - pose.earPerk

        // === EARS (behind head) ===
        // Far ear
        let farEarX = headCX - 8 * s * dir
        let farEarY = headCY - 10 * s
        drawEar(ctx: &ctx, x: farEarX, y: farEarY, s: s, flop: earFlop, side: -dir)

        // === HEAD SHAPE ===
        let headR: CGFloat = 15 * s
        // Slightly oval head
        ctx.fill(
            Ellipse().path(in: CGRect(x: headCX - headR, y: headCY - headR * 0.9,
                                       width: headR * 2, height: headR * 1.8)),
            with: .color(DogColors.body)
        )

        // Snout - protruding muzzle
        let snoutX = headCX + 10 * s * dir
        let snoutY = headCY + 4 * s
        let snoutW: CGFloat = 14 * s
        let snoutH: CGFloat = 10 * s
        ctx.fill(
            Ellipse().path(in: CGRect(x: snoutX - snoutW / 2, y: snoutY - snoutH / 2,
                                       width: snoutW, height: snoutH)),
            with: .color(DogColors.snout)
        )

        // Near ear (in front of head)
        let nearEarX = headCX + 4 * s * dir
        let nearEarY = headCY - 10 * s
        drawEar(ctx: &ctx, x: nearEarX, y: nearEarY, s: s, flop: earFlop, side: dir)

        // === EYES ===
        let eyeSpacing: CGFloat = 7 * s
        let eyeY = headCY - 1 * s
        let eyeLX = headCX - 3 * s * dir
        let eyeRX = headCX + (eyeSpacing - 3 * s) * dir
        drawEyes(ctx: &ctx, lx: eyeLX, rx: eyeRX, y: eyeY, s: s, type: pose.eyeType, dir: dir)

        // === EYEBROWS ===
        if pose.eyeType == .angry {
            drawAngryBrows(ctx: &ctx, lx: eyeLX, rx: eyeRX, y: eyeY, s: s, dir: dir)
        } else if pose.eyeType == .pleading {
            drawPleadingBrows(ctx: &ctx, lx: eyeLX, rx: eyeRX, y: eyeY, s: s, dir: dir)
        }

        // === NOSE ===
        let noseX = snoutX + 3 * s * dir
        let noseY = snoutY - 1 * s
        // Heart-shaped nose
        ctx.fill(
            Ellipse().path(in: CGRect(x: noseX - 3.5 * s, y: noseY - 2.5 * s, width: 7 * s, height: 5 * s)),
            with: .color(DogColors.nose)
        )
        // Nose shine
        ctx.fill(
            Ellipse().path(in: CGRect(x: noseX - 1 * s, y: noseY - 2 * s, width: 2.5 * s, height: 1.5 * s)),
            with: .color(Color.white.opacity(0.3))
        )

        // === MOUTH ===
        let mouthY = snoutY + 3 * s
        let mouthOpen = pose.mouthOpen
        if mouthOpen > 0.1 {
            // Open mouth
            let mouthH = 6 * s * mouthOpen
            ctx.fill(
                Ellipse().path(in: CGRect(x: noseX - 5 * s, y: mouthY - 1 * s,
                                           width: 10 * s, height: mouthH)),
                with: .color(DogColors.mouthInside)
            )
            // Tongue
            if pose.showTongue || mouthOpen > 0.5 {
                let tongueH = 8 * s * mouthOpen
                ctx.fill(
                    Ellipse().path(in: CGRect(x: noseX - 3 * s, y: mouthY + 1 * s,
                                               width: 6 * s, height: tongueH)),
                    with: .color(DogColors.tongue)
                )
                // Tongue line
                var tLine = Path()
                tLine.move(to: CGPoint(x: noseX, y: mouthY + 2 * s))
                tLine.addLine(to: CGPoint(x: noseX, y: mouthY + 1 * s + tongueH * 0.7))
                ctx.stroke(tLine, with: .color(DogColors.tongueLine), lineWidth: 0.7 * s)
            }
        } else {
            // Closed mouth - small smile line
            var smile = Path()
            smile.addArc(center: CGPoint(x: noseX, y: mouthY),
                        radius: 4 * s,
                        startAngle: .degrees(10), endAngle: .degrees(170),
                        clockwise: false)
            ctx.stroke(smile, with: .color(DogColors.bodyDark), lineWidth: 1 * s)
        }

        // Whisker dots
        for wy in [-1, 1, 3] as [CGFloat] {
            ctx.fill(
                Circle().path(in: CGRect(x: snoutX + 6 * s * dir - 1 * s, y: snoutY + wy * s - 0.5 * s,
                                          width: 1.2 * s, height: 1.2 * s)),
                with: .color(DogColors.bodyDark.opacity(0.5))
            )
        }

        // === ZZZ for sleeping ===
        if pose.eyeType == .closed && pet.mood == .sleeping {
            let zx = headCX + 14 * s * dir
            let zy = headCY - 16 * s
            let zBob = sin(pet.breathPhase * 1.5)
            ctx.draw(
                Text("z").font(.system(size: 7 * s, weight: .medium)).foregroundColor(.cyan.opacity(0.8)),
                at: CGPoint(x: zx, y: zy + zBob * 2 * s))
            ctx.draw(
                Text("Z").font(.system(size: 9 * s, weight: .bold)).foregroundColor(.cyan.opacity(0.6)),
                at: CGPoint(x: zx + 5 * s, y: zy - 8 * s - zBob * 2 * s))
            ctx.draw(
                Text("Z").font(.system(size: 11 * s, weight: .bold)).foregroundColor(.cyan.opacity(0.4)),
                at: CGPoint(x: zx + 10 * s, y: zy - 18 * s + zBob * 1.5 * s))
        }
    }

    // MARK: - Ears

    private func drawEar(ctx: inout GraphicsContext, x: CGFloat, y: CGFloat,
                         s: CGFloat, flop: Double, side: CGFloat) {
        var ear = Path()
        // Pointed ear that flops based on earPerk
        let tipX = x + side * 3 * s
        let tipY = y - 16 * s + flop * 10 * s
        let baseL = CGPoint(x: x - 5 * s, y: y)
        let baseR = CGPoint(x: x + 5 * s, y: y)
        let tip = CGPoint(x: tipX + side * flop * 5 * s, y: tipY)

        ear.move(to: baseL)
        ear.addQuadCurve(to: tip, control: CGPoint(x: x - 3 * s, y: y - 10 * s))
        ear.addQuadCurve(to: baseR, control: CGPoint(x: x + 3 * s, y: y - 10 * s))
        ear.closeSubpath()

        ctx.fill(ear, with: .color(DogColors.bodyDark))

        // Inner ear
        var inner = Path()
        let innerTip = CGPoint(x: tipX + side * flop * 4 * s, y: tipY + 3 * s)
        inner.move(to: CGPoint(x: x - 2 * s, y: y))
        inner.addQuadCurve(to: innerTip, control: CGPoint(x: x - 1 * s, y: y - 7 * s))
        inner.addQuadCurve(to: CGPoint(x: x + 2 * s, y: y), control: CGPoint(x: x + 1 * s, y: y - 7 * s))
        inner.closeSubpath()
        ctx.fill(inner, with: .color(DogColors.earInner))
    }

    // MARK: - Eyes

    private func drawEyes(ctx: inout GraphicsContext, lx: CGFloat, rx: CGFloat,
                          y: CGFloat, s: CGFloat, type: DogPose.EyeType, dir: CGFloat) {
        let r: CGFloat = 3.2 * s

        switch type {
        case .normal:
            for ex in [lx, rx] {
                // White
                ctx.fill(Circle().path(in: CGRect(x: ex - r, y: y - r, width: r * 2, height: r * 2)),
                         with: .color(.white))
                // Iris
                let irisR = r * 0.7
                ctx.fill(Circle().path(in: CGRect(x: ex - irisR + dir * 0.5 * s,
                                                   y: y - irisR + 0.3 * s,
                                                   width: irisR * 2, height: irisR * 2)),
                         with: .color(DogColors.iris))
                // Pupil
                let pupilR = r * 0.35
                ctx.fill(Circle().path(in: CGRect(x: ex - pupilR + dir * 1 * s,
                                                   y: y - pupilR + 0.5 * s,
                                                   width: pupilR * 2, height: pupilR * 2)),
                         with: .color(DogColors.eye))
                // Shine
                ctx.fill(Circle().path(in: CGRect(x: ex - r * 0.15 + dir * s,
                                                   y: y - r * 0.6,
                                                   width: r * 0.5, height: r * 0.5)),
                         with: .color(.white))
            }

        case .happy:
            for ex in [lx, rx] {
                var arc = Path()
                arc.addArc(center: CGPoint(x: ex, y: y + 1 * s),
                           radius: r * 0.8,
                           startAngle: .degrees(200), endAngle: .degrees(340), clockwise: false)
                ctx.stroke(arc, with: .color(DogColors.eye), lineWidth: 2 * s)
            }

        case .closed:
            for ex in [lx, rx] {
                var line = Path()
                line.move(to: CGPoint(x: ex - r, y: y))
                line.addQuadCurve(to: CGPoint(x: ex + r, y: y),
                                  control: CGPoint(x: ex, y: y + 2 * s))
                ctx.stroke(line, with: .color(DogColors.eye), lineWidth: 1.8 * s)
            }

        case .angry:
            for ex in [lx, rx] {
                ctx.fill(Circle().path(in: CGRect(x: ex - r * 0.7, y: y - r * 0.7,
                                                   width: r * 1.4, height: r * 1.4)),
                         with: .color(.white))
                ctx.fill(Circle().path(in: CGRect(x: ex - r * 0.4, y: y - r * 0.3,
                                                   width: r * 0.8, height: r * 0.8)),
                         with: .color(Color.red.opacity(0.8)))
            }

        case .dead:
            // X eyes
            for ex in [lx, rx] {
                var x1 = Path()
                x1.move(to: CGPoint(x: ex - r * 0.6, y: y - r * 0.6))
                x1.addLine(to: CGPoint(x: ex + r * 0.6, y: y + r * 0.6))
                ctx.stroke(x1, with: .color(DogColors.eye), lineWidth: 2 * s)
                var x2 = Path()
                x2.move(to: CGPoint(x: ex + r * 0.6, y: y - r * 0.6))
                x2.addLine(to: CGPoint(x: ex - r * 0.6, y: y + r * 0.6))
                ctx.stroke(x2, with: .color(DogColors.eye), lineWidth: 2 * s)
            }

        case .pleading:
            // Big shiny puppy eyes
            let bigR = r * 1.3
            for ex in [lx, rx] {
                ctx.fill(Circle().path(in: CGRect(x: ex - bigR, y: y - bigR,
                                                   width: bigR * 2, height: bigR * 2)),
                         with: .color(.white))
                let irisR = bigR * 0.75
                ctx.fill(Circle().path(in: CGRect(x: ex - irisR, y: y - irisR + 0.5 * s,
                                                   width: irisR * 2, height: irisR * 2)),
                         with: .color(DogColors.iris))
                let pupilR = bigR * 0.4
                ctx.fill(Circle().path(in: CGRect(x: ex - pupilR, y: y - pupilR + 1 * s,
                                                   width: pupilR * 2, height: pupilR * 2)),
                         with: .color(DogColors.eye))
                // Big double shine
                ctx.fill(Circle().path(in: CGRect(x: ex - bigR * 0.1 + s,
                                                   y: y - bigR * 0.5,
                                                   width: bigR * 0.45, height: bigR * 0.45)),
                         with: .color(.white))
                ctx.fill(Circle().path(in: CGRect(x: ex - bigR * 0.3,
                                                   y: y + bigR * 0.1,
                                                   width: bigR * 0.25, height: bigR * 0.25)),
                         with: .color(.white.opacity(0.6)))
            }
        }
    }

    // MARK: - Brows

    private func drawAngryBrows(ctx: inout GraphicsContext, lx: CGFloat, rx: CGFloat,
                                 y: CGFloat, s: CGFloat, dir: CGFloat) {
        for (ex, side) in [(lx, -1.0), (rx, 1.0)] {
            var brow = Path()
            brow.move(to: CGPoint(x: ex - 4 * s, y: y - 5 * s - side * 2 * s))
            brow.addLine(to: CGPoint(x: ex + 4 * s, y: y - 5 * s + side * 2 * s))
            ctx.stroke(brow, with: .color(DogColors.eye), lineWidth: 2 * s)
        }
    }

    private func drawPleadingBrows(ctx: inout GraphicsContext, lx: CGFloat, rx: CGFloat,
                                    y: CGFloat, s: CGFloat, dir: CGFloat) {
        for ex in [lx, rx] {
            var brow = Path()
            brow.addArc(center: CGPoint(x: ex, y: y - 6 * s),
                       radius: 4 * s,
                       startAngle: .degrees(200), endAngle: .degrees(340), clockwise: false)
            ctx.stroke(brow, with: .color(DogColors.bodyDark), lineWidth: 1.5 * s)
        }
    }

    // MARK: - Tail

    private func drawTail(ctx: inout GraphicsContext, cx: CGFloat, cy: CGFloat,
                          s: CGFloat, dir: CGFloat, pose: DogPose) {
        let tailBaseX = cx - 18 * s * dir
        let tailBaseY = cy - 6 * s
        let wagAmount = sin(pet.tailPhase * pose.tailWagSpeed) * 10 * s
        let upAmount = pose.tailUp * 10 * s

        // Tail curves up and wags
        let cp1 = CGPoint(x: tailBaseX - 6 * s * dir, y: tailBaseY - 10 * s - upAmount)
        let tipX = tailBaseX - 8 * s * dir + wagAmount
        let tipY = tailBaseY - 18 * s - upAmount

        var tail = Path()
        tail.move(to: CGPoint(x: tailBaseX, y: tailBaseY))
        tail.addQuadCurve(to: CGPoint(x: tipX, y: tipY), control: cp1)
        ctx.stroke(tail, with: .color(DogColors.body), lineWidth: 4.5 * s)

        // Fluffy tail tip
        ctx.fill(
            Circle().path(in: CGRect(x: tipX - 4 * s, y: tipY - 4 * s, width: 8 * s, height: 8 * s)),
            with: .color(DogColors.body)
        )
        // Tail highlight
        ctx.fill(
            Circle().path(in: CGRect(x: tipX - 2 * s, y: tipY - 3 * s, width: 4 * s, height: 3 * s)),
            with: .color(DogColors.belly.opacity(0.4))
        )
    }

    // MARK: - Bark Lines

    private func drawBarkLines(ctx: inout GraphicsContext, cx: CGFloat, cy: CGFloat,
                                s: CGFloat, dir: CGFloat) {
        let bx = cx + 30 * s * dir
        let by = cy - 10 * s
        let phase = sin(pet.tailPhase * 3)

        for i in 0..<3 {
            let offset = CGFloat(i) * 5 * s
            let len = (6 + CGFloat(i) * 2) * s
            var line = Path()
            line.move(to: CGPoint(x: bx + offset * dir, y: by - 4 * s + phase * 2 * s))
            line.addLine(to: CGPoint(x: bx + (offset + len) * dir, y: by - 4 * s + phase * 2 * s))
            ctx.stroke(line, with: .color(.white.opacity(0.7 - Double(i) * 0.2)), lineWidth: 2 * s)
        }
    }
}

// MARK: - Colors
enum DogColors {
    // Fur
    static let body = Color(red: 0.58, green: 0.40, blue: 0.26)       // warm brown
    static let bodyDark = Color(red: 0.40, green: 0.25, blue: 0.14)   // dark brown
    static let belly = Color(red: 0.87, green: 0.72, blue: 0.55)      // cream
    static let snout = Color(red: 0.82, green: 0.65, blue: 0.48)      // lighter muzzle
    static let paw = Color(red: 0.78, green: 0.60, blue: 0.42)        // paw pads

    // Ears
    static let earInner = Color(red: 0.85, green: 0.55, blue: 0.55)   // pinkish inner ear

    // Face
    static let eye = Color(red: 0.08, green: 0.06, blue: 0.06)        // near black
    static let iris = Color(red: 0.30, green: 0.18, blue: 0.10)       // dark brown iris
    static let nose = Color(red: 0.12, green: 0.10, blue: 0.10)       // dark nose

    // Mouth
    static let tongue = Color(red: 1.0, green: 0.45, blue: 0.55)      // pink tongue
    static let tongueLine = Color(red: 0.9, green: 0.35, blue: 0.45)  // tongue detail
    static let mouthInside = Color(red: 0.35, green: 0.12, blue: 0.15) // dark mouth

    // Accessories
    static let collar = Color(red: 0.90, green: 0.25, blue: 0.25)     // red collar
    static let collarTag = Color(red: 1.0, green: 0.85, blue: 0.20)   // gold tag
}
