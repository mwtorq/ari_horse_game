import SpriteKit
import UIKit

/// B9 graphics engine rewrite: high-res anti-aliased swept silhouettes.
/// Proportions: Ride and Rescue (long legs, refined head, connected neck).
/// Look: Horse Tales Emerald Valley soft lighting / ranch neutrals (not pink).
enum PainterlySprites {
    private static var cache: [String: SKTexture] = [:]

    static func texture(key: String, size: CGSize, draw: (CGContext, CGSize) -> Void) -> SKTexture {
        if let hit = cache[key] { return hit }
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 3
        let image = UIGraphicsImageRenderer(size: size, format: format).image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            cg.interpolationQuality = .high
            draw(cg, size)
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    private static func fillSoft(_ cg: CGContext, path: CGPath, color: UIColor) {
        cg.setFillColor(color.cgColor)
        cg.addPath(path)
        cg.fillPath()
    }

    private static func oval(_ cg: CGContext, _ r: CGRect, _ color: UIColor) {
        cg.setFillColor(color.cgColor)
        cg.fillEllipse(in: r)
    }

    /// Ride-and-Rescue proportions: longer legs (~55%), smaller refined head, connected neck.
    static func horse(coat: MorganCoat, size: CGSize = CGSize(width: 280, height: 210)) -> SKTexture {
        let colors = Theme.horseCoat(coat)
        return texture(key: "painterly-horse-v4-\(coat.rawValue)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let body = UIColor(cgColor: colors.body.cgColor)
            let mane = UIColor(cgColor: colors.mane.cgColor)
            let shade = body.darkened(by: 0.18)
            let light = body.lightened(by: 0.22)

            // Soft cool ground contact shadow
            oval(cg, CGRect(x: w * 0.12, y: h * 0.88, width: w * 0.72, height: h * 0.10),
                 UIColor(red: 0.16, green: 0.26, blue: 0.20, alpha: 0.22))

            // Slender barrel (higher off ground — longer legs)
            let barrel = CGMutablePath()
            barrel.addEllipse(in: CGRect(x: w * 0.14, y: h * 0.32, width: w * 0.52, height: h * 0.30))
            fillSoft(cg, path: barrel, color: body)

            // Shoulder / chest blend into neck (connected silhouette)
            oval(cg, CGRect(x: w * 0.48, y: h * 0.28, width: w * 0.24, height: h * 0.30), body)

            // Long arched neck — continuous bezier, no seam
            let neck = CGMutablePath()
            neck.move(to: CGPoint(x: w * 0.58, y: h * 0.42))
            neck.addQuadCurve(to: CGPoint(x: w * 0.80, y: h * 0.16), control: CGPoint(x: w * 0.74, y: h * 0.38))
            neck.addQuadCurve(to: CGPoint(x: w * 0.70, y: h * 0.12), control: CGPoint(x: w * 0.78, y: h * 0.10))
            neck.addQuadCurve(to: CGPoint(x: w * 0.54, y: h * 0.36), control: CGPoint(x: w * 0.58, y: h * 0.20))
            neck.closeSubpath()
            fillSoft(cg, path: neck, color: body)

            // Smaller refined head (~12% canvas) + muzzle
            oval(cg, CGRect(x: w * 0.70, y: h * 0.06, width: w * 0.20, height: h * 0.15), body)
            oval(cg, CGRect(x: w * 0.86, y: h * 0.10, width: w * 0.10, height: h * 0.09), body)
            // Soft nostril / muzzle shade
            oval(cg, CGRect(x: w * 0.90, y: h * 0.14, width: w * 0.035, height: h * 0.028), shade.withAlphaComponent(0.45))

            // Muscle / belly shade for depth
            oval(cg, CGRect(x: w * 0.18, y: h * 0.48, width: w * 0.42, height: h * 0.10), shade.withAlphaComponent(0.28))
            // Soft painterly rim light along back
            oval(cg, CGRect(x: w * 0.22, y: h * 0.34, width: w * 0.36, height: h * 0.08), light.withAlphaComponent(0.35))
            oval(cg, CGRect(x: w * 0.58, y: h * 0.22, width: w * 0.12, height: h * 0.16), light.withAlphaComponent(0.18))

            // Flowing mane along crest (soft overlapping ellipses)
            for i in 0..<8 {
                let t = CGFloat(i) / 8
                oval(cg, CGRect(
                    x: w * (0.50 + t * 0.22),
                    y: h * (0.26 - t * 0.18),
                    width: w * (0.10 - t * 0.02),
                    height: h * 0.15
                ), mane.withAlphaComponent(0.85 - t * 0.15))
            }
            // Forelock
            oval(cg, CGRect(x: w * 0.74, y: h * 0.04, width: w * 0.10, height: h * 0.10), mane)

            // Flowing tail
            let tail = CGMutablePath()
            tail.move(to: CGPoint(x: w * 0.16, y: h * 0.40))
            tail.addQuadCurve(to: CGPoint(x: w * 0.02, y: h * 0.70), control: CGPoint(x: w * 0.00, y: h * 0.48))
            tail.addQuadCurve(to: CGPoint(x: w * 0.14, y: h * 0.72), control: CGPoint(x: w * 0.06, y: h * 0.78))
            tail.addQuadCurve(to: CGPoint(x: w * 0.18, y: h * 0.44), control: CGPoint(x: w * 0.10, y: h * 0.55))
            tail.closeSubpath()
            fillSoft(cg, path: tail, color: mane)
            oval(cg, CGRect(x: w * 0.04, y: h * 0.48, width: w * 0.08, height: h * 0.22), light.withAlphaComponent(0.12))

            // Long slender legs (~50–55% height) with soft taper
            let legs: [(CGFloat, Bool)] = [(0.24, false), (0.34, false), (0.52, true), (0.62, true)]
            for (x, whiteSock) in legs {
                let path = CGMutablePath()
                path.move(to: CGPoint(x: w * (x - 0.012), y: h * 0.52))
                path.addLine(to: CGPoint(x: w * (x + 0.032), y: h * 0.52))
                path.addQuadCurve(
                    to: CGPoint(x: w * (x + 0.022), y: h * 0.90),
                    control: CGPoint(x: w * (x + 0.038), y: h * 0.70)
                )
                path.addQuadCurve(
                    to: CGPoint(x: w * (x - 0.010), y: h * 0.90),
                    control: CGPoint(x: w * (x + 0.006), y: h * 0.92)
                )
                path.closeSubpath()
                fillSoft(cg, path: path, color: body)
                // Soft leg shade
                cg.setFillColor(shade.withAlphaComponent(0.25).cgColor)
                cg.fillEllipse(in: CGRect(x: w * (x + 0.008), y: h * 0.58, width: w * 0.014, height: h * 0.22))
                let sockColor = whiteSock && colors.socks
                    ? UIColor(white: 0.94, alpha: 1)
                    : UIColor(white: 0.10, alpha: 1)
                oval(cg, CGRect(x: w * (x - 0.014), y: h * 0.87, width: w * 0.052, height: h * 0.055), sockColor)
            }

            // Soft eye (no harsh outline) — natural dark iris + catchlight
            oval(cg, CGRect(x: w * 0.78, y: h * 0.10, width: w * 0.032, height: h * 0.036), UIColor(white: 0.08, alpha: 1))
            oval(cg, CGRect(x: w * 0.788, y: h * 0.108, width: w * 0.012, height: h * 0.014), UIColor.white.withAlphaComponent(0.88))
            // Soft ear tips
            let ear = CGMutablePath()
            ear.move(to: CGPoint(x: w * 0.74, y: h * 0.10))
            ear.addLine(to: CGPoint(x: w * 0.76, y: h * 0.02))
            ear.addLine(to: CGPoint(x: w * 0.79, y: h * 0.10))
            ear.closeSubpath()
            fillSoft(cg, path: ear, color: body)
        }
    }

    static func rider(look: PlayerLook, size: CGSize = CGSize(width: 100, height: 168)) -> SKTexture {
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
        let key = "painterly-rider-v4-\(look.gender.rawValue)-\(look.skin.rawValue)-\(look.hairColor.rawValue)-\(hairStyle)-\(look.shirt.rawValue)-\(look.pants.rawValue)"
        return texture(key: key, size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let skinUI = UIColor(cgColor: skin.cgColor)
            let hairUI = UIColor(cgColor: hair.cgColor)
            let shirtUI = UIColor(cgColor: shirt.cgColor)
            let pantsUI = UIColor(cgColor: pants.cgColor)

            // Soft contact shadow
            oval(cg, CGRect(x: w * 0.22, y: h * 0.92, width: w * 0.56, height: h * 0.06),
                 UIColor(red: 0.16, green: 0.24, blue: 0.20, alpha: 0.18))

            // Long legs (~55% height) — tapered ellipses, connected
            oval(cg, CGRect(x: w * 0.28, y: h * 0.44, width: w * 0.15, height: h * 0.44), pantsUI)
            oval(cg, CGRect(x: w * 0.54, y: h * 0.44, width: w * 0.15, height: h * 0.44), pantsUI)
            // Soft pant shade
            oval(cg, CGRect(x: w * 0.34, y: h * 0.55, width: w * 0.06, height: h * 0.28), pantsUI.darkened(by: 0.15).withAlphaComponent(0.35))
            oval(cg, CGRect(x: w * 0.60, y: h * 0.55, width: w * 0.06, height: h * 0.28), pantsUI.darkened(by: 0.15).withAlphaComponent(0.35))

            // Boots
            oval(cg, CGRect(x: w * 0.24, y: h * 0.84, width: w * 0.22, height: h * 0.10), UIColor(cgColor: Theme.boots.cgColor))
            oval(cg, CGRect(x: w * 0.52, y: h * 0.84, width: w * 0.22, height: h * 0.10), UIColor(cgColor: Theme.boots.cgColor))

            // Narrow connected torso (hourglass, not chunky)
            let torso = CGMutablePath()
            torso.move(to: CGPoint(x: w * 0.34, y: h * 0.24))
            torso.addQuadCurve(to: CGPoint(x: w * 0.66, y: h * 0.24), control: CGPoint(x: w * 0.50, y: h * 0.22))
            torso.addQuadCurve(to: CGPoint(x: w * 0.58, y: h * 0.50), control: CGPoint(x: w * 0.68, y: h * 0.38))
            torso.addQuadCurve(to: CGPoint(x: w * 0.42, y: h * 0.50), control: CGPoint(x: w * 0.50, y: h * 0.52))
            torso.addQuadCurve(to: CGPoint(x: w * 0.34, y: h * 0.24), control: CGPoint(x: w * 0.32, y: h * 0.38))
            torso.closeSubpath()
            fillSoft(cg, path: torso, color: shirtUI)
            // Fabric highlight
            oval(cg, CGRect(x: w * 0.38, y: h * 0.26, width: w * 0.20, height: h * 0.08), shirtUI.lightened(by: 0.25).withAlphaComponent(0.35))
            // Soft arms
            oval(cg, CGRect(x: w * 0.18, y: h * 0.26, width: w * 0.16, height: h * 0.10), shirtUI)
            oval(cg, CGRect(x: w * 0.66, y: h * 0.26, width: w * 0.16, height: h * 0.10), shirtUI)
            oval(cg, CGRect(x: w * 0.14, y: h * 0.32, width: w * 0.12, height: h * 0.08), skinUI)
            oval(cg, CGRect(x: w * 0.74, y: h * 0.32, width: w * 0.12, height: h * 0.08), skinUI)

            // Smaller refined head
            oval(cg, CGRect(x: w * 0.36, y: h * 0.08, width: w * 0.28, height: h * 0.20), skinUI)
            // Soft cheek shade
            oval(cg, CGRect(x: w * 0.38, y: h * 0.16, width: w * 0.08, height: h * 0.06), skinUI.darkened(by: 0.08).withAlphaComponent(0.25))

            // Hair mass
            oval(cg, CGRect(x: w * 0.32, y: h * 0.03, width: w * 0.36, height: h * 0.14), hairUI)
            if look.gender == .female {
                switch look.girlHair {
                case .bob, .wavyBob:
                    oval(cg, CGRect(x: w * 0.28, y: h * 0.10, width: w * 0.18, height: h * 0.14), hairUI)
                    oval(cg, CGRect(x: w * 0.54, y: h * 0.10, width: w * 0.18, height: h * 0.14), hairUI)
                case .braid, .ponytail:
                    oval(cg, CGRect(x: w * 0.58, y: h * 0.14, width: w * 0.14, height: h * 0.28), hairUI)
                case .pigtails:
                    oval(cg, CGRect(x: w * 0.22, y: h * 0.10, width: w * 0.16, height: h * 0.18), hairUI)
                    oval(cg, CGRect(x: w * 0.62, y: h * 0.10, width: w * 0.16, height: h * 0.18), hairUI)
                case .bun:
                    oval(cg, CGRect(x: w * 0.40, y: h * 0.00, width: w * 0.20, height: h * 0.09), hairUI)
                case .long, .wavyLong:
                    oval(cg, CGRect(x: w * 0.28, y: h * 0.12, width: w * 0.16, height: h * 0.26), hairUI)
                    oval(cg, CGRect(x: w * 0.56, y: h * 0.12, width: w * 0.16, height: h * 0.26), hairUI)
                }
            } else if look.boyHair == .shortPonytail {
                oval(cg, CGRect(x: w * 0.58, y: h * 0.08, width: w * 0.12, height: h * 0.16), hairUI)
            }
            // Soft hair highlight
            oval(cg, CGRect(x: w * 0.40, y: h * 0.04, width: w * 0.16, height: h * 0.05), hairUI.lightened(by: 0.3).withAlphaComponent(0.35))

            // Helmet
            oval(cg, CGRect(x: w * 0.34, y: h * 0.01, width: w * 0.32, height: h * 0.10), UIColor(cgColor: Theme.helmet.cgColor))
            oval(cg, CGRect(x: w * 0.40, y: h * 0.02, width: w * 0.14, height: h * 0.04), UIColor.white.withAlphaComponent(0.15))

            // Soft expressive eyes (no harsh black outline rings)
            oval(cg, CGRect(x: w * 0.42, y: h * 0.14, width: w * 0.07, height: h * 0.04), UIColor(white: 0.08, alpha: 1))
            oval(cg, CGRect(x: w * 0.52, y: h * 0.14, width: w * 0.07, height: h * 0.04), UIColor(white: 0.08, alpha: 1))
            oval(cg, CGRect(x: w * 0.435, y: h * 0.148, width: w * 0.022, height: h * 0.016), UIColor.white.withAlphaComponent(0.9))
            oval(cg, CGRect(x: w * 0.535, y: h * 0.148, width: w * 0.022, height: h * 0.016), UIColor.white.withAlphaComponent(0.9))
        }
    }

    static func jumpFence(size: CGSize = CGSize(width: 128, height: 80)) -> SKTexture {
        texture(key: "painterly-jump-fence-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            oval(cg, CGRect(x: w * 0.08, y: h * 0.84, width: w * 0.84, height: h * 0.12),
                 UIColor(red: 0.18, green: 0.26, blue: 0.18, alpha: 0.20))
            // Soft standards
            let post = UIColor(red: 0.74, green: 0.70, blue: 0.58, alpha: 1)
            oval(cg, CGRect(x: w * 0.08, y: h * 0.16, width: w * 0.10, height: h * 0.70), post)
            oval(cg, CGRect(x: w * 0.82, y: h * 0.16, width: w * 0.10, height: h * 0.70), post)
            // Soft wood rails
            let rail = UIColor(red: 0.56, green: 0.40, blue: 0.26, alpha: 1)
            oval(cg, CGRect(x: w * 0.12, y: h * 0.48, width: w * 0.76, height: h * 0.12), rail)
            oval(cg, CGRect(x: w * 0.12, y: h * 0.30, width: w * 0.76, height: h * 0.10), rail)
            oval(cg, CGRect(x: w * 0.18, y: h * 0.50, width: w * 0.40, height: h * 0.05), UIColor.white.withAlphaComponent(0.14))
        }
    }

