import SpriteKit
import UIKit

/// B9 deep rewrite v6: Horse Tales muscle/mane + Ride and Rescue long-leg proportions.
enum PainterlySprites {
    private static var cache: [String: SKTexture] = [:]

    static func texture(key: String, size: CGSize, draw: (CGContext, CGSize) -> Void) -> SKTexture {
        if let hit = cache[key] { return hit }
        let tex = PainterlyBrush.bake(size: size, draw: draw)
        cache[key] = tex
        return tex
    }

    // MARK: - Horse (Ride and Rescue proportions + Horse Tales muscle/mane)

    static func horse(coat: MorganCoat, size: CGSize = CGSize(width: 520, height: 360)) -> SKTexture {
        let colors = Theme.horseCoat(coat)
        return texture(key: "painterly-horse-v10-\(coat.rawValue)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let body = UIColor(cgColor: colors.body.cgColor)
            let mane = UIColor(cgColor: colors.mane.cgColor)
            let shade = body.darkened(by: 0.26)
            let light = body.lightened(by: 0.30)

            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.42, y: h * 0.945),
                rx: w * 0.44,
                ry: h * 0.048,
                color: UIColor(red: 0.08, green: 0.16, blue: 0.14, alpha: 0.42)
            )

            // Unified silhouette (Ride and Rescue long-leg, arched neck)
            let silhouette = CGMutablePath()
            silhouette.move(to: CGPoint(x: w * 0.09, y: h * 0.40))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.32, y: h * 0.24), control: CGPoint(x: w * 0.16, y: h * 0.22))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.56, y: h * 0.26), control: CGPoint(x: w * 0.46, y: h * 0.20))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.76, y: h * 0.09), control: CGPoint(x: w * 0.68, y: h * 0.28))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.90, y: h * 0.07), control: CGPoint(x: w * 0.84, y: h * 0.01))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.98, y: h * 0.15), control: CGPoint(x: w * 0.99, y: h * 0.09))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.86, y: h * 0.21), control: CGPoint(x: w * 0.94, y: h * 0.21))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.60, y: h * 0.40), control: CGPoint(x: w * 0.72, y: h * 0.34))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.46, y: h * 0.52), control: CGPoint(x: w * 0.56, y: h * 0.54))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.20, y: h * 0.54), control: CGPoint(x: w * 0.32, y: h * 0.58))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.07, y: h * 0.48), control: CGPoint(x: w * 0.10, y: h * 0.56))
            silhouette.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: silhouette, color: body, feather: 7)

            // Horse Tales muscle map
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.16, y: h * 0.36), rx: w * 0.13, ry: h * 0.13, color: light.withAlphaComponent(0.36))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.44), rx: w * 0.08, ry: h * 0.08, color: shade.withAlphaComponent(0.22)) // hip pocket
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.32), rx: w * 0.18, ry: h * 0.055, color: light.withAlphaComponent(0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.32, y: h * 0.50), rx: w * 0.22, ry: h * 0.08, color: shade.withAlphaComponent(0.38))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.34), rx: w * 0.11, ry: h * 0.13, color: shade.withAlphaComponent(0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.54, y: h * 0.30), rx: w * 0.07, ry: h * 0.08, color: light.withAlphaComponent(0.28)) // shoulder bulge
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.68, y: h * 0.20), rx: w * 0.075, ry: h * 0.11, color: light.withAlphaComponent(0.32))
            // Soft cheek plane on head
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.88, y: h * 0.14), rx: w * 0.05, ry: h * 0.05, color: light.withAlphaComponent(0.28))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.90, y: h * 0.17), rx: w * 0.04, ry: h * 0.035, color: shade.withAlphaComponent(0.22))

            for earX in [0.76, 0.82] as [CGFloat] {
                let ear = CGMutablePath()
                ear.move(to: CGPoint(x: w * earX, y: h * 0.095))
                ear.addQuadCurve(to: CGPoint(x: w * (earX + 0.018), y: h * 0.005), control: CGPoint(x: w * earX, y: h * 0.015))
                ear.addQuadCurve(to: CGPoint(x: w * (earX + 0.042), y: h * 0.095), control: CGPoint(x: w * (earX + 0.042), y: h * 0.015))
                ear.closeSubpath()
                PainterlyBrush.filledSoftPath(cg, path: ear, color: body, feather: 2)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (earX + 0.018), y: h * 0.055), rx: w * 0.007, ry: h * 0.012, color: shade.withAlphaComponent(0.40))
            }

            // Dense cascading mane ribbons
            for i in 0..<26 {
                let t = CGFloat(i) / 26
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.44 + t * 0.34), y: h * (0.26 - t * 0.17)),
                    rx: w * (0.058 - t * 0.02),
                    ry: h * (0.105 - t * 0.025),
                    color: mane.withAlphaComponent(0.95 - t * 0.30)
                )
            }
            for i in 0..<10 {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (0.78 + CGFloat(i) * 0.009), y: h * 0.04),
                    to: CGPoint(x: w * (0.80 + CGFloat(i) * 0.014), y: h * 0.17),
                    width: 3.4,
                    color: mane.lightened(by: 0.12).withAlphaComponent(0.55)
                )
            }
            // Soft forelock
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.07), rx: w * 0.04, ry: h * 0.05, color: mane.withAlphaComponent(0.85))

            let tail = CGMutablePath()
            tail.move(to: CGPoint(x: w * 0.11, y: h * 0.36))
            tail.addQuadCurve(to: CGPoint(x: w * -0.03, y: h * 0.70), control: CGPoint(x: w * -0.06, y: h * 0.44))
            tail.addQuadCurve(to: CGPoint(x: w * 0.11, y: h * 0.78), control: CGPoint(x: w * 0.03, y: h * 0.86))
            tail.addQuadCurve(to: CGPoint(x: w * 0.14, y: h * 0.40), control: CGPoint(x: w * 0.04, y: h * 0.54))
            tail.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: tail, color: mane, feather: 8)
            for i in 0..<8 {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * 0.09, y: h * 0.40),
                    to: CGPoint(x: w * (-0.01 + CGFloat(i) * 0.018), y: h * 0.74),
                    width: 4.0,
                    color: mane.withAlphaComponent(0.40)
                )
            }

            let legs: [(CGFloat, Bool, CGFloat)] = [
                (0.17, false, 0.005), (0.27, false, -0.003), (0.48, true, 0.007), (0.58, true, -0.005)
            ]
            for (x, whiteSock, lean) in legs {
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * x, y: h * 0.50), to: CGPoint(x: w * (x + lean), y: h * 0.68), width: w * 0.034, color: body)
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (x + lean), y: h * 0.66), to: CGPoint(x: w * (x + lean * 1.6), y: h * 0.88), width: w * 0.019, color: body)
                // Fetlock flare
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 1.4), y: h * 0.86), rx: w * 0.018, ry: h * 0.02, color: body)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 0.5), y: h * 0.64), rx: w * 0.015, ry: h * 0.026, color: shade.withAlphaComponent(0.32))
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (x + 0.01), y: h * 0.52), to: CGPoint(x: w * (x + lean + 0.01), y: h * 0.80), width: w * 0.007, color: shade.withAlphaComponent(0.30))
                let sock = whiteSock && colors.socks ? UIColor(white: 0.94, alpha: 1) : UIColor(white: 0.08, alpha: 1)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 1.6), y: h * 0.90), rx: w * 0.026, ry: h * 0.022, color: sock)
            }

            // Eye + brow ridge + nostril
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.855, y: h * 0.105), rx: w * 0.018, ry: h * 0.012, color: shade.withAlphaComponent(0.35))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.115), rx: w * 0.013, ry: h * 0.015, color: UIColor(white: 0.06, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.865, y: h * 0.110), rx: w * 0.004, ry: h * 0.005, color: UIColor.white.withAlphaComponent(0.95))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.96, y: h * 0.145), rx: w * 0.013, ry: h * 0.01, color: shade.withAlphaComponent(0.58))
            // Soft bridle cheekpiece + browband hint (Ranch feel)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.82, y: h * 0.12), to: CGPoint(x: w * 0.92, y: h * 0.18), width: 2.0, color: UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.45))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.84, y: h * 0.09), to: CGPoint(x: w * 0.94, y: h * 0.12), width: 1.8, color: UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.40))
            // Soft noseband
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.92, y: h * 0.15), to: CGPoint(x: w * 0.97, y: h * 0.16), width: 1.6, color: UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.40))
            // Soft saddle pad + seat silhouette + stirrup leather
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.30), rx: w * 0.14, ry: h * 0.06, color: UIColor(red: 0.22, green: 0.16, blue: 0.12, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.44, y: h * 0.28), rx: w * 0.10, ry: h * 0.04, color: UIColor(red: 0.38, green: 0.26, blue: 0.16, alpha: 0.50))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.32), to: CGPoint(x: w * 0.42, y: h * 0.48), width: 2.2, color: UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.50), rx: w * 0.018, ry: h * 0.02, color: UIColor(red: 0.32, green: 0.22, blue: 0.14, alpha: 0.55))
            // Soft breastplate hint
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.52, y: h * 0.34), to: CGPoint(x: w * 0.62, y: h * 0.42), width: 1.8, color: UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.32))
        }
    }

    // MARK: - Rider

    static func rider(look: PlayerLook, size: CGSize = CGSize(width: 140, height: 236)) -> SKTexture {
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
        let key = "painterly-rider-v10-\(look.gender.rawValue)-\(look.skin.rawValue)-\(look.hairColor.rawValue)-\(hairStyle)-\(look.shirt.rawValue)-\(look.pants.rawValue)"
        return texture(key: key, size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.5, y: h * 0.95),
                rx: w * 0.28,
                ry: h * 0.028,
                color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.30)
            )

            // Ride and Rescue: long tapered legs (~60% height), connected hips
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.46), rx: w * 0.13, ry: h * 0.055, color: pantsUI)
            for x in [0.35, 0.61] as [CGFloat] {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.42),
                    to: CGPoint(x: w * x, y: h * 0.72),
                    width: w * 0.105,
                    color: pantsUI
                )
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.70),
                    to: CGPoint(x: w * x, y: h * 0.91),
                    width: w * 0.08,
                    color: pantsUI
                )
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (x + 0.018), y: h * 0.48),
                    to: CGPoint(x: w * (x + 0.018), y: h * 0.86),
                    width: w * 0.03,
                    color: pantsUI.darkened(by: 0.16).withAlphaComponent(0.42)
                )
            }
            let boot = UIColor(cgColor: Theme.boots.cgColor)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.33, y: h * 0.92), rx: w * 0.125, ry: h * 0.045, color: boot)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.63, y: h * 0.92), rx: w * 0.125, ry: h * 0.045, color: boot)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.33, y: h * 0.86), rx: w * 0.08, ry: h * 0.02, color: boot.lightened(by: 0.12).withAlphaComponent(0.5))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.63, y: h * 0.86), rx: w * 0.08, ry: h * 0.02, color: boot.lightened(by: 0.12).withAlphaComponent(0.5))

            let torso = CGMutablePath()
            torso.move(to: CGPoint(x: w * 0.37, y: h * 0.20))
            torso.addQuadCurve(to: CGPoint(x: w * 0.63, y: h * 0.20), control: CGPoint(x: w * 0.5, y: h * 0.17))
            torso.addQuadCurve(to: CGPoint(x: w * 0.55, y: h * 0.46), control: CGPoint(x: w * 0.67, y: h * 0.34))
            torso.addQuadCurve(to: CGPoint(x: w * 0.45, y: h * 0.46), control: CGPoint(x: w * 0.5, y: h * 0.48))
            torso.addQuadCurve(to: CGPoint(x: w * 0.37, y: h * 0.20), control: CGPoint(x: w * 0.33, y: h * 0.34))
            torso.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: torso, color: shirtUI, feather: 3.5)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.26), rx: w * 0.10, ry: h * 0.05, color: shirtUI.lightened(by: 0.25).withAlphaComponent(0.45))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.22), rx: w * 0.08, ry: h * 0.015, color: shirtUI.darkened(by: 0.12).withAlphaComponent(0.35))
            // Soft shirt fold / seam lines
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.50, y: h * 0.22), to: CGPoint(x: w * 0.50, y: h * 0.40), width: 1.6, color: shirtUI.darkened(by: 0.14).withAlphaComponent(0.35))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.28), to: CGPoint(x: w * 0.46, y: h * 0.40), width: 1.4, color: shirtUI.darkened(by: 0.10).withAlphaComponent(0.28))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.45), rx: w * 0.09, ry: h * 0.014, color: pantsUI.darkened(by: 0.1).withAlphaComponent(0.4))

            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.34, y: h * 0.24), to: CGPoint(x: w * 0.16, y: h * 0.40), width: w * 0.07, color: shirtUI)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.66, y: h * 0.24), to: CGPoint(x: w * 0.84, y: h * 0.40), width: w * 0.07, color: shirtUI)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.42), rx: w * 0.045, ry: h * 0.030, color: skinUI)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.42), rx: w * 0.045, ry: h * 0.030, color: skinUI)

            // --- Face (Ride and Rescue readable features) ---
            let face = CGMutablePath()
            face.addEllipse(in: CGRect(x: w * 0.36, y: h * 0.055, width: w * 0.28, height: h * 0.175))
            PainterlyBrush.filledSoftPath(cg, path: face, color: skinUI, feather: 3)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.10), rx: w * 0.08, ry: h * 0.06, color: skinUI.lightened(by: 0.16).withAlphaComponent(0.45))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.16), rx: w * 0.06, ry: h * 0.05, color: skinUI.darkened(by: 0.10).withAlphaComponent(0.28))
            // Soft cheek blush (ranch neutrals — warm, not pink theme)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.155), rx: w * 0.035, ry: h * 0.02, color: UIColor(red: 0.78, green: 0.48, blue: 0.38, alpha: 0.18))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.60, y: h * 0.155), rx: w * 0.035, ry: h * 0.02, color: UIColor(red: 0.78, green: 0.48, blue: 0.38, alpha: 0.18))
            // Nose bridge + tip
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.50, y: h * 0.12), to: CGPoint(x: w * 0.50, y: h * 0.165), width: w * 0.025, color: skinUI.darkened(by: 0.08).withAlphaComponent(0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.172), rx: w * 0.022, ry: h * 0.012, color: skinUI.darkened(by: 0.12).withAlphaComponent(0.45))
            // Soft mouth
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.195), rx: w * 0.04, ry: h * 0.01, color: UIColor(red: 0.55, green: 0.32, blue: 0.30, alpha: 0.55))
            // Eyes with lids + catchlights
            for ex in [0.43, 0.57] as [CGFloat] {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * ex, y: h * 0.125), rx: w * 0.038, ry: h * 0.016, color: UIColor(white: 0.95, alpha: 0.9))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * ex, y: h * 0.128), rx: w * 0.024, ry: h * 0.016, color: UIColor(white: 0.08, alpha: 1))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (ex + 0.008), y: h * 0.122), rx: w * 0.008, ry: h * 0.006, color: UIColor.white.withAlphaComponent(0.95))
                // Soft brow
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (ex - 0.035), y: h * 0.108),
                    to: CGPoint(x: w * (ex + 0.035), y: h * 0.105),
                    width: 2.0,
                    color: hairUI.darkened(by: 0.15).withAlphaComponent(0.55)
                )
            }

            // --- Hair under / around helmet (Horse Tales volume + strand ribbons) ---
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.085), rx: w * 0.22, ry: h * 0.095, color: hairUI)
            for i in 0..<9 {
                let t = CGFloat(i) / 9
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (0.38 + t * 0.22), y: h * 0.04),
                    to: CGPoint(x: w * (0.36 + t * 0.24), y: h * 0.15),
                    width: 2.6,
                    color: hairUI.lightened(by: 0.20).withAlphaComponent(0.40)
                )
            }
            // Soft temple wisps
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.12), rx: w * 0.05, ry: h * 0.04, color: hairUI.withAlphaComponent(0.85))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.66, y: h * 0.12), rx: w * 0.05, ry: h * 0.04, color: hairUI.withAlphaComponent(0.85))
            if look.gender == .female {
                switch look.girlHair {
                case .bob, .wavyBob:
                    for side in [-1.0, 1.0] as [CGFloat] {
                        PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (0.5 + side * 0.17), y: h * 0.15), rx: w * 0.10, ry: h * 0.09, color: hairUI)
                        PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (0.5 + side * 0.15), y: h * 0.12), rx: w * 0.045, ry: h * 0.055, color: hairUI.lightened(by: 0.22).withAlphaComponent(0.38))
                        for j in 0..<4 {
                            PainterlyBrush.softStroke(
                                cg,
                                from: CGPoint(x: w * (0.5 + side * 0.12), y: h * (0.10 + CGFloat(j) * 0.02)),
                                to: CGPoint(x: w * (0.5 + side * 0.20), y: h * (0.16 + CGFloat(j) * 0.025)),
                                width: 2.2,
                                color: hairUI.darkened(by: 0.1).withAlphaComponent(0.35)
                            )
                        }
                    }
                case .braid, .ponytail:
                    PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.64, y: h * 0.12), to: CGPoint(x: w * 0.74, y: h * 0.40), width: w * 0.09, color: hairUI)
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.42), rx: w * 0.055, ry: h * 0.045, color: hairUI)
                    for i in 0..<5 {
                        PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.69, y: h * (0.16 + CGFloat(i) * 0.05)), rx: w * 0.042, ry: h * 0.022, color: hairUI.darkened(by: 0.10).withAlphaComponent(0.45))
                        PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.71, y: h * (0.17 + CGFloat(i) * 0.05)), rx: w * 0.02, ry: h * 0.012, color: hairUI.lightened(by: 0.15).withAlphaComponent(0.35))
                    }
                case .pigtails:
                    for side in [-1.0, 1.0] as [CGFloat] {
                        PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (0.5 + side * 0.23), y: h * 0.17), rx: w * 0.09, ry: h * 0.095, color: hairUI)
                        PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (0.5 + side * 0.14), y: h * 0.10), to: CGPoint(x: w * (0.5 + side * 0.23), y: h * 0.17), width: w * 0.055, color: hairUI)
                        PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (0.5 + side * 0.24), y: h * 0.22), rx: w * 0.04, ry: h * 0.04, color: hairUI.darkened(by: 0.08))
                    }
                case .bun:
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.025), rx: w * 0.10, ry: h * 0.055, color: hairUI)
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.015), rx: w * 0.045, ry: h * 0.022, color: hairUI.lightened(by: 0.22).withAlphaComponent(0.42))
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.52, y: h * 0.04), rx: w * 0.03, ry: h * 0.015, color: hairUI.darkened(by: 0.12).withAlphaComponent(0.4))
                case .long, .wavyLong:
                    for side in [-1.0, 1.0] as [CGFloat] {
                        PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (0.5 + side * 0.14), y: h * 0.12), to: CGPoint(x: w * (0.5 + side * 0.22), y: h * 0.42), width: w * 0.12, color: hairUI)
                        for j in 0..<5 {
                            PainterlyBrush.softStroke(
                                cg,
                                from: CGPoint(x: w * (0.5 + side * (0.10 + CGFloat(j) * 0.015)), y: h * 0.14),
                                to: CGPoint(x: w * (0.5 + side * (0.16 + CGFloat(j) * 0.02)), y: h * 0.38),
                                width: 2.4,
                                color: hairUI.lightened(by: 0.18).withAlphaComponent(0.38)
                            )
                        }
                    }
                }
            } else {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.095), rx: w * 0.15, ry: h * 0.038, color: hairUI)
                for i in 0..<4 {
                    let t = CGFloat(i) / 4
                    PainterlyBrush.softStroke(
                        cg,
                        from: CGPoint(x: w * (0.42 + t * 0.14), y: h * 0.07),
                        to: CGPoint(x: w * (0.42 + t * 0.14), y: h * 0.12),
                        width: 2.0,
                        color: hairUI.lightened(by: 0.15).withAlphaComponent(0.4)
                    )
                }
                if look.boyHair == .shortPonytail {
                    PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.62, y: h * 0.08), to: CGPoint(x: w * 0.74, y: h * 0.24), width: w * 0.075, color: hairUI)
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.25), rx: w * 0.045, ry: h * 0.035, color: hairUI)
                }
            }

            // Helmet with chin strap (Ride and Rescue)
            let helmet = UIColor(cgColor: Theme.helmet.cgColor)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.05), rx: w * 0.17, ry: h * 0.055, color: helmet)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.032), rx: w * 0.08, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.22))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.35, y: h * 0.085), to: CGPoint(x: w * 0.65, y: h * 0.085), width: 2.4, color: helmet.withAlphaComponent(0.75))
            // Chin strap
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.36, y: h * 0.10), to: CGPoint(x: w * 0.42, y: h * 0.19), width: 1.8, color: helmet.withAlphaComponent(0.55))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.64, y: h * 0.10), to: CGPoint(x: w * 0.58, y: h * 0.19), width: 1.8, color: helmet.withAlphaComponent(0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.20), rx: w * 0.04, ry: h * 0.012, color: helmet.withAlphaComponent(0.45))
        }
    }

    // MARK: - Environment

    static func distantHills(size: CGSize = CGSize(width: 768, height: 220)) -> SKTexture {
        texture(key: "painterly-hills-v7", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft sky blend behind hills (misty sage → sky)
            let sky = [
                UIColor(red: 0.62, green: 0.80, blue: 0.94, alpha: 0).cgColor,
                UIColor(red: 0.55, green: 0.72, blue: 0.58, alpha: 0.42).cgColor
            ] as CFArray
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: sky, locations: [0, 1]) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 0, y: h), options: [])
            }
            // Four depth bands — far cool → near warm sage (Horse Tales atmospheric hills)
            let bands: [(UIColor, CGFloat, CGFloat, CGFloat)] = [
                (UIColor(red: 0.48, green: 0.64, blue: 0.52, alpha: 0.55), 0.42, 0.10, 0.018),
                (UIColor(red: 0.40, green: 0.58, blue: 0.42, alpha: 0.72), 0.55, 0.14, 0.014),
                (UIColor(red: 0.34, green: 0.52, blue: 0.36, alpha: 0.85), 0.68, 0.16, 0.011),
                (UIColor(red: 0.28, green: 0.46, blue: 0.32, alpha: 0.94), 0.82, 0.12, 0.009)
            ]
            for (color, baseY, amp, freq) in bands {
                let path = CGMutablePath()
                path.move(to: CGPoint(x: 0, y: h))
                path.addLine(to: CGPoint(x: 0, y: h * baseY))
                var x: CGFloat = 0
                let step: CGFloat = 48
                while x < w + step {
                    let peak = h * (baseY - amp - amp * 0.55 * sin(x * freq) - amp * 0.25 * sin(x * freq * 2.3))
                    path.addQuadCurve(
                        to: CGPoint(x: min(w, x + step), y: h * baseY),
                        control: CGPoint(x: x + step * 0.5, y: peak)
                    )
                    x += step
                }
                path.addLine(to: CGPoint(x: w, y: h))
                path.closeSubpath()
                PainterlyBrush.filledSoftPath(cg, path: path, color: color, feather: 8)
                // Soft sun-kissed ridge highlights
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.32, y: h * (baseY - amp * 0.55)),
                    rx: w * 0.22,
                    ry: h * 0.04,
                    color: UIColor(red: 0.85, green: 0.90, blue: 0.55, alpha: 0.10)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.68, y: h * (baseY - amp * 0.40)),
                    rx: w * 0.16,
                    ry: h * 0.03,
                    color: UIColor.white.withAlphaComponent(0.06)
                )
            }
            // Far tree-line silhouettes on nearest ridge
            for i in 0..<14 {
                let tx = w * (0.08 + CGFloat(i) * 0.065)
                let th = h * (0.04 + CGFloat(i % 3) * 0.015)
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: tx, y: h * 0.70 - th * 0.5),
                    rx: w * 0.018,
                    ry: th,
                    color: UIColor(red: 0.22, green: 0.36, blue: 0.26, alpha: 0.35)
                )
            }
        }
    }

    static func skyWash(size: CGSize = CGSize(width: 720, height: 400)) -> SKTexture {
        texture(key: "painterly-sky-v8", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Cerulean → cream-ochre horizon (Horse Tales)
            let colors = [
                UIColor(red: 0.36, green: 0.62, blue: 0.92, alpha: 1).cgColor,
                UIColor(red: 0.56, green: 0.80, blue: 0.96, alpha: 1).cgColor,
                UIColor(red: 0.76, green: 0.88, blue: 0.88, alpha: 1).cgColor,
                UIColor(red: 0.92, green: 0.86, blue: 0.66, alpha: 1).cgColor
            ] as CFArray
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 0.30, 0.66, 1]) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 0, y: h), options: [])
            }
            // Soft sun disk + glow
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.16, y: h * 0.10), rx: w * 0.34, ry: h * 0.26, color: UIColor(red: 1.0, green: 0.96, blue: 0.80, alpha: 0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.16, y: h * 0.10), rx: w * 0.07, ry: h * 0.06, color: UIColor(red: 1.0, green: 0.98, blue: 0.90, alpha: 0.58))
            // Soft god-ray wash
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.28), rx: w * 0.22, ry: h * 0.18, color: UIColor(red: 1.0, green: 0.95, blue: 0.82, alpha: 0.10))
            // Layered cloud banks (more volume + under-shadow)
            let clouds: [(CGFloat, CGFloat, CGFloat)] = [
                (0.14, 0.18, 0.20), (0.32, 0.12, 0.22), (0.52, 0.20, 0.18),
                (0.70, 0.14, 0.24), (0.88, 0.22, 0.16), (0.42, 0.28, 0.14),
                (0.62, 0.30, 0.12), (0.22, 0.26, 0.10), (0.78, 0.26, 0.11)
            ]
            for (cx, cy, s) in clouds {
                let c = CGPoint(x: w * cx, y: h * cy)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x, y: c.y + h * 0.04), rx: w * s * 0.9, ry: h * s * 0.22, color: UIColor(red: 0.70, green: 0.76, blue: 0.84, alpha: 0.12))
                PainterlyBrush.softBlob(cg, center: c, rx: w * s, ry: h * s * 0.42, color: UIColor.white.withAlphaComponent(0.46))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x + w * 0.055, y: c.y - h * 0.03), rx: w * s * 0.7, ry: h * s * 0.30, color: UIColor.white.withAlphaComponent(0.32))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x - w * 0.045, y: c.y + h * 0.02), rx: w * s * 0.55, ry: h * s * 0.26, color: UIColor.white.withAlphaComponent(0.20))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x + w * 0.02, y: c.y + h * 0.04), rx: w * s * 0.4, ry: h * s * 0.2, color: UIColor(red: 0.85, green: 0.88, blue: 0.92, alpha: 0.14))
            }
        }
    }

    static func jumpFence(size: CGSize = CGSize(width: 200, height: 120)) -> SKTexture {
        texture(key: "painterly-jump-fence-v7", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.93), rx: w * 0.46, ry: h * 0.065, color: UIColor(red: 0.12, green: 0.20, blue: 0.16, alpha: 0.34))
            let post = UIColor(red: 0.78, green: 0.74, blue: 0.60, alpha: 1)
            let postShade = UIColor(red: 0.52, green: 0.48, blue: 0.36, alpha: 1)
            // Wing standards
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.10, y: h * 0.12), to: CGPoint(x: w * 0.10, y: h * 0.90), width: w * 0.09, color: post)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.90, y: h * 0.12), to: CGPoint(x: w * 0.90, y: h * 0.90), width: w * 0.09, color: post)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.08, y: h * 0.28), to: CGPoint(x: w * 0.08, y: h * 0.82), width: w * 0.025, color: postShade.withAlphaComponent(0.50))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.92, y: h * 0.28), to: CGPoint(x: w * 0.92, y: h * 0.82), width: w * 0.025, color: postShade.withAlphaComponent(0.50))
            // Soft cup holders
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.34), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.34), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.54), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.54), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.55))
            let rail = UIColor(red: 0.58, green: 0.40, blue: 0.26, alpha: 1)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.14, y: h * 0.54), to: CGPoint(x: w * 0.86, y: h * 0.54), width: h * 0.10, color: rail)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.14, y: h * 0.34), to: CGPoint(x: w * 0.86, y: h * 0.34), width: h * 0.085, color: rail)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.50), rx: w * 0.18, ry: h * 0.025, color: UIColor.white.withAlphaComponent(0.14))
            // Flower box filler (Horse Tales jump)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.70), rx: w * 0.30, ry: h * 0.09, color: UIColor(red: 0.30, green: 0.52, blue: 0.28, alpha: 0.58))
            for fx in [0.34, 0.42, 0.50, 0.58, 0.66] as [CGFloat] {
                let warm = fx.truncatingRemainder(dividingBy: 0.16) < 0.08
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * fx, y: h * 0.66),
                    rx: w * 0.035,
                    ry: h * 0.03,
                    color: warm
                        ? UIColor(red: 0.90, green: 0.68, blue: 0.48, alpha: 0.55)
                        : UIColor(red: 0.82, green: 0.48, blue: 0.42, alpha: 0.48)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.12, y: h * 0.18), rx: w * 0.04, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.16))
        }
    }

    /// Soft reflective pond — replaces flat Theme.water circles.
    static func pond(size: CGSize = CGSize(width: 280, height: 180)) -> SKTexture {
        texture(key: "painterly-pond-v1", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Cool contact shadow under water
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.78), rx: w * 0.46, ry: h * 0.22, color: UIColor(red: 0.08, green: 0.18, blue: 0.16, alpha: 0.35))
            let deep = UIColor(red: 0.22, green: 0.48, blue: 0.58, alpha: 0.92)
            let mid = UIColor(red: 0.36, green: 0.66, blue: 0.72, alpha: 0.88)
            let shallow = UIColor(red: 0.55, green: 0.78, blue: 0.78, alpha: 0.75)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.52), rx: w * 0.44, ry: h * 0.34, color: deep)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.48), rx: w * 0.30, ry: h * 0.22, color: mid)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.58), rx: w * 0.22, ry: h * 0.16, color: shallow)
            // Sky reflection streak
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.40), rx: w * 0.22, ry: h * 0.08, color: UIColor(red: 0.85, green: 0.92, blue: 0.98, alpha: 0.35))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.44), rx: w * 0.12, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.28))
            // Soft reed clumps on bank
            for i in 0..<6 {
                let rx = 0.18 + CGFloat(i) * 0.12
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * rx, y: h * 0.72),
                    to: CGPoint(x: w * (rx + 0.01), y: h * 0.58),
                    width: 2.4,
                    color: UIColor(red: 0.30, green: 0.48, blue: 0.28, alpha: 0.55)
                )
            }
            // Near bank mud rim
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.78), rx: w * 0.40, ry: h * 0.08, color: UIColor(red: 0.48, green: 0.40, blue: 0.28, alpha: 0.35))
        }
    }

    static func barn(size: CGSize = CGSize(width: 480, height: 350)) -> SKTexture {
        texture(key: "painterly-barn-v9", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Cool contact shadow
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.94), rx: w * 0.48, ry: h * 0.055, color: UIColor(red: 0.08, green: 0.16, blue: 0.14, alpha: 0.42))
            // Horse Tales terracotta (warmer, less cartoon-red)
            let wall = UIColor(red: 0.66, green: 0.34, blue: 0.26, alpha: 1)
            let wallShade = UIColor(red: 0.46, green: 0.22, blue: 0.18, alpha: 1)
            let wallLight = UIColor(red: 0.78, green: 0.46, blue: 0.34, alpha: 1)
            let timber = UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 1)
            // Stone foundation strip
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.06, y: h * 0.84), to: CGPoint(x: w * 0.96, y: h * 0.84), width: h * 0.08, color: UIColor(red: 0.58, green: 0.54, blue: 0.48, alpha: 1))
            for i in 0..<8 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.12 + CGFloat(i) * 0.10), y: h * 0.84),
                    rx: w * 0.035,
                    ry: h * 0.028,
                    color: UIColor(red: 0.48 + CGFloat(i % 3) * 0.04, green: 0.44, blue: 0.40, alpha: 0.55)
                )
            }
            // Lean-to shed (right)
            let shed = UIBezierPath(roundedRect: CGRect(x: w * 0.70, y: h * 0.50, width: w * 0.26, height: h * 0.34), cornerRadius: 5)
            PainterlyBrush.filledSoftPath(cg, path: shed.cgPath, color: wallShade, feather: 4)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.82, y: h * 0.56), rx: w * 0.10, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.08))
            // Main body
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.06, y: h * 0.30, width: w * 0.70, height: h * 0.54),
                base: wall, highlight: wallLight, shade: wallShade
            )
            // Soft vertical board washes + timber posts
            for i in 0..<11 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.11 + CGFloat(i) * 0.058), y: h * 0.56),
                    rx: w * 0.012,
                    ry: h * 0.22,
                    color: UIColor.black.withAlphaComponent(0.035 + CGFloat(i % 3) * 0.012)
                )
            }
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.08, y: h * 0.32), to: CGPoint(x: w * 0.08, y: h * 0.82), width: w * 0.018, color: timber.withAlphaComponent(0.55))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.72, y: h * 0.32), to: CGPoint(x: w * 0.72, y: h * 0.82), width: w * 0.018, color: timber.withAlphaComponent(0.55))
            // Warm sun wash left / cool shade right
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.42), rx: w * 0.24, ry: h * 0.18, color: UIColor(red: 1.0, green: 0.94, blue: 0.82, alpha: 0.22))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.60, y: h * 0.58), rx: w * 0.18, ry: h * 0.20, color: wallShade.withAlphaComponent(0.24))
            // Soft roof with overhang
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.00, y: h * 0.36))
            roof.addQuadCurve(to: CGPoint(x: w * 0.40, y: h * 0.05), control: CGPoint(x: w * 0.16, y: h * 0.07))
            roof.addQuadCurve(to: CGPoint(x: w * 0.78, y: h * 0.36), control: CGPoint(x: w * 0.64, y: h * 0.07))
            roof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: roof, color: UIColor(red: 0.30, green: 0.20, blue: 0.16, alpha: 1), feather: 7)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.32, y: h * 0.16), rx: w * 0.18, ry: h * 0.045, color: UIColor.white.withAlphaComponent(0.14))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.52, y: h * 0.22), rx: w * 0.09, ry: h * 0.03, color: UIColor(red: 0.32, green: 0.48, blue: 0.28, alpha: 0.20))
            // Shed roof
            let shedRoof = CGMutablePath()
            shedRoof.move(to: CGPoint(x: w * 0.68, y: h * 0.52))
            shedRoof.addLine(to: CGPoint(x: w * 0.76, y: h * 0.42))
            shedRoof.addLine(to: CGPoint(x: w * 0.98, y: h * 0.52))
            shedRoof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: shedRoof, color: UIColor(red: 0.26, green: 0.17, blue: 0.13, alpha: 1), feather: 4)
            // Cupola + weathervane stem
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.34, y: h * 0.04, width: w * 0.12, height: h * 0.10),
                base: wall, highlight: wallLight, shade: wallShade
            )
            let cupolaRoof = CGMutablePath()
            cupolaRoof.move(to: CGPoint(x: w * 0.32, y: h * 0.06))
            cupolaRoof.addLine(to: CGPoint(x: w * 0.40, y: h * 0.00))
            cupolaRoof.addLine(to: CGPoint(x: w * 0.48, y: h * 0.06))
            cupolaRoof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: cupolaRoof, color: UIColor(red: 0.28, green: 0.18, blue: 0.14, alpha: 1), feather: 2)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.00), to: CGPoint(x: w * 0.40, y: h * -0.03), width: 2.0, color: timber)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * -0.035), rx: w * 0.025, ry: h * 0.012, color: UIColor(red: 0.55, green: 0.45, blue: 0.30, alpha: 0.85))
            // Cream X-brace double doors (Horse Tales barn cue)
            let door = UIBezierPath(roundedRect: CGRect(x: w * 0.26, y: h * 0.50, width: w * 0.30, height: h * 0.32), cornerRadius: 4)
            PainterlyBrush.filledSoftPath(cg, path: door.cgPath, color: UIColor(cgColor: Theme.barnTrim.cgColor), feather: 2.5)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.41, y: h * 0.52), to: CGPoint(x: w * 0.41, y: h * 0.80), width: 2.0, color: timber.withAlphaComponent(0.55))
            // Soft X braces (left + right leaf)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.28, y: h * 0.54), to: CGPoint(x: w * 0.40, y: h * 0.78), width: 2.4, color: timber.withAlphaComponent(0.45))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.54), to: CGPoint(x: w * 0.28, y: h * 0.78), width: 2.4, color: timber.withAlphaComponent(0.45))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.54), to: CGPoint(x: w * 0.54, y: h * 0.78), width: 2.4, color: timber.withAlphaComponent(0.45))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.54, y: h * 0.54), to: CGPoint(x: w * 0.42, y: h * 0.78), width: 2.4, color: timber.withAlphaComponent(0.45))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.64), rx: w * 0.014, ry: h * 0.018, color: timber)
            // Hay loft opening (dark recess + warm straw hint)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.26), rx: w * 0.08, ry: h * 0.055, color: UIColor(red: 0.18, green: 0.14, blue: 0.12, alpha: 0.85))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.28), rx: w * 0.055, ry: h * 0.028, color: UIColor(red: 0.82, green: 0.68, blue: 0.38, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.24), rx: w * 0.025, ry: h * 0.016, color: UIColor.white.withAlphaComponent(0.28))
            // Side window on shed
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.82, y: h * 0.62), rx: w * 0.04, ry: h * 0.035, color: UIColor(red: 0.50, green: 0.68, blue: 0.82, alpha: 0.78))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.805, y: h * 0.605), rx: w * 0.012, ry: h * 0.01, color: UIColor.white.withAlphaComponent(0.40))
            // Soft stall door hints along lower wall (Horse Tales aisle read)
            for i in 0..<3 {
                let sx = 0.12 + CGFloat(i) * 0.14
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * sx, y: h * 0.72),
                    rx: w * 0.045,
                    ry: h * 0.06,
                    color: UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.35)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * sx, y: h * 0.68),
                    rx: w * 0.03,
                    ry: h * 0.025,
                    color: UIColor(red: 0.55, green: 0.72, blue: 0.82, alpha: 0.25)
                )
            }
            // Hay bale stack by lean-to
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.88, y: h * 0.80), rx: w * 0.06, ry: h * 0.035, color: UIColor(red: 0.78, green: 0.64, blue: 0.34, alpha: 0.85))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.76), rx: w * 0.055, ry: h * 0.03, color: UIColor(red: 0.72, green: 0.58, blue: 0.30, alpha: 0.80))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.90, y: h * 0.78), rx: w * 0.02, ry: h * 0.015, color: UIColor.white.withAlphaComponent(0.18))
            // Soft ivy / moss near foundation
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.82), rx: w * 0.08, ry: h * 0.03, color: UIColor(red: 0.32, green: 0.48, blue: 0.28, alpha: 0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.64, y: h * 0.82), rx: w * 0.06, ry: h * 0.025, color: UIColor(red: 0.36, green: 0.52, blue: 0.30, alpha: 0.35))
        }
    }

    static func house(size: CGSize = CGSize(width: 310, height: 240)) -> SKTexture {
        texture(key: "painterly-house-v8", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.93), rx: w * 0.44, ry: h * 0.055, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.34))
            let cream = UIColor(red: 0.93, green: 0.87, blue: 0.75, alpha: 1)
            let creamShade = UIColor(red: 0.72, green: 0.64, blue: 0.52, alpha: 1)
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.76, height: h * 0.48),
                base: cream, highlight: UIColor.white, shade: creamShade
            )
            for i in 0..<6 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.5, y: h * (0.40 + CGFloat(i) * 0.07)),
                    rx: w * 0.34,
                    ry: h * 0.01,
                    color: creamShade.withAlphaComponent(0.14)
                )
            }
            // Porch deck + posts
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.06, y: h * 0.78), to: CGPoint(x: w * 0.94, y: h * 0.78), width: h * 0.08, color: UIColor(red: 0.66, green: 0.56, blue: 0.42, alpha: 1))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.22, y: h * 0.52), to: CGPoint(x: w * 0.22, y: h * 0.78), width: w * 0.025, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.7))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.78, y: h * 0.52), to: CGPoint(x: w * 0.78, y: h * 0.78), width: w * 0.025, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.7))
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.02, y: h * 0.36))
            roof.addQuadCurve(to: CGPoint(x: w * 0.5, y: h * 0.03), control: CGPoint(x: w * 0.26, y: h * 0.05))
            roof.addQuadCurve(to: CGPoint(x: w * 0.98, y: h * 0.36), control: CGPoint(x: w * 0.74, y: h * 0.05))
            roof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: roof, color: UIColor(red: 0.30, green: 0.36, blue: 0.38, alpha: 1), feather: 5)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.16), rx: w * 0.16, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.14))
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.68, y: h * 0.06, width: w * 0.09, height: h * 0.16),
                base: UIColor(red: 0.55, green: 0.36, blue: 0.28, alpha: 1),
                highlight: UIColor.white,
                shade: UIColor(red: 0.35, green: 0.22, blue: 0.16, alpha: 1)
            )
            // Soft chimney smoke puff
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.02), rx: w * 0.05, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.22))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.48), to: CGPoint(x: w * 0.5, y: h * 0.76), width: w * 0.14, color: UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.26, y: h * 0.52), rx: w * 0.085, ry: h * 0.07, color: UIColor(red: 0.52, green: 0.70, blue: 0.84, alpha: 0.92))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.52), rx: w * 0.085, ry: h * 0.07, color: UIColor(red: 0.52, green: 0.70, blue: 0.84, alpha: 0.92))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.49), rx: w * 0.025, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.48))
            // Window flower boxes
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.26, y: h * 0.60), rx: w * 0.08, ry: h * 0.02, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.60), rx: w * 0.08, ry: h * 0.02, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.58), rx: w * 0.025, ry: h * 0.02, color: UIColor(red: 0.85, green: 0.55, blue: 0.40, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.76, y: h * 0.58), rx: w * 0.025, ry: h * 0.02, color: UIColor(red: 0.55, green: 0.72, blue: 0.40, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.30, y: h * 0.36), rx: w * 0.14, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.14))
            // Soft side garden hedge
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.08, y: h * 0.78), rx: w * 0.08, ry: h * 0.05, color: UIColor(red: 0.34, green: 0.52, blue: 0.30, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.92, y: h * 0.78), rx: w * 0.08, ry: h * 0.05, color: UIColor(red: 0.38, green: 0.54, blue: 0.32, alpha: 0.50))
            // Soft door knob + sidelight
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.62), rx: w * 0.012, ry: h * 0.012, color: UIColor(red: 0.72, green: 0.58, blue: 0.28, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.55), rx: w * 0.035, ry: h * 0.04, color: UIColor(red: 0.55, green: 0.70, blue: 0.82, alpha: 0.35))
        }
    }

    static func shopFront(seed: String, size: CGSize = CGSize(width: 180, height: 140)) -> SKTexture {
        texture(key: "painterly-shop-v7-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let hash = seed.unicodeScalars.reduce(0) { ($0 &* 31 &+ Int($1.value)) & 0xffff }
            let walls: [UIColor] = [
                UIColor(red: 0.90, green: 0.84, blue: 0.72, alpha: 1),
                UIColor(red: 0.58, green: 0.68, blue: 0.54, alpha: 1),
                UIColor(red: 0.72, green: 0.52, blue: 0.38, alpha: 1),
                UIColor(red: 0.82, green: 0.76, blue: 0.60, alpha: 1)
            ]
            let wall = walls[hash % walls.count]
            let wallShade = wall.darkened(by: 0.18)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.93), rx: w * 0.44, ry: h * 0.055, color: UIColor(red: 0.12, green: 0.20, blue: 0.16, alpha: 0.30))
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.56),
                base: wall, highlight: UIColor.white, shade: wallShade
            )
            // Soft clapboard
            for i in 0..<4 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.5, y: h * (0.40 + CGFloat(i) * 0.08)),
                    rx: w * 0.36,
                    ry: h * 0.01,
                    color: wallShade.withAlphaComponent(0.12)
                )
            }
            // Striped awning
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.04, y: h * 0.34), to: CGPoint(x: w * 0.96, y: h * 0.34), width: h * 0.09, color: UIColor(red: 0.55, green: 0.28, blue: 0.24, alpha: 0.65))
            for i in 0..<6 {
                let x = 0.12 + CGFloat(i) * 0.14
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.30),
                    to: CGPoint(x: w * x, y: h * 0.38),
                    width: w * 0.04,
                    color: UIColor(red: 0.92, green: 0.86, blue: 0.72, alpha: 0.55)
                )
            }
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.00, y: h * 0.34))
            roof.addQuadCurve(to: CGPoint(x: w * 0.5, y: h * 0.03), control: CGPoint(x: w * 0.26, y: h * 0.07))
            roof.addQuadCurve(to: CGPoint(x: w * 1.0, y: h * 0.34), control: CGPoint(x: w * 0.74, y: h * 0.07))
            roof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: roof, color: UIColor(red: 0.32, green: 0.26, blue: 0.20, alpha: 1), feather: 4)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.14), rx: w * 0.16, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.12))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.48), to: CGPoint(x: w * 0.5, y: h * 0.80), width: w * 0.18, color: UIColor(red: 0.42, green: 0.30, blue: 0.20, alpha: 1))
            // Door window pane
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.58), rx: w * 0.05, ry: h * 0.04, color: UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.54), rx: w * 0.105, ry: h * 0.085, color: UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.90))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.76, y: h * 0.54), rx: w * 0.105, ry: h * 0.085, color: UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.90))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.51), rx: w * 0.03, ry: h * 0.025, color: UIColor.white.withAlphaComponent(0.42))
            // Window flower boxes
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.64), rx: w * 0.09, ry: h * 0.02, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.65))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.76, y: h * 0.64), rx: w * 0.09, ry: h * 0.02, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.65))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.62), rx: w * 0.025, ry: h * 0.02, color: UIColor(red: 0.85, green: 0.55, blue: 0.40, alpha: 0.5))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.78, y: h * 0.62), rx: w * 0.025, ry: h * 0.02, color: UIColor(red: 0.55, green: 0.72, blue: 0.40, alpha: 0.5))
            // Hanging sign + chain
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.22), to: CGPoint(x: w * 0.5, y: h * 0.28), width: 1.6, color: UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.30), rx: w * 0.13, ry: h * 0.055, color: UIColor(red: 0.92, green: 0.88, blue: 0.78, alpha: 0.90))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.30), rx: w * 0.08, ry: h * 0.02, color: wallShade.withAlphaComponent(0.35))
        }
    }

    /// Sandy beach crescent with wet-sand rim.
    static func beachShore(size: CGSize = CGSize(width: 360, height: 140)) -> SKTexture {
        texture(key: "painterly-beach-v1", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.70), rx: w * 0.48, ry: h * 0.32, color: UIColor(red: 0.90, green: 0.82, blue: 0.62, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.45, y: h * 0.58), rx: w * 0.30, ry: h * 0.18, color: UIColor(red: 0.94, green: 0.88, blue: 0.72, alpha: 0.7))
            // Wet sand band near water
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.82), rx: w * 0.44, ry: h * 0.10, color: UIColor(red: 0.72, green: 0.64, blue: 0.48, alpha: 0.55))
            // Soft shell hints
            for i in 0..<5 {
                let sx = 0.22 + CGFloat(i) * 0.14
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * sx, y: h * (0.55 + CGFloat(i % 2) * 0.08)),
                    rx: w * 0.02,
                    ry: h * 0.015,
                    color: UIColor(red: 0.95, green: 0.90, blue: 0.82, alpha: 0.55)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.35, y: h * 0.48), rx: w * 0.16, ry: h * 0.06, color: UIColor.white.withAlphaComponent(0.12))
        }
    }

    /// Soft surf strip with foam crests.
    static func surfStrip(size: CGSize = CGSize(width: 360, height: 70)) -> SKTexture {
        texture(key: "painterly-surf-v1", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let deep = UIColor(red: 0.28, green: 0.55, blue: 0.68, alpha: 0.92)
            let mid = UIColor(red: 0.42, green: 0.70, blue: 0.78, alpha: 0.85)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.55), rx: w * 0.48, ry: h * 0.38, color: deep)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.45, y: h * 0.45), rx: w * 0.30, ry: h * 0.22, color: mid)
            // Foam crests
            for i in 0..<7 {
                let fx = 0.12 + CGFloat(i) * 0.12
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * fx, y: h * 0.28),
                    rx: w * 0.08,
                    ry: h * 0.12,
                    color: UIColor.white.withAlphaComponent(0.45 - CGFloat(i % 3) * 0.08)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.22), rx: w * 0.40, ry: h * 0.08, color: UIColor.white.withAlphaComponent(0.28))
        }
    }

    /// Stone ranch well with soft water glint.
    static func well(size: CGSize = CGSize(width: 96, height: 110)) -> SKTexture {
        texture(key: "painterly-well-v1", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.90), rx: w * 0.40, ry: h * 0.08, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.32))
            // Stone cylinder
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.18, y: h * 0.38, width: w * 0.64, height: h * 0.48),
                base: UIColor(red: 0.62, green: 0.58, blue: 0.52, alpha: 1),
                highlight: UIColor.white,
                shade: UIColor(red: 0.40, green: 0.36, blue: 0.32, alpha: 1)
            )
            for i in 0..<5 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.28 + CGFloat(i) * 0.12), y: h * (0.50 + CGFloat(i % 2) * 0.12)),
                    rx: w * 0.07,
                    ry: h * 0.05,
                    color: UIColor(red: 0.48, green: 0.44, blue: 0.40, alpha: 0.45)
                )
            }
            // Dark water disk
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.48), rx: w * 0.22, ry: h * 0.10, color: UIColor(red: 0.22, green: 0.42, blue: 0.52, alpha: 0.85))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.46), rx: w * 0.10, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.28))
            // Soft roof posts + beam
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.28, y: h * 0.40), to: CGPoint(x: w * 0.28, y: h * 0.16), width: w * 0.05, color: UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.72, y: h * 0.40), to: CGPoint(x: w * 0.72, y: h * 0.16), width: w * 0.05, color: UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.22, y: h * 0.16), to: CGPoint(x: w * 0.78, y: h * 0.16), width: h * 0.06, color: UIColor(red: 0.50, green: 0.36, blue: 0.22, alpha: 1))
            // Soft peaked roof
            let roof = CGMutablePath()
            roof.move(to: CGPoint(x: w * 0.16, y: h * 0.18))
            roof.addLine(to: CGPoint(x: w * 0.5, y: h * 0.04))
            roof.addLine(to: CGPoint(x: w * 0.84, y: h * 0.18))
            roof.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: roof, color: UIColor(red: 0.34, green: 0.24, blue: 0.16, alpha: 1), feather: 3)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.12), rx: w * 0.10, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.14))
            // Soft hanging bucket
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.18), to: CGPoint(x: w * 0.5, y: h * 0.32), width: 1.6, color: UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.34), rx: w * 0.07, ry: h * 0.05, color: UIColor(red: 0.55, green: 0.36, blue: 0.24, alpha: 0.85))
        }
    }

    /// Soft push-mower silhouette for lawn hub.
    static func mower(size: CGSize = CGSize(width: 80, height: 48)) -> SKTexture {
        texture(key: "painterly-mower-v1", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.88), rx: w * 0.40, ry: h * 0.10, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.28))
            // Deck
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.62), rx: w * 0.36, ry: h * 0.22, color: UIColor(red: 0.28, green: 0.48, blue: 0.36, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.55), rx: w * 0.16, ry: h * 0.10, color: UIColor.white.withAlphaComponent(0.14))
            // Wheels
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.72), rx: w * 0.10, ry: h * 0.14, color: UIColor(red: 0.18, green: 0.18, blue: 0.18, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.72), rx: w * 0.10, ry: h * 0.14, color: UIColor(red: 0.18, green: 0.18, blue: 0.18, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.70), rx: w * 0.035, ry: h * 0.05, color: UIColor(red: 0.70, green: 0.70, blue: 0.72, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.70), rx: w * 0.035, ry: h * 0.05, color: UIColor(red: 0.70, green: 0.70, blue: 0.72, alpha: 0.7))
            // Handle
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.55, y: h * 0.55), to: CGPoint(x: w * 0.78, y: h * 0.18), width: 3.2, color: UIColor(red: 0.35, green: 0.35, blue: 0.36, alpha: 1))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.70, y: h * 0.16), to: CGPoint(x: w * 0.88, y: h * 0.22), width: 3.0, color: UIColor(red: 0.35, green: 0.35, blue: 0.36, alpha: 1))
        }
    }

    /// Soft pasture fence rail (replaces flat Theme.fence softRect).
    static func fenceRail(size: CGSize = CGSize(width: 96, height: 20)) -> SKTexture {
        texture(key: "painterly-fence-rail-v1", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let wood = UIColor(red: 0.62, green: 0.50, blue: 0.34, alpha: 1)
            let shade = UIColor(red: 0.42, green: 0.32, blue: 0.20, alpha: 1)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.55), rx: w * 0.48, ry: h * 0.38, color: wood)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.40), rx: w * 0.44, ry: h * 0.18, color: UIColor.white.withAlphaComponent(0.14))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.70), rx: w * 0.44, ry: h * 0.14, color: shade.withAlphaComponent(0.35))
            // Soft grain streaks
            for i in 0..<4 {
                let y = 0.35 + CGFloat(i) * 0.12
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * 0.08, y: h * y),
                    to: CGPoint(x: w * 0.92, y: h * (y + 0.02)),
                    width: 1.4,
                    color: shade.withAlphaComponent(0.22)
                )
            }
            // End post nubs
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.06, y: h * 0.5), rx: w * 0.05, ry: h * 0.35, color: shade.withAlphaComponent(0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.94, y: h * 0.5), rx: w * 0.05, ry: h * 0.35, color: shade.withAlphaComponent(0.55))
        }
    }

    /// Soft meadow bush / flower clump prop.
    static func bush(seed: Int, size: CGSize = CGSize(width: 72, height: 48)) -> SKTexture {
        texture(key: "painterly-bush-v1-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.85), rx: w * 0.36, ry: h * 0.12, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.28))
            let greens: [UIColor] = [
                UIColor(red: 0.34, green: 0.52, blue: 0.30, alpha: 0.9),
                UIColor(red: 0.44, green: 0.58, blue: 0.32, alpha: 0.85),
                UIColor(red: 0.28, green: 0.46, blue: 0.28, alpha: 0.88)
            ]
            for i in 0..<5 {
                let ox = CGFloat((i * 19 + seed * 7) % 40) / 100 - 0.15
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.5 + ox), y: h * (0.45 + CGFloat(i % 3) * 0.08)),
                    rx: w * (0.28 - CGFloat(i % 3) * 0.04),
                    ry: h * (0.28 - CGFloat(i % 2) * 0.04),
                    color: greens[(i + seed) % greens.count]
                )
            }
            // Tiny flower dots
            let blooms: [UIColor] = [
                UIColor(red: 0.90, green: 0.70, blue: 0.50, alpha: 0.7),
                UIColor(red: 0.85, green: 0.50, blue: 0.45, alpha: 0.6),
                UIColor(red: 0.95, green: 0.92, blue: 0.80, alpha: 0.65)
            ]
            for i in 0..<4 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.30 + CGFloat((i * 17 + seed) % 40) / 100), y: h * (0.35 + CGFloat(i % 3) * 0.1)),
                    rx: w * 0.04,
                    ry: h * 0.05,
                    color: blooms[(i + seed) % blooms.count]
                )
            }
        }
    }

    static func tree(seed: Int, size: CGSize = CGSize(width: 170, height: 210)) -> SKTexture {
        texture(key: "painterly-tree-v8-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.94), rx: w * 0.32, ry: h * 0.05, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.34))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.90), to: CGPoint(x: w * 0.5, y: h * 0.40), width: w * 0.12, color: UIColor(red: 0.40, green: 0.28, blue: 0.16, alpha: 1))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.48, y: h * 0.78), to: CGPoint(x: w * 0.45, y: h * 0.48), width: w * 0.04, color: UIColor(red: 0.28, green: 0.18, blue: 0.10, alpha: 0.48))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.50), to: CGPoint(x: w * 0.26, y: h * 0.32), width: w * 0.055, color: UIColor(red: 0.38, green: 0.26, blue: 0.15, alpha: 0.88))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.48), to: CGPoint(x: w * 0.74, y: h * 0.30), width: w * 0.055, color: UIColor(red: 0.38, green: 0.26, blue: 0.15, alpha: 0.88))
            // Ochre-sage canopy (match ranch meadow, not neon lime)
            let greens: [UIColor] = [
                UIColor(red: 0.32, green: 0.52, blue: 0.30, alpha: 0.90),
                UIColor(red: 0.42, green: 0.58, blue: 0.32, alpha: 0.86),
                UIColor(red: 0.26, green: 0.44, blue: 0.26, alpha: 0.88),
                UIColor(red: 0.50, green: 0.62, blue: 0.34, alpha: 0.82),
                UIColor(red: 0.38, green: 0.54, blue: 0.30, alpha: 0.84),
                UIColor(red: 0.55, green: 0.58, blue: 0.32, alpha: 0.70) // ochre leaf wash
            ]
            for i in 0..<14 {
                let ox = CGFloat((i * 17 + seed * 11) % 40) / 100 - 0.18
                let oy = CGFloat((i * 13 + seed * 5) % 26) / 100
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.5 + ox), y: h * (0.14 + oy + CGFloat(i % 4) * 0.045)),
                    rx: w * (0.30 - CGFloat(i % 5) * 0.018),
                    ry: h * (0.15 - CGFloat(i % 4) * 0.01),
                    color: greens[(i + seed) % greens.count]
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.14), rx: w * 0.16, ry: h * 0.09, color: UIColor(red: 0.88, green: 0.90, blue: 0.50, alpha: 0.18))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.16), rx: w * 0.13, ry: h * 0.07, color: UIColor.white.withAlphaComponent(0.12))
            // Orchard apple dots when seed ≥ 10 (RanchWorld orchard uses 10+)
            if seed >= 10 {
                let apple = UIColor(red: 0.78, green: 0.28, blue: 0.24, alpha: 0.85)
                for i in 0..<7 {
                    let ax = 0.32 + CGFloat((i * 13 + seed) % 36) / 100
                    let ay = 0.22 + CGFloat((i * 17 + seed * 3) % 28) / 100
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * ax, y: h * ay), rx: w * 0.028, ry: h * 0.022, color: apple)
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (ax - 0.008), y: h * (ay - 0.006)), rx: w * 0.01, ry: h * 0.008, color: UIColor.white.withAlphaComponent(0.35))
                }
            }
        }
    }

    static func debris(seed: Int, size: CGSize = CGSize(width: 52, height: 30)) -> SKTexture {
        texture(key: "painterly-debris-v6-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft hay / stone / wood scrap cluster
            let base: UIColor = (seed % 3 == 0)
                ? UIColor(red: 0.72, green: 0.62, blue: 0.38, alpha: 0.88) // hay
                : (seed % 3 == 1)
                    ? UIColor(red: 0.52, green: 0.48, blue: 0.42, alpha: 0.90) // stone
                    : UIColor(red: 0.48, green: 0.36, blue: 0.22, alpha: 0.88) // wood
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.80), rx: w * 0.40, ry: h * 0.18, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.28))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.55), rx: w * 0.40, ry: h * 0.30, color: base)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.48), rx: w * 0.22, ry: h * 0.20, color: base.darkened(by: 0.12).withAlphaComponent(0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.42), rx: w * 0.16, ry: h * 0.14, color: UIColor.white.withAlphaComponent(0.14))
            if seed % 3 == 0 {
                for i in 0..<3 {
                    PainterlyBrush.softStroke(
                        cg,
                        from: CGPoint(x: w * (0.25 + CGFloat(i) * 0.15), y: h * 0.70),
                        to: CGPoint(x: w * (0.30 + CGFloat(i) * 0.15), y: h * 0.30),
                        width: 1.8,
                        color: UIColor(red: 0.60, green: 0.50, blue: 0.28, alpha: 0.55)
                    )
                }
            }
        }
    }

    static func barrel(size: CGSize = CGSize(width: 56, height: 62)) -> SKTexture {
        texture(key: "painterly-barrel-v7", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.92), rx: w * 0.44, ry: h * 0.09, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.34))
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.12, y: h * 0.10, width: w * 0.76, height: h * 0.74),
                base: UIColor(red: 0.68, green: 0.36, blue: 0.24, alpha: 1),
                highlight: UIColor.white,
                shade: UIColor(red: 0.34, green: 0.16, blue: 0.10, alpha: 1)
            )
            // Soft stave suggestion
            for i in 0..<5 {
                let x = 0.22 + CGFloat(i) * 0.14
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.16),
                    to: CGPoint(x: w * x, y: h * 0.78),
                    width: 1.6,
                    color: UIColor(red: 0.40, green: 0.20, blue: 0.12, alpha: 0.22)
                )
            }
            for y in [0.26, 0.48, 0.70] as [CGFloat] {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.5, y: h * y),
                    rx: w * 0.36,
                    ry: h * 0.04,
                    color: UIColor(red: 0.36, green: 0.22, blue: 0.12, alpha: 0.58)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.30), rx: w * 0.12, ry: h * 0.18, color: UIColor.white.withAlphaComponent(0.18))
            // Soft lid rim
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.12), rx: w * 0.30, ry: h * 0.04, color: UIColor(red: 0.50, green: 0.30, blue: 0.18, alpha: 0.55))
        }
    }

    static func arenaRing(size: CGSize = CGSize(width: 260, height: 160)) -> SKTexture {
        texture(key: "painterly-arena-v7", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.5, y: h * 0.5),
                rx: w * 0.46,
                ry: h * 0.42,
                color: UIColor(cgColor: Theme.path.cgColor).withAlphaComponent(0.52)
            )
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.4, y: h * 0.45), rx: w * 0.22, ry: h * 0.16, color: UIColor.white.withAlphaComponent(0.11))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.58), rx: w * 0.18, ry: h * 0.12, color: UIColor(cgColor: Theme.pathShade.cgColor).withAlphaComponent(0.24))
            // Soft hoof-scuff marks
            for i in 0..<8 {
                let ox = CGFloat((i * 37) % 60) / 100 - 0.2
                let oy = CGFloat((i * 19) % 40) / 100 - 0.15
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.5 + ox), y: h * (0.5 + oy)),
                    rx: w * 0.04,
                    ry: h * 0.02,
                    color: UIColor(cgColor: Theme.pathShade.cgColor).withAlphaComponent(0.18)
                )
            }
            for i in 0..<28 {
                let t = CGFloat(i) / 28 * (.pi * 2)
                let px = w * 0.5 + cos(t) * (w * 0.42)
                let py = h * 0.5 + sin(t) * (h * 0.38)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: px, y: py), rx: 7.5, ry: 5.2, color: UIColor(cgColor: Theme.fence.cgColor).withAlphaComponent(0.80))
            }
            // Soft post uprights at cardinals
            for i in 0..<8 {
                let t = CGFloat(i) / 8 * (.pi * 2)
                let px = w * 0.5 + cos(t) * (w * 0.42)
                let py = h * 0.5 + sin(t) * (h * 0.38)
                PainterlyBrush.softStroke(cg, from: CGPoint(x: px, y: py - 6), to: CGPoint(x: px, y: py + 8), width: 3.2, color: UIColor(cgColor: Theme.fence.cgColor).withAlphaComponent(0.7))
            }
            for i in 0..<20 {
                let t = CGFloat(i) / 20 * (.pi * 2)
                let px = w * 0.5 + cos(t) * (w * 0.36)
                let py = h * 0.5 + sin(t) * (h * 0.32)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: px, y: py), rx: 3.5, ry: 2.5, color: UIColor.white.withAlphaComponent(0.12))
            }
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
