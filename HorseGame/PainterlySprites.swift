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
        let image = UIGraphicsImageRenderer(size: size, format: format).image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            draw(cg, size)
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    static func horse(coat: MorganCoat, size: CGSize = CGSize(width: 220, height: 160)) -> SKTexture {
        let colors = Theme.horseCoat(coat)
        return texture(key: "painterly-horse-\(coat.rawValue)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft cool ground shadow
            cg.setFillColor(UIColor(red: 0.25, green: 0.35, blue: 0.28, alpha: 0.18).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.12, y: h * 0.82, width: w * 0.7, height: h * 0.12))

            let body = colors.body.cgColor
            let mane = colors.mane.cgColor
            let sock = colors.socks
                ? UIColor(white: 0.93, alpha: 1).cgColor
                : UIColor(white: 0.12, alpha: 1).cgColor

            // Connected body mass (slender barrel)
            cg.setFillColor(body)
            cg.fillEllipse(in: CGRect(x: w * 0.18, y: h * 0.38, width: w * 0.52, height: h * 0.32))
            // Chest blend
            cg.fillEllipse(in: CGRect(x: w * 0.48, y: h * 0.36, width: w * 0.22, height: h * 0.30))
            // Long arched neck (overlapping — no seam)
            cg.fillEllipse(in: CGRect(x: w * 0.58, y: h * 0.16, width: w * 0.16, height: h * 0.42))
            // Refined head
            cg.fillEllipse(in: CGRect(x: w * 0.68, y: h * 0.10, width: w * 0.24, height: h * 0.18))
            // Muzzle taper
            cg.fillEllipse(in: CGRect(x: w * 0.86, y: h * 0.16, width: w * 0.10, height: h * 0.10))

            // Soft highlight (painterly, no outline)
            cg.setFillColor(UIColor.white.withAlphaComponent(0.16).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.40, width: w * 0.28, height: h * 0.10))

            // Mane draped along crest
            cg.setFillColor(mane)
            for i in 0..<5 {
                let t = CGFloat(i) / 5
                cg.fillEllipse(in: CGRect(
                    x: w * (0.55 - t * 0.08),
                    y: h * (0.12 + t * 0.18),
                    width: w * 0.10,
                    height: h * 0.16
                ))
            }
            // Tail flowing
            cg.fillEllipse(in: CGRect(x: w * 0.02, y: h * 0.40, width: w * 0.16, height: h * 0.36))

            // Long slender legs
            let legs: [(CGFloat, Bool)] = [(0.28, false), (0.38, false), (0.55, true), (0.64, true)]
            for (x, whiteSock) in legs {
                cg.setFillColor(body)
                let path = CGMutablePath()
                path.move(to: CGPoint(x: w * x, y: h * 0.58))
                path.addLine(to: CGPoint(x: w * (x + 0.045), y: h * 0.58))
                path.addLine(to: CGPoint(x: w * (x + 0.035), y: h * 0.88))
                path.addLine(to: CGPoint(x: w * (x - 0.01), y: h * 0.88))
                path.closeSubpath()
                cg.addPath(path)
                cg.fillPath()
                cg.setFillColor(whiteSock && colors.socks ? sock : UIColor(white: 0.12, alpha: 1).cgColor)
                cg.fillEllipse(in: CGRect(x: w * (x - 0.015), y: h * 0.86, width: w * 0.06, height: h * 0.06))
            }

            // Expressive eye
            cg.setFillColor(UIColor.black.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.80, y: h * 0.14, width: w * 0.035, height: h * 0.04))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.85).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.812, y: h * 0.148, width: w * 0.012, height: h * 0.014))
        }
    }

    static func rider(look: PlayerLook, size: CGSize = CGSize(width: 90, height: 140)) -> SKTexture {
        let skin = look.skin == .light ? Theme.skinLight : Theme.skinDark
        let hair: SKColor = {
            switch look.hairColor {
            case .brown: return Theme.hairBrown
            case .black: return Theme.hairBlack
            case .blonde: return Theme.hairBlonde
            }
        }()
        let shirt = look.shirt.color
        let pants = look.pants.color
        let hairStyle = look.gender == .female ? look.girlHair.rawValue : look.boyHair.rawValue
        let key = "painterly-rider-\(look.gender.rawValue)-\(look.skin.rawValue)-\(look.hairColor.rawValue)-\(hairStyle)-\(look.shirt.rawValue)-\(look.pants.rawValue)"
        return texture(key: key, size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Long legs (~52% height)
            cg.setFillColor(pants.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.48, width: w * 0.18, height: h * 0.40))
            cg.fillEllipse(in: CGRect(x: w * 0.52, y: h * 0.48, width: w * 0.18, height: h * 0.40))
            // Boots
            cg.setFillColor(Theme.boots.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.24, y: h * 0.82, width: w * 0.24, height: h * 0.12))
            cg.fillEllipse(in: CGRect(x: w * 0.50, y: h * 0.82, width: w * 0.24, height: h * 0.12))
            // Narrow waist torso (connected)
            cg.setFillColor(shirt.cgColor)
            let torso = CGMutablePath()
            torso.move(to: CGPoint(x: w * 0.34, y: h * 0.28))
            torso.addLine(to: CGPoint(x: w * 0.66, y: h * 0.28))
            torso.addLine(to: CGPoint(x: w * 0.60, y: h * 0.55))
            torso.addLine(to: CGPoint(x: w * 0.40, y: h * 0.55))
            torso.closeSubpath()
            cg.addPath(torso)
            cg.fillPath()
            cg.fillEllipse(in: CGRect(x: w * 0.32, y: h * 0.24, width: w * 0.36, height: h * 0.18))
            // Head
            cg.setFillColor(skin.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.34, y: h * 0.08, width: w * 0.32, height: h * 0.24))
            // Soft hair mass by style
            cg.setFillColor(hair.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.30, y: h * 0.04, width: w * 0.40, height: h * 0.16))
            if look.gender == .female {
                switch look.girlHair {
                case .bob, .wavyBob:
                    cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.12, width: w * 0.18, height: h * 0.14))
                    cg.fillEllipse(in: CGRect(x: w * 0.54, y: h * 0.12, width: w * 0.18, height: h * 0.14))
                case .braid, .ponytail:
                    cg.fillEllipse(in: CGRect(x: w * 0.58, y: h * 0.18, width: w * 0.14, height: h * 0.28))
                case .pigtails:
                    cg.fillEllipse(in: CGRect(x: w * 0.22, y: h * 0.12, width: w * 0.16, height: h * 0.20))
                    cg.fillEllipse(in: CGRect(x: w * 0.62, y: h * 0.12, width: w * 0.16, height: h * 0.20))
                case .bun:
                    cg.fillEllipse(in: CGRect(x: w * 0.40, y: h * 0.00, width: w * 0.20, height: h * 0.10))
                case .long, .wavyLong:
                    cg.fillEllipse(in: CGRect(x: w * 0.28, y: h * 0.14, width: w * 0.16, height: h * 0.26))
                    cg.fillEllipse(in: CGRect(x: w * 0.56, y: h * 0.14, width: w * 0.16, height: h * 0.26))
                }
            } else if look.boyHair == .shortPonytail {
                cg.fillEllipse(in: CGRect(x: w * 0.58, y: h * 0.10, width: w * 0.12, height: h * 0.18))
            }
            // Helmet when mounted look
            cg.setFillColor(Theme.helmet.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.32, y: h * 0.02, width: w * 0.36, height: h * 0.12))
            // Face accents (slightly larger almond eyes)
            cg.setFillColor(UIColor.black.cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.40, y: h * 0.16, width: w * 0.08, height: h * 0.05))
            cg.fillEllipse(in: CGRect(x: w * 0.52, y: h * 0.16, width: w * 0.08, height: h * 0.05))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.9).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.42, y: h * 0.17, width: w * 0.025, height: h * 0.02))
            cg.fillEllipse(in: CGRect(x: w * 0.54, y: h * 0.17, width: w * 0.025, height: h * 0.02))
        }
    }

    static func barn(size: CGSize = CGSize(width: 280, height: 200)) -> SKTexture {
        texture(key: "painterly-barn-v2", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft ground shadow
            cg.setFillColor(UIColor(red: 0.2, green: 0.28, blue: 0.18, alpha: 0.2).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.1, y: h * 0.82, width: w * 0.8, height: h * 0.12))
            cg.setFillColor(UIColor(red: 0.62, green: 0.26, blue: 0.22, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.58))
            // Board suggestion (soft vertical washes)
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
            // Solid door (no bars)
            cg.setFillColor(Theme.barnTrim.cgColor)
            cg.fill(CGRect(x: w * 0.38, y: h * 0.48, width: w * 0.24, height: h * 0.36))
            cg.setFillColor(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.55, y: h * 0.62, width: w * 0.04, height: h * 0.05))
            // Loft window
            cg.setFillColor(UIColor(red: 0.55, green: 0.72, blue: 0.85, alpha: 0.7).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.44, y: h * 0.22, width: w * 0.12, height: h * 0.10))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.14).cgColor)
            cg.fill(CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.3, height: h * 0.1))
        }
    }

    static func house(size: CGSize = CGSize(width: 200, height: 150)) -> SKTexture {
        texture(key: "painterly-house-v1", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            cg.setFillColor(UIColor(red: 0.2, green: 0.28, blue: 0.18, alpha: 0.18).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.12, y: h * 0.84, width: w * 0.76, height: h * 0.12))
            // Body — ranch cream (not pink)
            cg.setFillColor(UIColor(red: 0.86, green: 0.80, blue: 0.68, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.76, height: h * 0.48))
            // Porch
            cg.setFillColor(UIColor(red: 0.72, green: 0.62, blue: 0.48, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.08, y: h * 0.70, width: w * 0.84, height: h * 0.08))
            // Roof
            cg.setFillColor(UIColor(red: 0.32, green: 0.38, blue: 0.42, alpha: 1).cgColor)
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.04, y: h * 0.36))
            roof.addLine(to: CGPoint(x: w * 0.5, y: h * 0.08))
            roof.addLine(to: CGPoint(x: w * 0.96, y: h * 0.36))
            roof.closeSubpath()
            cg.addPath(roof)
            cg.fillPath()
            // Door + windows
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
        texture(key: "painterly-shop-\(seed)", size: size) { cg, sz in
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
        texture(key: "painterly-tree-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            cg.setFillColor(UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.42, y: h * 0.45, width: w * 0.16, height: h * 0.42))
            let greens: [UIColor] = [
                UIColor(red: 0.28, green: 0.55, blue: 0.30, alpha: 1),
                UIColor(red: 0.34, green: 0.62, blue: 0.36, alpha: 1),
                UIColor(red: 0.22, green: 0.48, blue: 0.28, alpha: 1)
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