    static func skyWash(size: CGSize = CGSize(width: 360, height: 200)) -> SKTexture {
        texture(key: "painterly-sky-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let colors = [
                UIColor(cgColor: Theme.skyTop.cgColor).cgColor,
                UIColor(cgColor: Theme.skyMid.cgColor).cgColor,
                UIColor(cgColor: Theme.skyBottom.cgColor).cgColor
            ]
            let locs: [CGFloat] = [0, 0.48, 1]
            if let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors as CFArray, locations: locs) {
                cg.drawLinearGradient(gradient, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: h), options: [])
            }
            // Soft layered cloud masses
            cg.setFillColor(UIColor.white.withAlphaComponent(0.38).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.08, y: h * 0.16, width: w * 0.30, height: h * 0.16))
            cg.fillEllipse(in: CGRect(x: w * 0.20, y: h * 0.10, width: w * 0.24, height: h * 0.14))
            cg.fillEllipse(in: CGRect(x: w * 0.52, y: h * 0.20, width: w * 0.34, height: h * 0.15))
            cg.fillEllipse(in: CGRect(x: w * 0.62, y: h * 0.14, width: w * 0.22, height: h * 0.12))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.18).cgColor)
            cg.fillEllipse(in: CGRect(x: w * 0.35, y: h * 0.28, width: w * 0.18, height: h * 0.08))
        }
    }

    static func barn(size: CGSize = CGSize(width: 300, height: 220)) -> SKTexture {
        texture(key: "painterly-barn-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            oval(cg, CGRect(x: w * 0.08, y: h * 0.84, width: w * 0.84, height: h * 0.12),
                 UIColor(red: 0.18, green: 0.26, blue: 0.18, alpha: 0.22))
            // Soft body with slight rounded corners via fill + shade
            let wall = UIColor(red: 0.64, green: 0.28, blue: 0.24, alpha: 1)
            cg.setFillColor(wall.cgColor)
            let body = UIBezierPath(roundedRect: CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.56), cornerRadius: 6)
            cg.addPath(body.cgPath)
            cg.fillPath()
            // Soft board shade (not hard pixel stripes)
            for i in 0..<5 {
                let x = w * (0.14 + CGFloat(i) * 0.15)
                cg.setFillColor(UIColor.black.withAlphaComponent(0.05).cgColor)
                cg.fillEllipse(in: CGRect(x: x, y: h * 0.32, width: w * 0.03, height: h * 0.48))
            }
            // Soft roof
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.02, y: h * 0.34))
            roof.addQuadCurve(to: CGPoint(x: w * 0.50, y: h * 0.05), control: CGPoint(x: w * 0.28, y: h * 0.10))
            roof.addQuadCurve(to: CGPoint(x: w * 0.98, y: h * 0.34), control: CGPoint(x: w * 0.72, y: h * 0.10))
            roof.closeSubpath()
            fillSoft(cg, path: roof, color: UIColor(red: 0.38, green: 0.22, blue: 0.18, alpha: 1))
            // Door + trim
            cg.setFillColor(UIColor(cgColor: Theme.barnTrim.cgColor).cgColor)
            let door = UIBezierPath(roundedRect: CGRect(x: w * 0.38, y: h * 0.48, width: w * 0.24, height: h * 0.34), cornerRadius: 4)
            cg.addPath(door.cgPath)
            cg.fillPath()
            oval(cg, CGRect(x: w * 0.55, y: h * 0.62, width: w * 0.04, height: h * 0.05),
                 UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1))
            // Soft loft window glow
            oval(cg, CGRect(x: w * 0.44, y: h * 0.20, width: w * 0.12, height: h * 0.10),
                 UIColor(red: 0.55, green: 0.72, blue: 0.85, alpha: 0.75))
            // Rim light
            cg.setFillColor(UIColor.white.withAlphaComponent(0.14).cgColor)
            cg.fill(CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.28, height: h * 0.10))
        }
    }

    static func house(size: CGSize = CGSize(width: 220, height: 164)) -> SKTexture {
        texture(key: "painterly-house-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            oval(cg, CGRect(x: w * 0.10, y: h * 0.86, width: w * 0.80, height: h * 0.10),
                 UIColor(red: 0.18, green: 0.26, blue: 0.18, alpha: 0.20))
            // Cream ranch siding (neutrals)
            cg.setFillColor(UIColor(red: 0.88, green: 0.82, blue: 0.70, alpha: 1).cgColor)
            let body = UIBezierPath(roundedRect: CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.76, height: h * 0.48), cornerRadius: 5)
            cg.addPath(body.cgPath)
            cg.fillPath()
            // Soft porch band
            cg.setFillColor(UIColor(red: 0.70, green: 0.60, blue: 0.46, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.08, y: h * 0.70, width: w * 0.84, height: h * 0.08))
            // Soft roof
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.04, y: h * 0.36))
            roof.addQuadCurve(to: CGPoint(x: w * 0.50, y: h * 0.06), control: CGPoint(x: w * 0.28, y: h * 0.10))
            roof.addQuadCurve(to: CGPoint(x: w * 0.96, y: h * 0.36), control: CGPoint(x: w * 0.72, y: h * 0.10))
            roof.closeSubpath()
            fillSoft(cg, path: roof, color: UIColor(red: 0.34, green: 0.40, blue: 0.42, alpha: 1))
            // Door + sage-leaning windows (not pink)
            cg.setFillColor(UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.42, y: h * 0.48, width: w * 0.16, height: h * 0.28))
            cg.setFillColor(UIColor(red: 0.52, green: 0.70, blue: 0.82, alpha: 0.88).cgColor)
            let winL = UIBezierPath(roundedRect: CGRect(x: w * 0.18, y: h * 0.48, width: w * 0.14, height: h * 0.14), cornerRadius: 2)
            let winR = UIBezierPath(roundedRect: CGRect(x: w * 0.68, y: h * 0.48, width: w * 0.14, height: h * 0.14), cornerRadius: 2)
            cg.addPath(winL.cgPath); cg.fillPath()
            cg.addPath(winR.cgPath); cg.fillPath()
            cg.setFillColor(UIColor.white.withAlphaComponent(0.14).cgColor)
            cg.fill(CGRect(x: w * 0.16, y: h * 0.36, width: w * 0.28, height: h * 0.08))
        }
    }

    static func shopFront(seed: String, size: CGSize = CGSize(width: 128, height: 96)) -> SKTexture {
        texture(key: "painterly-shop-v4-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let hash = seed.unicodeScalars.reduce(0) { ($0 &* 31 &+ Int($1.value)) & 0xffff }
            // Ranch neutrals: warm cream → soft sage → muted rust (no pink hue range)
            let walls: [UIColor] = [
                UIColor(red: 0.86, green: 0.80, blue: 0.68, alpha: 1),
                UIColor(red: 0.62, green: 0.70, blue: 0.58, alpha: 1),
                UIColor(red: 0.72, green: 0.52, blue: 0.38, alpha: 1),
                UIColor(red: 0.78, green: 0.72, blue: 0.58, alpha: 1)
            ]
            let wall = walls[hash % walls.count]
            oval(cg, CGRect(x: w * 0.08, y: h * 0.86, width: w * 0.84, height: h * 0.10),
                 UIColor(red: 0.18, green: 0.26, blue: 0.18, alpha: 0.16))
            cg.setFillColor(wall.cgColor)
            let body = UIBezierPath(roundedRect: CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.55), cornerRadius: 4)
            cg.addPath(body.cgPath)
            cg.fillPath()
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.02, y: h * 0.34))
            roof.addLine(to: CGPoint(x: w * 0.5, y: h * 0.08))
            roof.addLine(to: CGPoint(x: w * 0.98, y: h * 0.34))
            roof.closeSubpath()
            fillSoft(cg, path: roof, color: UIColor(red: 0.36, green: 0.30, blue: 0.24, alpha: 1))
            cg.setFillColor(UIColor(red: 0.45, green: 0.32, blue: 0.22, alpha: 1).cgColor)
            cg.fill(CGRect(x: w * 0.38, y: h * 0.48, width: w * 0.24, height: h * 0.32))
            cg.setFillColor(UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.82).cgColor)
            cg.fill(CGRect(x: w * 0.14, y: h * 0.50, width: w * 0.18, height: h * 0.16))
            cg.fill(CGRect(x: w * 0.68, y: h * 0.50, width: w * 0.18, height: h * 0.16))
            cg.setFillColor(UIColor.white.withAlphaComponent(0.12).cgColor)
            cg.fill(CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.30, height: h * 0.08))
        }
    }

    static func tree(seed: Int, size: CGSize = CGSize(width: 100, height: 124)) -> SKTexture {
        texture(key: "painterly-tree-v4-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            oval(cg, CGRect(x: w * 0.28, y: h * 0.88, width: w * 0.44, height: h * 0.08),
                 UIColor(red: 0.16, green: 0.24, blue: 0.18, alpha: 0.18))
            cg.setFillColor(UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1).cgColor)
            let trunk = UIBezierPath(roundedRect: CGRect(x: w * 0.42, y: h * 0.42, width: w * 0.16, height: h * 0.46), cornerRadius: 4)
            cg.addPath(trunk.cgPath)
            cg.fillPath()
            let greens: [UIColor] = [
                UIColor(red: 0.30, green: 0.56, blue: 0.32, alpha: 1),
                UIColor(red: 0.36, green: 0.64, blue: 0.38, alpha: 1),
                UIColor(red: 0.24, green: 0.48, blue: 0.28, alpha: 1),
                UIColor(red: 0.40, green: 0.68, blue: 0.42, alpha: 1)
            ]
            for i in 0..<5 {
                cg.setFillColor(greens[(i + seed) % greens.count].withAlphaComponent(0.92).cgColor)
                let ox = CGFloat((i * 17 + seed * 3) % 22) / 100 - 0.08
                cg.fillEllipse(in: CGRect(
                    x: w * (0.14 + ox),
                    y: h * (0.04 + CGFloat(i) * 0.07),
                    width: w * 0.70,
                    height: h * 0.40
                ))
            }
            oval(cg, CGRect(x: w * 0.26, y: h * 0.12, width: w * 0.28, height: h * 0.14), UIColor.white.withAlphaComponent(0.12))
        }
    }

    static func debris(seed: Int, size: CGSize = CGSize(width: 40, height: 22)) -> SKTexture {
        texture(key: "painterly-debris-v4-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let wood = UIColor(red: 0.48, green: 0.40, blue: 0.30, alpha: 0.85)
            oval(cg, CGRect(x: w * 0.05, y: h * 0.20, width: w * 0.90, height: h * 0.60), wood)
            oval(cg, CGRect(x: w * 0.15, y: h * 0.28, width: w * 0.40, height: h * 0.25), UIColor.white.withAlphaComponent(0.10))
        }
    }

    static func barrel(size: CGSize = CGSize(width: 36, height: 40)) -> SKTexture {
        texture(key: "painterly-barrel-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            oval(cg, CGRect(x: w * 0.08, y: h * 0.78, width: w * 0.84, height: h * 0.18),
                 UIColor(red: 0.16, green: 0.22, blue: 0.18, alpha: 0.2))
            let body = UIColor(red: 0.68, green: 0.32, blue: 0.22, alpha: 1)
            oval(cg, CGRect(x: w * 0.12, y: h * 0.12, width: w * 0.76, height: h * 0.72), body)
            oval(cg, CGRect(x: w * 0.20, y: h * 0.18, width: w * 0.40, height: h * 0.20), UIColor.white.withAlphaComponent(0.14))
            cg.setStrokeColor(UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 0.7).cgColor)
            cg.setLineWidth(2)
            cg.strokeEllipse(in: CGRect(x: w * 0.14, y: h * 0.30, width: w * 0.72, height: h * 0.12))
            cg.strokeEllipse(in: CGRect(x: w * 0.14, y: h * 0.52, width: w * 0.72, height: h * 0.12))
        }
    }

    static func arenaRing(size: CGSize = CGSize(width: 180, height: 110)) -> SKTexture {
        texture(key: "painterly-arena-v4", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            cg.setFillColor(UIColor(cgColor: Theme.path.cgColor).withAlphaComponent(0.38).cgColor)
            cg.fillEllipse(in: CGRect(x: 4, y: 4, width: w - 8, height: h - 8))
            cg.setStrokeColor(UIColor(cgColor: Theme.fence.cgColor).withAlphaComponent(0.85).cgColor)
            cg.setLineWidth(4)
            cg.strokeEllipse(in: CGRect(x: 6, y: 6, width: w - 12, height: h - 12))
            cg.setStrokeColor(UIColor.white.withAlphaComponent(0.12).cgColor)
            cg.setLineWidth(2)
            cg.strokeEllipse(in: CGRect(x: 10, y: 10, width: w - 20, height: h - 20))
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
