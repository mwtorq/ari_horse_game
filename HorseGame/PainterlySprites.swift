import SpriteKit
import UIKit

/// Full visual rewrite (B6): connected swept silhouettes.
/// Proportions inspired by Barbie Horse Adventures: Ride and Rescue —
/// Horse Tales Emerald Valley soft lighting / ranch neutrals (not pink). Cached once for Metal SpriteKit.
enum PainterlySprites {
    private static var cache: [String: SKTexture] = [:]

    static func texture(key: String, size: CGSize, draw: (CGContext, CGSize) -> Void) -> SKTexture {
        if let hit = cache[key] { return hit }
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 2
        let drawSize = MetalTextureLimit.clampRendererSize(size, scale: format.scale)
        let image = UIGraphicsImageRenderer(size: drawSize, format: format).image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            draw(cg, drawSize)
        }
        let tex = SKTexture(image: MetalTextureLimit.clampImage(image))
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    /// Ride-and-Rescue proportions: longer legs (~55% of height), smaller refined head, connected neck.
    static func horse(coat: MorganCoat, size: CGSize = CGSize(width: 240, height: 180)) -> SKTexture {
        let colors = Theme.horseCoat(coat)
        return texture(key: "painterly-horse-ht-v4-\(coat.rawValue)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft cool HT contact shadow (not green blob)
            cg.setFillColor(UIColor(red: 0.14, green: 0.20, blue: 0.32, alpha: 0.18).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.14, y: h * 0.86, width: w * 0.68, height: h * 0.10))

            let body = colors.body.cgColor
            let mane = colors.mane.cgColor

            // Slender barrel (higher off ground — longer legs)
            cg.setFillColor(body)
            cg.fillEllipse(in: CGRect(x: w * 0.16, y: h * 0.34, width: w * 0.50, height: h * 0.28))
            // Shoulder / chest blend into neck
            cg.fillEllipse(in: CGRect(x: w * 0.48, y: h * 0.30, width: w * 0.22, height: h * 0.28))
            // Long arched neck (no seam)
            let neck = CGMutablePath()
            neck.move(to: CGPoint(x: w * 0.58, y: h * 0.42))
            neck.addQuadCurve(
                to: CGPoint(x: w * 0.78, y: h * 0.18),
                control: CGPoint(x: w * 0.72, y: h * 0.36)
            )
            neck.addQuadCurve(
                to: CGPoint(x: w * 0.68, y: h * 0.14),
                control: CGPoint(x: w * 0.76, y: h * 0.12)
            )
            neck.addQuadCurve(
                to: CGPoint(x: w * 0.54, y: h * 0.38),
                control: CGPoint(x: w * 0.58, y: h * 0.22)
            )
            neck.closeSubpath()
            cg.addPath(neck)
            cg.fillPath()
            // Smaller refined head (~12% of canvas)
            cg.fillEllipse(in: CGRect(x: w * 0.70, y: h * 0.08, width: w * 0.20, height: h * 0.14))
            cg.fillEllipse(in: CGRect(x: w * 0.86, y: h * 0.12, width: w * 0.09, height: h * 0.08))

            // Soft painterly highlight
            cg.setFillColor(UIColor.white.withAlphaComponent(0.14).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.26, y: h * 0.36, width: w * 0.26, height: h * 0.08))

            // Mane along crest
            cg.setFillColor(mane)
            for i in 0..<6 {
                let t = CGFloat(i) / 6
                cg.fillEllipse(in: CGRect(
                    x: w * (0.52 + t * 0.18),
                    y: h * (0.28 - t * 0.16),
                    width: w * 0.09,
                    height: h * 0.14
                ))
            }
            // Flowing tail
            cg.fillEllipse(in: CGRect(x: w * 0.02, y: h * 0.36, width: w * 0.14, height: h * 0.34))

            // Long slender legs (~48–55% of height from barrel to hoof)
            let legs: [(CGFloat, Bool)] = [(0.26, false), (0.36, false), (0.52, true), (0.62, true)]
            for (x, whiteSock) in legs {
                cg.setFillColor(body)
                let path = CGMutablePath()
                path.move(to: CGPoint(x: w * x, y: h * 0.52))
                path.addLine(to: CGPoint(x: w * (x + 0.038), y: h * 0.52))
                path.addLine(to: CGPoint(x: w * (x + 0.028), y: h * 0.90))
                path.addLine(to: CGPoint(x: w * (x - 0.008), y: h * 0.90))
                path.closeSubpath()
                cg.addPath(path)
                cg.fillPath()
                let sockColor = whiteSock && colors.socks
                    ? UIColor(white: 0.93, alpha: 1).cgColor
                    : UIColor(white: 0.12, alpha: 1).cgColor
                cg.setFillColor(sockColor)
                cg.fillEllipse(in: CGRect(x: w * (x - 0.012), y: h * 0.88, width: w * 0.05, height: h * 0.05))
            }

