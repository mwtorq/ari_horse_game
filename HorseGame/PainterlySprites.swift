import SpriteKit
import UIKit

/// B9 deep rewrite v5: high-res painterly atlases (4×), soft materials, feathered silhouettes.
/// Proportions: Ride and Rescue. Look: Horse Tales Emerald Valley ranch neutrals (not pink).
enum PainterlySprites {
    private static var cache: [String: SKTexture] = [:]

    static func texture(key: String, size: CGSize, draw: (CGContext, CGSize) -> Void) -> SKTexture {
        if let hit = cache[key] { return hit }
        let tex = PainterlyBrush.bake(size: size, draw: draw)
        cache[key] = tex
        return tex
    }

    // MARK: - Horse (Ride and Rescue proportions)

    static func horse(coat: MorganCoat, size: CGSize = CGSize(width: 360, height: 270)) -> SKTexture {
        let colors = Theme.horseCoat(coat)
        return texture(key: "painterly-horse-v5-\(coat.rawValue)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let body = UIColor(cgColor: colors.body.cgColor)
            let mane = UIColor(cgColor: colors.mane.cgColor)
            let shade = body.darkened(by: 0.20)
            let light = body.lightened(by: 0.24)

            // Soft contact shadow
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.46, y: h * 0.92),
                rx: w * 0.38,
                ry: h * 0.06,
                color: UIColor(red: 0.12, green: 0.20, blue: 0.16, alpha: 0.35)
            )

            // Slender barrel — layered wash (matte satin coat)
            let barrel = CGRect(x: w * 0.12, y: h * 0.30, width: w * 0.54, height: h * 0.32)
            PainterlyBrush.layeredWash(cg, rect: barrel, base: body, highlight: light, shade: shade)

            // Shoulder / chest blend
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.46, y: h * 0.26, width: w * 0.26, height: h * 0.32),
                base: body, highlight: light, shade: shade
            )

            // Long arched connected neck
            let neck = CGMutablePath()
            neck.move(to: CGPoint(x: w * 0.58, y: h * 0.44))
            neck.addQuadCurve(to: CGPoint(x: w * 0.82, y: h * 0.14), control: CGPoint(x: w * 0.76, y: h * 0.40))
            neck.addQuadCurve(to: CGPoint(x: w * 0.70, y: h * 0.10), control: CGPoint(x: w * 0.80, y: h * 0.08))
            neck.addQuadCurve(to: CGPoint(x: w * 0.52, y: h * 0.36), control: CGPoint(x: w * 0.56, y: h * 0.18))
            neck.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: neck, color: body, feather: 4)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.68, y: h * 0.22), rx: w * 0.06, ry: h * 0.10, color: light.withAlphaComponent(0.3))

            // Refined smaller head + muzzle
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.70, y: h * 0.04, width: w * 0.22, height: h * 0.16),
                base: body, highlight: light, shade: shade
            )
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.86, y: h * 0.08, width: w * 0.11, height: h * 0.10),
                base: body, highlight: light, shade: shade
            )
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.93, y: h * 0.14), rx: w * 0.02, ry: h * 0.015, color: shade.withAlphaComponent(0.5))

            // Soft ear
            let ear = CGMutablePath()
            ear.move(to: CGPoint(x: w * 0.74, y: h * 0.10))
            ear.addQuadCurve(to: CGPoint(x: w * 0.77, y: h * 0.01), control: CGPoint(x: w * 0.74, y: h * 0.03))
            ear.addQuadCurve(to: CGPoint(x: w * 0.80, y: h * 0.10), control: CGPoint(x: w * 0.80, y: h * 0.03))
            ear.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: ear, color: body, feather: 2)

            // Feathered mane along crest
            for i in 0..<12 {
                let t = CGFloat(i) / 12
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.50 + t * 0.26), y: h * (0.30 - t * 0.20)),
                    rx: w * (0.055 - t * 0.015),
                    ry: h * 0.09,
                    color: mane.withAlphaComponent(0.9 - t * 0.2)
                )
            }
            // Forelock strands
            for i in 0..<4 {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (0.76 + CGFloat(i) * 0.015), y: h * 0.08),
                    to: CGPoint(x: w * (0.78 + CGFloat(i) * 0.02), y: h * 0.18),
                    width: 3.5,
                    color: mane.withAlphaComponent(0.75)
                )
            }

            // Flowing feathered tail
            let tail = CGMutablePath()
            tail.move(to: CGPoint(x: w * 0.16, y: h * 0.38))
            tail.addQuadCurve(to: CGPoint(x: w * 0.01, y: h * 0.72), control: CGPoint(x: w * -0.02, y: h * 0.48))
            tail.addQuadCurve(to: CGPoint(x: w * 0.14, y: h * 0.74), control: CGPoint(x: w * 0.05, y: h * 0.82))
            tail.addQuadCurve(to: CGPoint(x: w * 0.18, y: h * 0.42), control: CGPoint(x: w * 0.08, y: h * 0.55))
            tail.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: tail, color: mane, feather: 5)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.06, y: h * 0.55), rx: w * 0.05, ry: h * 0.14, color: light.withAlphaComponent(0.12))

            // Long slender legs (~55% height) with soft taper strokes
            let legs: [(CGFloat, Bool)] = [(0.22, false), (0.33, false), (0.52, true), (0.63, true)]
            for (x, whiteSock) in legs {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.52),
                    to: CGPoint(x: w * (x + 0.01), y: h * 0.90),
                    width: w * 0.028,
                    color: body
                )
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (x + 0.008), y: h * 0.55),
                    to: CGPoint(x: w * (x + 0.012), y: h * 0.82),
                    width: w * 0.012,
                    color: shade.withAlphaComponent(0.35)
                )
                let sock = whiteSock && colors.socks
                    ? UIColor(white: 0.94, alpha: 1)
                    : UIColor(white: 0.10, alpha: 1)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + 0.008), y: h * 0.90), rx: w * 0.028, ry: h * 0.028, color: sock)
            }

            // Soft natural eye
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.80, y: h * 0.12), rx: w * 0.018, ry: h * 0.02, color: UIColor(white: 0.07, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.806, y: h * 0.115), rx: w * 0.006, ry: h * 0.007, color: UIColor.white.withAlphaComponent(0.9))
        }
    }

    // MARK: - Rider

    static func rider(look: PlayerLook, size: CGSize = CGSize(width: 128, height: 216)) -> SKTexture {
        let skinUI: UIColor = {
            switch look.skin {
            case .light: return UIColor(cgColor: Theme.skinLight.cgColor)
            case .medium: return UIColor(cgColor: Theme.skinMedium.cgColor)
            case .dark: return UIColor(cgColor: Theme.skinDark.cgColor)
            }
        }()
        let hairUI: UIColor = {
            switch look.hairColor {
            case .brown: return UIColor(cgColor: Theme.hairBrown.cgColor)
            case .black: return UIColor(cgColor: Theme.hairBlack.cgColor)
            case .blonde: return UIColor(cgColor: Theme.hairBlonde.cgColor)
            case .auburn: return UIColor(cgColor: Theme.hairAuburn.cgColor)
            case .gray: return UIColor(cgColor: Theme.hairGray.cgColor)
            }
        }()
        let shirtUI = UIColor(cgColor: look.shirt.color.cgColor)
        let pantsUI = UIColor(cgColor: look.pants.color.cgColor)
        let hairStyle = look.gender == .female ? look.girlHair.rawValue : look.boyHair.rawValue
        let key = "painterly-rider-v5-\(look.gender.rawValue)-\(look.skin.rawValue)-\(look.hairColor.rawValue)-\(hairStyle)-\(look.shirt.rawValue)-\(look.pants.rawValue)"
        return texture(key: key, size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.5, y: h * 0.94),
                rx: w * 0.32,
                ry: h * 0.035,
                color: UIColor(red: 0.12, green: 0.20, blue: 0.16, alpha: 0.28)
            )

            // Long legs (~55%)
            for x in [0.34, 0.58] as [CGFloat] {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.46),
                    to: CGPoint(x: w * x, y: h * 0.88),
                    width: w * 0.12,
                    color: pantsUI
                )
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (x + 0.02), y: h * 0.52),
                    to: CGPoint(x: w * (x + 0.02), y: h * 0.82),
                    width: w * 0.04,
                    color: pantsUI.darkened(by: 0.15).withAlphaComponent(0.4)
                )
            }
            // Boots
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.90), rx: w * 0.12, ry: h * 0.05, color: UIColor(cgColor: Theme.boots.cgColor))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.60, y: h * 0.90), rx: w * 0.12, ry: h * 0.05, color: UIColor(cgColor: Theme.boots.cgColor))

            // Narrow waist torso
            let torso = CGMutablePath()
            torso.move(to: CGPoint(x: w * 0.34, y: h * 0.24))
            torso.addQuadCurve(to: CGPoint(x: w * 0.66, y: h * 0.24), control: CGPoint(x: w * 0.5, y: h * 0.21))
            torso.addQuadCurve(to: CGPoint(x: w * 0.58, y: h * 0.50), control: CGPoint(x: w * 0.70, y: h * 0.38))
            torso.addQuadCurve(to: CGPoint(x: w * 0.42, y: h * 0.50), control: CGPoint(x: w * 0.5, y: h * 0.53))
            torso.addQuadCurve(to: CGPoint(x: w * 0.34, y: h * 0.24), control: CGPoint(x: w * 0.30, y: h * 0.38))
            torso.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: torso, color: shirtUI, feather: 3)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.30), rx: w * 0.12, ry: h * 0.06, color: shirtUI.lightened(by: 0.25).withAlphaComponent(0.4))

            // Arms + hands
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.30, y: h * 0.28), to: CGPoint(x: w * 0.16, y: h * 0.38), width: w * 0.08, color: shirtUI)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.70, y: h * 0.28), to: CGPoint(x: w * 0.84, y: h * 0.38), width: w * 0.08, color: shirtUI)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.40), rx: w * 0.05, ry: h * 0.035, color: skinUI)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.40), rx: w * 0.05, ry: h * 0.035, color: skinUI)

            // Smaller refined head
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.36, y: h * 0.08, width: w * 0.28, height: h * 0.20),
                base: skinUI,
                highlight: skinUI.lightened(by: 0.12),
                shade: skinUI.darkened(by: 0.1)
            )

            // Hair mass + styles
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.10), rx: w * 0.20, ry: h * 0.09, color: hairUI)
            if look.gender == .female {
                switch look.girlHair {
                case .bob, .wavyBob:
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.16), rx: w * 0.1, ry: h * 0.08, color: hairUI)
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.66, y: h * 0.16), rx: w * 0.1, ry: h * 0.08, color: hairUI)
                case .braid, .ponytail:
                    PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.64, y: h * 0.14), to: CGPoint(x: w * 0.70, y: h * 0.40), width: w * 0.08, color: hairUI)
                case .pigtails:
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.18), rx: w * 0.09, ry: h * 0.09, color: hairUI)
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.18), rx: w * 0.09, ry: h * 0.09, color: hairUI)
                case .bun:
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.04), rx: w * 0.1, ry: h * 0.05, color: hairUI)
                case .long, .wavyLong:
                    PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.34, y: h * 0.14), to: CGPoint(x: w * 0.30, y: h * 0.38), width: w * 0.1, color: hairUI)
                    PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.66, y: h * 0.14), to: CGPoint(x: w * 0.70, y: h * 0.38), width: w * 0.1, color: hairUI)
                }
            } else if look.boyHair == .shortPonytail {
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.62, y: h * 0.10), to: CGPoint(x: w * 0.70, y: h * 0.24), width: w * 0.07, color: hairUI)
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.07), rx: w * 0.08, ry: h * 0.03, color: hairUI.lightened(by: 0.28).withAlphaComponent(0.4))

            // Helmet
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.06), rx: w * 0.17, ry: h * 0.055, color: UIColor(cgColor: Theme.helmet.cgColor))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.04), rx: w * 0.08, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.18))

            // Soft eyes
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.44, y: h * 0.16), rx: w * 0.035, ry: h * 0.02, color: UIColor(white: 0.08, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.16), rx: w * 0.035, ry: h * 0.02, color: UIColor(white: 0.08, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.45, y: h * 0.155), rx: w * 0.012, ry: h * 0.008, color: UIColor.white.withAlphaComponent(0.9))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.57, y: h * 0.155), rx: w * 0.012, ry: h * 0.008, color: UIColor.white.withAlphaComponent(0.9))
        }
    }

    // MARK: - Environment

    static func distantHills(size: CGSize = CGSize(width: 640, height: 180)) -> SKTexture {
        texture(key: "painterly-hills-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft sky blend behind hills
            let sky = [
                UIColor(red: 0.55, green: 0.75, blue: 0.92, alpha: 0).cgColor,
                UIColor(red: 0.45, green: 0.62, blue: 0.48, alpha: 0.55).cgColor
            ] as CFArray
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: sky, locations: [0, 1]) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 0, y: h), options: [])
            }
            let bands: [(UIColor, CGFloat)] = [
                (UIColor(red: 0.42, green: 0.58, blue: 0.40, alpha: 0.85), 0.55),
                (UIColor(red: 0.36, green: 0.52, blue: 0.38, alpha: 0.9), 0.70),
                (UIColor(red: 0.30, green: 0.46, blue: 0.34, alpha: 0.95), 0.85)
            ]
            for (color, baseY) in bands {
                let path = CGMutablePath()
                path.move(to: CGPoint(x: 0, y: h))
                path.addLine(to: CGPoint(x: 0, y: h * baseY))
                var x: CGFloat = 0
                while x < w {
                    let peak = h * (baseY - 0.12 - 0.08 * sin(x * 0.012))
                    path.addQuadCurve(to: CGPoint(x: x + 60, y: h * baseY), control: CGPoint(x: x + 30, y: peak))
                    x += 60
                }
                path.addLine(to: CGPoint(x: w, y: h))
                path.closeSubpath()
                PainterlyBrush.filledSoftPath(cg, path: path, color: color, feather: 6)
            }
        }
    }

    static func skyWash(size: CGSize = CGSize(width: 512, height: 280)) -> SKTexture {
        texture(key: "painterly-sky-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let colors = [
                UIColor(cgColor: Theme.skyTop.cgColor).cgColor,
                UIColor(cgColor: Theme.skyMid.cgColor).cgColor,
                UIColor(cgColor: Theme.skyBottom.cgColor).cgColor
            ] as CFArray
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 0.5, 1]) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 0, y: h), options: [])
            }
            // Soft layered clouds
            for c in [
                CGPoint(x: w * 0.18, y: h * 0.22),
                CGPoint(x: w * 0.42, y: h * 0.16),
                CGPoint(x: w * 0.70, y: h * 0.24),
                CGPoint(x: w * 0.88, y: h * 0.18)
            ] {
                PainterlyBrush.softBlob(cg, center: c, rx: w * 0.16, ry: h * 0.08, color: UIColor.white.withAlphaComponent(0.40))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x + w * 0.06, y: c.y - h * 0.03), rx: w * 0.10, ry: h * 0.06, color: UIColor.white.withAlphaComponent(0.28))
            }
        }
    }

    static func jumpFence(size: CGSize = CGSize(width: 160, height: 100)) -> SKTexture {
        texture(key: "painterly-jump-fence-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.90), rx: w * 0.42, ry: h * 0.07, color: UIColor(red: 0.14, green: 0.22, blue: 0.16, alpha: 0.28))
            let post = UIColor(red: 0.74, green: 0.70, blue: 0.58, alpha: 1)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.12, y: h * 0.18), to: CGPoint(x: w * 0.12, y: h * 0.85), width: w * 0.08, color: post)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.88, y: h * 0.18), to: CGPoint(x: w * 0.88, y: h * 0.85), width: w * 0.08, color: post)
            let rail = UIColor(red: 0.56, green: 0.40, blue: 0.26, alpha: 1)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.14, y: h * 0.52), to: CGPoint(x: w * 0.86, y: h * 0.52), width: h * 0.1, color: rail)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.14, y: h * 0.34), to: CGPoint(x: w * 0.86, y: h * 0.34), width: h * 0.08, color: rail)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.4, y: h * 0.50), rx: w * 0.2, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.16))
        }
    }

    static func barn(size: CGSize = CGSize(width: 360, height: 260)) -> SKTexture {
        texture(key: "painterly-barn-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.90), rx: w * 0.42, ry: h * 0.07, color: UIColor(red: 0.14, green: 0.22, blue: 0.16, alpha: 0.3))
            let wall = UIColor(red: 0.64, green: 0.30, blue: 0.24, alpha: 1)
            let body = UIBezierPath(roundedRect: CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.56), cornerRadius: 8)
            PainterlyBrush.filledSoftPath(cg, path: body.cgPath, color: wall, feather: 4)
            // Soft board washes
            for i in 0..<6 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.16 + CGFloat(i) * 0.13), y: h * 0.55),
                    rx: w * 0.02,
                    ry: h * 0.22,
                    color: UIColor.black.withAlphaComponent(0.06)
                )
            }
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.02, y: h * 0.34))
            roof.addQuadCurve(to: CGPoint(x: w * 0.5, y: h * 0.04), control: CGPoint(x: w * 0.26, y: h * 0.08))
            roof.addQuadCurve(to: CGPoint(x: w * 0.98, y: h * 0.34), control: CGPoint(x: w * 0.74, y: h * 0.08))
            roof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: roof, color: UIColor(red: 0.36, green: 0.22, blue: 0.18, alpha: 1), feather: 5)
            let door = UIBezierPath(roundedRect: CGRect(x: w * 0.38, y: h * 0.48, width: w * 0.24, height: h * 0.34), cornerRadius: 5)
            PainterlyBrush.filledSoftPath(cg, path: door.cgPath, color: UIColor(cgColor: Theme.barnTrim.cgColor), feather: 2)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.24), rx: w * 0.07, ry: h * 0.05, color: UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.8))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.36), rx: w * 0.16, ry: h * 0.06, color: UIColor.white.withAlphaComponent(0.16))
        }
    }

    static func house(size: CGSize = CGSize(width: 260, height: 190)) -> SKTexture {
        texture(key: "painterly-house-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.90), rx: w * 0.4, ry: h * 0.06, color: UIColor(red: 0.14, green: 0.22, blue: 0.16, alpha: 0.26))
            let cream = UIColor(red: 0.88, green: 0.82, blue: 0.70, alpha: 1)
            let body = UIBezierPath(roundedRect: CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.76, height: h * 0.48), cornerRadius: 6)
            PainterlyBrush.filledSoftPath(cg, path: body.cgPath, color: cream, feather: 3)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.08, y: h * 0.74), to: CGPoint(x: w * 0.92, y: h * 0.74), width: h * 0.08, color: UIColor(red: 0.70, green: 0.60, blue: 0.46, alpha: 1))
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.04, y: h * 0.36))
            roof.addQuadCurve(to: CGPoint(x: w * 0.5, y: h * 0.05), control: CGPoint(x: w * 0.28, y: h * 0.08))
            roof.addQuadCurve(to: CGPoint(x: w * 0.96, y: h * 0.36), control: CGPoint(x: w * 0.72, y: h * 0.08))
            roof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: roof, color: UIColor(red: 0.34, green: 0.40, blue: 0.42, alpha: 1), feather: 4)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.48), to: CGPoint(x: w * 0.5, y: h * 0.74), width: w * 0.14, color: UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.26, y: h * 0.54), rx: w * 0.08, ry: h * 0.07, color: UIColor(red: 0.52, green: 0.70, blue: 0.84, alpha: 0.88))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.54), rx: w * 0.08, ry: h * 0.07, color: UIColor(red: 0.52, green: 0.70, blue: 0.84, alpha: 0.88))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.30, y: h * 0.38), rx: w * 0.14, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.14))
        }
    }

    static func shopFront(seed: String, size: CGSize = CGSize(width: 150, height: 112)) -> SKTexture {
        texture(key: "painterly-shop-v5-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let hash = seed.unicodeScalars.reduce(0) { ($0 &* 31 &+ Int($1.value)) & 0xffff }
            let walls: [UIColor] = [
                UIColor(red: 0.86, green: 0.80, blue: 0.68, alpha: 1),
                UIColor(red: 0.62, green: 0.70, blue: 0.58, alpha: 1),
                UIColor(red: 0.72, green: 0.52, blue: 0.38, alpha: 1),
                UIColor(red: 0.78, green: 0.72, blue: 0.58, alpha: 1)
            ]
            let wall = walls[hash % walls.count]
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.90), rx: w * 0.4, ry: h * 0.06, color: UIColor(red: 0.14, green: 0.22, blue: 0.16, alpha: 0.22))
            let body = UIBezierPath(roundedRect: CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.55), cornerRadius: 5)
            PainterlyBrush.filledSoftPath(cg, path: body.cgPath, color: wall, feather: 3)
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.02, y: h * 0.34))
            roof.addLine(to: CGPoint(x: w * 0.5, y: h * 0.06))
            roof.addLine(to: CGPoint(x: w * 0.98, y: h * 0.34))
            roof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: roof, color: UIColor(red: 0.36, green: 0.30, blue: 0.24, alpha: 1), feather: 3)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.48), to: CGPoint(x: w * 0.5, y: h * 0.78), width: w * 0.2, color: UIColor(red: 0.45, green: 0.32, blue: 0.22, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.56), rx: w * 0.1, ry: h * 0.08, color: UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.82))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.76, y: h * 0.56), rx: w * 0.1, ry: h * 0.08, color: UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.82))
        }
    }

    static func tree(seed: Int, size: CGSize = CGSize(width: 140, height: 170)) -> SKTexture {
        texture(key: "painterly-tree-v5-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.92), rx: w * 0.28, ry: h * 0.05, color: UIColor(red: 0.12, green: 0.20, blue: 0.16, alpha: 0.28))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.88), to: CGPoint(x: w * 0.5, y: h * 0.45), width: w * 0.12, color: UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1))
            let greens: [UIColor] = [
                UIColor(red: 0.30, green: 0.56, blue: 0.32, alpha: 0.92),
                UIColor(red: 0.36, green: 0.64, blue: 0.38, alpha: 0.88),
                UIColor(red: 0.24, green: 0.48, blue: 0.28, alpha: 0.90),
                UIColor(red: 0.42, green: 0.68, blue: 0.40, alpha: 0.85)
            ]
            for i in 0..<7 {
                let ox = CGFloat((i * 19 + seed * 7) % 28) / 100 - 0.12
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.5 + ox), y: h * (0.22 + CGFloat(i) * 0.06)),
                    rx: w * (0.32 - CGFloat(i) * 0.015),
                    ry: h * 0.18,
                    color: greens[(i + seed) % greens.count]
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.18), rx: w * 0.14, ry: h * 0.08, color: UIColor.white.withAlphaComponent(0.14))
        }
    }

    static func debris(seed: Int, size: CGSize = CGSize(width: 48, height: 26)) -> SKTexture {
        texture(key: "painterly-debris-v5-\(seed)", size: size) { cg, sz in
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.5, y: sz.height * 0.55),
                rx: sz.width * 0.42,
                ry: sz.height * 0.32,
                color: UIColor(red: 0.48, green: 0.40, blue: 0.30, alpha: 0.88)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.38, y: sz.height * 0.42),
                rx: sz.width * 0.18,
                ry: sz.height * 0.14,
                color: UIColor.white.withAlphaComponent(0.12)
            )
        }
    }

    static func barrel(size: CGSize = CGSize(width: 44, height: 50)) -> SKTexture {
        texture(key: "painterly-barrel-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.88), rx: w * 0.4, ry: h * 0.1, color: UIColor(red: 0.12, green: 0.18, blue: 0.16, alpha: 0.28))
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.12, y: h * 0.12, width: w * 0.76, height: h * 0.72),
                base: UIColor(red: 0.68, green: 0.32, blue: 0.22, alpha: 1),
                highlight: UIColor.white,
                shade: UIColor(red: 0.35, green: 0.16, blue: 0.10, alpha: 1)
            )
            cg.setStrokeColor(UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 0.65).cgColor)
            cg.setLineWidth(2.5)
            cg.strokeEllipse(in: CGRect(x: w * 0.14, y: h * 0.30, width: w * 0.72, height: h * 0.12))
            cg.strokeEllipse(in: CGRect(x: w * 0.14, y: h * 0.52, width: w * 0.72, height: h * 0.12))
        }
    }

    static func arenaRing(size: CGSize = CGSize(width: 220, height: 140)) -> SKTexture {
        texture(key: "painterly-arena-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.5, y: h * 0.5),
                rx: w * 0.46,
                ry: h * 0.42,
                color: UIColor(cgColor: Theme.path.cgColor).withAlphaComponent(0.42)
            )
            cg.setStrokeColor(UIColor(cgColor: Theme.fence.cgColor).withAlphaComponent(0.85).cgColor)
            cg.setLineWidth(5)
            cg.setAllowsAntialiasing(true)
            cg.strokeEllipse(in: CGRect(x: 10, y: 10, width: w - 20, height: h - 20))
            cg.setStrokeColor(UIColor.white.withAlphaComponent(0.14).cgColor)
            cg.setLineWidth(2)
            cg.strokeEllipse(in: CGRect(x: 16, y: 16, width: w - 32, height: h - 32))
        }
    }
}

private extension UIColor {
    func darkened(by amount: CGFloat) -> UIColor {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        getRed(&r, green: &g, blue: &b, alpha: &a)
        return UIColor(red: max(0, r - amount), green: max(0, g - amount), blue: max(0, b - amount), alpha: a)
    }

    func lightened(by amount: CGFloat) -> UIColor {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        getRed(&r, green: &g, blue: &b, alpha: &a)
        return UIColor(red: min(1, r + amount), green: min(1, g + amount), blue: min(1, b + amount), alpha: a)
    }
}