            cg.setFillColor(UIColor.black.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.80, y: h * 0.11, width: w * 0.028, height: h * 0.032))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.85).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.808, y: h * 0.116, width: w * 0.01, height: h * 0.012))
        }
    }

    static func rider(look: PlayerLook, size: CGSize = CGSize(width: 90, height: 150)) -> SKTexture {
        let skin: SKColor = {
            switch look.skin {
            case .light: return Theme.skinLight
            case .medium: return Theme.skinMedium
            case .dark: return Theme.skinDark
            }
        }()
        let hair: SKColor = {
            switch look.hairColor {
            case .brown: return Theme.hairBrown
            case .black: return Theme.hairBlack
            case .blonde: return Theme.hairBlonde
            case .auburn: return Theme.hairAuburn
            case .gray: return Theme.hairGray
            }
        }()
        let shirt = look.shirt.color
        let pants = look.pants.color
        let hairStyle = look.gender == .female ? look.girlHair.rawValue : look.boyHair.rawValue
        let key = "painterly-rider-ht-v4-\(look.gender.rawValue)-\(look.skin.rawValue)-\(look.hairColor.rawValue)-\(hairStyle)-\(look.shirt.rawValue)-\(look.pants.rawValue)"
        return texture(key: key, size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Long legs (~55% height) — Ride and Rescue connected proportions
            cg.setFillColor(pants.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.46, width: w * 0.16, height: h * 0.42))
            cg.fillEllipse(in: CGRect(x: w * 0.54, y: h * 0.46, width: w * 0.16, height: h * 0.42))
            cg.setFillColor(Theme.boots.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.24, y: h * 0.84, width: w * 0.22, height: h * 0.10))
            cg.fillEllipse(in: CGRect(x: w * 0.52, y: h * 0.84, width: w * 0.22, height: h * 0.10))
            // Narrow connected torso
            cg.setFillColor(shirt.cgColor)
            let torso = CGMutablePath()
            torso.move(to: CGPoint(x: w * 0.34, y: h * 0.26))
            torso.addLine(to: CGPoint(x: w * 0.66, y: h * 0.26))
            torso.addLine(to: CGPoint(x: w * 0.58, y: h * 0.52))
            torso.addLine(to: CGPoint(x: w * 0.42, y: h * 0.52))
            torso.closeSubpath()
            cg.addPath(torso)
            cg.fillPath()
            cg.fillEllipse(in: CGRect(x: w * 0.32, y: h * 0.22, width: w * 0.36, height: h * 0.16))
            // Smaller head
            cg.setFillColor(skin.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.36, y: h * 0.08, width: w * 0.28, height: h * 0.20))
            cg.setFillColor(hair.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.32, y: h * 0.04, width: w * 0.36, height: h * 0.14))
            if look.gender == .female {
                switch look.girlHair {
                case .bob, .wavyBob:
                    cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.12, width: w * 0.18, height: h * 0.14))
                    cg.fillEllipse(in: CGRect(x: w * 0.54, y: h * 0.12, width: w * 0.18, height: h * 0.14))
                case .braid, .ponytail:
                    cg.fillEllipse(in: CGRect(x: w * 0.58, y: h * 0.16, width: w * 0.14, height: h * 0.26))
                case .pigtails:
                    cg.fillEllipse(in: CGRect(x: w * 0.22, y: h * 0.12, width: w * 0.16, height: h * 0.18))
                    cg.fillEllipse(in: CGRect(x: w * 0.62, y: h * 0.12, width: w * 0.16, height: h * 0.18))
                case .bun:
                    cg.fillEllipse(in: CGRect(x: w * 0.40, y: h * 0.00, width: w * 0.20, height: h * 0.09))
                case .long, .wavyLong:
                    cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.14, width: w * 0.16, height: h * 0.24))
                    cg.fillEllipse(in: CGRect(x: w * 0.56, y: h * 0.14, width: w * 0.16, height: h * 0.24))
                }
            } else if look.boyHair == .shortPonytail {
                cg.fillEllipse(in: CGRect(x: w * 0.58, y: h * 0.10, width: w * 0.12, height: h * 0.16))
            }
            cg.setFillColor(Theme.helmet.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.34, y: h * 0.02, width: w * 0.32, height: h * 0.10))
            cg.setFillColor(UIColor.black.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.42, y: h * 0.15, width: w * 0.07, height: h * 0.04))
            cg.fillEllipse(in: CGRect(x: w * 0.52, y: h * 0.15, width: w * 0.07, height: h * 0.04))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.9).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.435, y: h * 0.158, width: w * 0.022, height: h * 0.016))
            cg.fillEllipse(in: CGRect(x: w * 0.535, y: h * 0.158, width: w * 0.022, height: h * 0.016))
        }
    }

    static func jumpFence(size: CGSize = CGSize(width: 112, height: 72)) -> SKTexture {
        texture(key: "painterly-jump-fence-ht-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft cool HT contact shadow
            cg.setFillColor(UIColor(red: 0.14, green: 0.20, blue: 0.30, alpha: 0.18).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.1, y: h * 0.82, width: w * 0.8, height: h * 0.12))
            // Standards — cream ranch neutrals
            cg.setFillColor(UIColor(red: 0.88, green: 0.84, blue: 0.74, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.08, y: h * 0.18, width: w * 0.08, height: h * 0.68))
            cg.fill(CGRect(x: w * 0.84, y: h * 0.18, width: w * 0.08, height: h * 0.68))
            // Soft wood rails
            cg.setFillColor(UIColor(red: 0.55, green: 0.38, blue: 0.24, alpha: 1).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.12, y: h * 0.48, width: w * 0.76, height: h * 0.12))
            cg.fillEllipse(in: CGRect(x: w * 0.12, y: h * 0.30, width: w * 0.76, height: h * 0.10))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.12).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.18, y: h * 0.50, width: w * 0.4, height: h * 0.05))
        }
    }

    static func skyWash(size: CGSize = CGSize(width: 320, height: 180)) -> SKTexture {
        texture(key: "painterly-sky-ht-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let colors = [
                UIColor(red: 0.30, green: 0.58, blue: 0.90, alpha: 1).cgColor,
                UIColor(red: 0.52, green: 0.74, blue: 0.94, alpha: 1).cgColor,
                UIColor(red: 0.84, green: 0.92, blue: 0.96, alpha: 1).cgColor
            ]
            let locs: [CGFloat] = [0, 0.55, 1]
            if let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors as CFArray, locations: locs) {
                cg.drawLinearGradient(
                    gradient,
                    start: CGPoint(x: 0, y: 0),
                    end: CGPoint(x: 0, y: h),
                    options: []
                )
            }
            // Soft cloud masses
            cg.setFillColor(UIColor.white.withAlphaComponent(0.35).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.1, y: h * 0.18, width: w * 0.28, height: h * 0.16))
            cg.fillEllipse(in: CGRect(x: w * 0.22, y: h * 0.12, width: w * 0.22, height: h * 0.14))
            cg.fillEllipse(in: CGRect(x: w * 0.55, y: h * 0.22, width: w * 0.32, height: h * 0.14))
        }
    }

    static func barn(size: CGSize = CGSize(width: 280, height: 200)) -> SKTexture {
        texture(key: "painterly-barn-ht-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft cool contact shadow
            cg.setFillColor(UIColor(red: 0.14, green: 0.20, blue: 0.30, alpha: 0.18).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.1, y: h * 0.82, width: w * 0.8, height: h * 0.12))
            // HT classic barn red (world-map-render)
            cg.setFillColor(UIColor(red: 0.72, green: 0.22, blue: 0.16, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.58))
            cg.setFillColor(UIColor.black.withAlphaComponent(0.06).cgColor)
            for i in 0..<6 {
                let x = w * (0.12 + CGFloat(i) * 0.13)
                cg.fill(CGRect(x: x, y: h * 0.32, width: w * 0.02, height: h * 0.48))
            }
            cg.setFillColor(UIColor(red: 0.38, green: 0.20, blue: 0.16, alpha: 1).cgColor)
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.02, y: h * 0.34))
            roof.addLine(to: CGPoint(x: w * 0.5, y: h * 0.06))
            roof.addLine(to: CGPoint(x: w * 0.98, y: h * 0.34))
            roof.closeSubpath()
            cg.addPath(roof)
            cg.fillPath()
            cg.setFillColor(Theme.barnTrim.cgColor)
            cg.fill(CGRect(x: w * 0.38, y: h * 0.48, width: w * 0.24, height: h * 0.36))
            cg.setFillColor(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.55, y: h * 0.62, width: w * 0.04, height: h * 0.05))
            cg.setFillColor(UIColor(red: 0.55, green: 0.72, blue: 0.85, alpha: 0.7).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.44, y: h * 0.22, width: w * 0.12, height: h * 0.10))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.14).cgColor)
            cg.fill(CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.3, height: h * 0.1))
        }
    }

    static func house(size: CGSize = CGSize(width: 200, height: 150)) -> SKTexture {
        texture(key: "painterly-house-v2", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            cg.setFillColor(UIColor(red: 0.2, green: 0.28, blue: 0.18, alpha: 0.18).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.12, y: h * 0.84, width: w * 0.76, height: h * 0.12))
            cg.setFillColor(UIColor(red: 0.86, green: 0.80, blue: 0.68, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.76, height: h * 0.48))
            cg.setFillColor(UIColor(red: 0.72, green: 0.62, blue: 0.48, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.08, y: h * 0.70, width: w * 0.84, height: h * 0.08))
            cg.setFillColor(UIColor(red: 0.32, green: 0.38, blue: 0.42, alpha: 1).cgColor)
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.04, y: h * 0.36))
            roof.addLine(to: CGPoint(x: w * 0.5, y: h * 0.08))
            roof.addLine(to: CGPoint(x: w * 0.96, y: h * 0.36))
            roof.closeSubpath()
            cg.addPath(roof)
            cg.fillPath()
            cg.setFillColor(UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.42, y: h * 0.48, width: w * 0.16, height: h * 0.28))
            cg.setFillColor(UIColor(red: 0.55, green: 0.72, blue: 0.88, alpha: 0.85).cgColor)
            cg.fill(CGRect(x: w * 0.18, y: h * 0.48, width: w * 0.14, height: h * 0.14))
            cg.fill(CGRect(x: w * 0.68, y: h * 0.48, width: w * 0.14, height: h * 0.14))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.12).cgColor)
            cg.fill(CGRect(x: w * 0.16, y: h * 0.36, width: w * 0.28, height: h * 0.08))
        }
    }

    static func shopFront(seed: String, size: CGSize = CGSize(width: 120, height: 90)) -> SKTexture {
        texture(key: "painterly-shop-v2-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let hash = seed.unicodeScalars.reduce(0) { ($0 &* 31 &+ Int($1.value)) & 0xffff }
            let hue = CGFloat(hash % 100) / 100
            let wall = UIColor(hue: 0.08 + hue * 0.06, saturation: 0.35, brightness: 0.72, alpha: 1)
            cg.setFillColor(wall.cgColor)
            cg.fill(CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.55))
            cg.setFillColor(UIColor(red: 0.35, green: 0.28, blue: 0.22, alpha: 1).cgColor)
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.02, y: h * 0.34))
            roof.addLine(to: CGPoint(x: w * 0.5, y: h * 0.10))
            roof.addLine(to: CGPoint(x: w * 0.98, y: h * 0.34))
            roof.closeSubpath()
            cg.addPath(roof)
            cg.fillPath()
            cg.setFillColor(UIColor(red: 0.45, green: 0.32, blue: 0.22, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.38, y: h * 0.48, width: w * 0.24, height: h * 0.32))
            cg.setFillColor(UIColor(red: 0.55, green: 0.72, blue: 0.88, alpha: 0.8).cgColor)
            cg.fill(CGRect(x: w * 0.14, y: h * 0.50, width: w * 0.18, height: h * 0.16))
            cg.fill(CGRect(x: w * 0.68, y: h * 0.50, width: w * 0.18, height: h * 0.16))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.1).cgColor)
            cg.fill(CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.3, height: h * 0.08))
        }
    }

    static func tree(seed: Int, size: CGSize = CGSize(width: 90, height: 110)) -> SKTexture {
        texture(key: "painterly-tree-ht-v4-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            cg.setFillColor(UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.42, y: h * 0.45, width: w * 0.16, height: h * 0.42))
            // HT saturated emerald canopy clumps
            let greens: [UIColor] = [
                UIColor(red: 0.32, green: 0.62, blue: 0.30, alpha: 1),
                UIColor(red: 0.42, green: 0.72, blue: 0.34, alpha: 1),
                UIColor(red: 0.24, green: 0.50, blue: 0.26, alpha: 1)
            ]
            for i in 0..<4 {
                cg.setFillColor(greens[(i + seed) % greens.count].cgColor)
                let ox = CGFloat((i * 17 + seed * 3) % 20) / 100 - 0.08
                cg.fillEllipse(in: CGRect(
                    x: w * (0.18 + ox),
                    y: h * (0.08 + CGFloat(i) * 0.08),
                    width: w * 0.64,
                    height: h * 0.42
                ))
            }
            cg.setFillColor(UIColor.white.withAlphaComponent(0.1).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.16, width: w * 0.28, height: h * 0.14))
        }
    }
}
