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

    static func horse(coat: MorganCoat, size: CGSize = CGSize(width: 540, height: 380)) -> SKTexture {
        let colors = Theme.horseCoat(coat)
        return texture(key: "painterly-horse-v14-\(coat.rawValue)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let body = UIColor(cgColor: colors.body.cgColor)
            let mane = UIColor(cgColor: colors.mane.cgColor)
            let shade = body.darkened(by: 0.28)
            let light = body.lightened(by: 0.34)
            let mid = body.darkened(by: 0.12)

            // Cool elongated contact shadow
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.40, y: h * 0.95),
                rx: w * 0.52,
                ry: h * 0.052,
                color: UIColor(red: 0.08, green: 0.16, blue: 0.14, alpha: 0.50)
            )

            // Ride and Rescue: longer legs (~55% of height), arched crest, deep chest
            let silhouette = CGMutablePath()
            silhouette.move(to: CGPoint(x: w * 0.08, y: h * 0.38))
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.30, y: h * 0.22), control: CGPoint(x: w * 0.14, y: h * 0.20)) // croup
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.54, y: h * 0.24), control: CGPoint(x: w * 0.44, y: h * 0.18)) // back
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.72, y: h * 0.10), control: CGPoint(x: w * 0.64, y: h * 0.26)) // withers → crest
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.88, y: h * 0.06), control: CGPoint(x: w * 0.80, y: h * 0.00)) // poll
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.98, y: h * 0.14), control: CGPoint(x: w * 0.99, y: h * 0.08)) // muzzle tip
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.90, y: h * 0.20), control: CGPoint(x: w * 0.96, y: h * 0.20)) // jaw
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.70, y: h * 0.28), control: CGPoint(x: w * 0.82, y: h * 0.30)) // throatlatch
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.58, y: h * 0.38), control: CGPoint(x: w * 0.66, y: h * 0.36)) // chest
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.44, y: h * 0.48), control: CGPoint(x: w * 0.52, y: h * 0.50)) // belly start
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.18, y: h * 0.50), control: CGPoint(x: w * 0.30, y: h * 0.54)) // belly
            silhouette.addQuadCurve(to: CGPoint(x: w * 0.06, y: h * 0.44), control: CGPoint(x: w * 0.08, y: h * 0.54)) // dock
            silhouette.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: silhouette, color: body, feather: 9)

            // Horse Tales muscle / value map (Ride and Rescue planes)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.15, y: h * 0.34), rx: w * 0.12, ry: h * 0.12, color: light.withAlphaComponent(0.40)) // hip highlight
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.13, y: h * 0.42), rx: w * 0.07, ry: h * 0.07, color: shade.withAlphaComponent(0.30)) // hip pocket
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.18, y: h * 0.38), rx: w * 0.05, ry: h * 0.08, color: mid.withAlphaComponent(0.28)) // gaskin plane
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.32, y: h * 0.30), rx: w * 0.16, ry: h * 0.05, color: light.withAlphaComponent(0.44)) // loin
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.46), rx: w * 0.20, ry: h * 0.07, color: shade.withAlphaComponent(0.38)) // barrel shade
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.40), rx: w * 0.10, ry: h * 0.04, color: light.withAlphaComponent(0.16)) // belly catch
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.32), rx: w * 0.10, ry: h * 0.10, color: mid.withAlphaComponent(0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.52, y: h * 0.28), rx: w * 0.07, ry: h * 0.08, color: light.withAlphaComponent(0.36)) // shoulder
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.24), rx: w * 0.05, ry: h * 0.06, color: light.withAlphaComponent(0.22)) // scapula ridge
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.40), rx: w * 0.08, ry: h * 0.08, color: shade.withAlphaComponent(0.28)) // elbow pocket
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.34), rx: w * 0.07, ry: h * 0.06, color: light.withAlphaComponent(0.32)) // pectoral catch
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.68, y: h * 0.20), rx: w * 0.07, ry: h * 0.10, color: light.withAlphaComponent(0.38)) // neck crest light
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.28), rx: w * 0.05, ry: h * 0.08, color: shade.withAlphaComponent(0.26)) // neck underside
            // Soft jugular groove
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.70, y: h * 0.18), to: CGPoint(x: w * 0.78, y: h * 0.26), width: 2.0, color: shade.withAlphaComponent(0.18))
            // Soft girth shadow under saddle area
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.40), rx: w * 0.08, ry: h * 0.04, color: shade.withAlphaComponent(0.24))
            // Soft cool fill on far flank
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.40), rx: w * 0.10, ry: h * 0.08, color: UIColor(red: 0.55, green: 0.62, blue: 0.70, alpha: 0.10))
            // Soft stifle crease
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.20, y: h * 0.46), rx: w * 0.04, ry: h * 0.05, color: shade.withAlphaComponent(0.22))
            // Face planes
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.88, y: h * 0.12), rx: w * 0.05, ry: h * 0.05, color: light.withAlphaComponent(0.36))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.91, y: h * 0.16), rx: w * 0.04, ry: h * 0.035, color: shade.withAlphaComponent(0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.94, y: h * 0.13), rx: w * 0.03, ry: h * 0.025, color: mid.withAlphaComponent(0.34))
            // Soft blaze suggestion (subtle mid-face lift)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.93, y: h * 0.11), rx: w * 0.015, ry: h * 0.048, color: light.withAlphaComponent(0.30))
            // Soft cheekbone catch
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.14), rx: w * 0.025, ry: h * 0.02, color: light.withAlphaComponent(0.22))

            for earX in [0.74, 0.80] as [CGFloat] {
                let ear = CGMutablePath()
                ear.move(to: CGPoint(x: w * earX, y: h * 0.09))
                ear.addQuadCurve(to: CGPoint(x: w * (earX + 0.016), y: h * 0.002), control: CGPoint(x: w * earX, y: h * 0.012))
                ear.addQuadCurve(to: CGPoint(x: w * (earX + 0.038), y: h * 0.09), control: CGPoint(x: w * (earX + 0.038), y: h * 0.012))
                ear.closeSubpath()
                PainterlyBrush.filledSoftPath(cg, path: ear, color: body, feather: 2)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (earX + 0.016), y: h * 0.05), rx: w * 0.006, ry: h * 0.012, color: shade.withAlphaComponent(0.45))
            }

            // Cascading mane — mass then highlight ribbons
            for i in 0..<38 {
                let t = CGFloat(i) / 38
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.42 + t * 0.36), y: h * (0.24 - t * 0.16)),
                    rx: w * (0.06 - t * 0.022),
                    ry: h * (0.11 - t * 0.028),
                    color: mane.withAlphaComponent(0.96 - t * 0.28)
                )
            }
            for i in 0..<18 {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (0.76 + CGFloat(i) * 0.008), y: h * 0.035),
                    to: CGPoint(x: w * (0.78 + CGFloat(i) * 0.013), y: h * 0.16),
                    width: 3.2,
                    color: mane.lightened(by: 0.16).withAlphaComponent(0.56)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.85, y: h * 0.06), rx: w * 0.045, ry: h * 0.05, color: mane.withAlphaComponent(0.90))
            // Soft forelock over poll
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.82, y: h * 0.04), rx: w * 0.055, ry: h * 0.045, color: mane.withAlphaComponent(0.85))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.80, y: h * 0.02), to: CGPoint(x: w * 0.86, y: h * 0.10), width: 2.8, color: mane.lightened(by: 0.12).withAlphaComponent(0.48))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.81, y: h * 0.015), to: CGPoint(x: w * 0.88, y: h * 0.09), width: 2.2, color: mane.darkened(by: 0.08).withAlphaComponent(0.35))
            // Mane under-shadow for volume
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.22), rx: w * 0.13, ry: h * 0.045, color: mane.darkened(by: 0.20).withAlphaComponent(0.32))

            // Full flowing tail
            let tail = CGMutablePath()
            tail.move(to: CGPoint(x: w * 0.10, y: h * 0.34))
            tail.addQuadCurve(to: CGPoint(x: w * -0.04, y: h * 0.68), control: CGPoint(x: w * -0.08, y: h * 0.42))
            tail.addQuadCurve(to: CGPoint(x: w * 0.10, y: h * 0.80), control: CGPoint(x: w * 0.02, y: h * 0.88))
            tail.addQuadCurve(to: CGPoint(x: w * 0.13, y: h * 0.38), control: CGPoint(x: w * 0.03, y: h * 0.52))
            tail.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: tail, color: mane, feather: 9)
            for i in 0..<14 {
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * 0.09, y: h * 0.38),
                    to: CGPoint(x: w * (-0.02 + CGFloat(i) * 0.015), y: h * 0.76),
                    width: 3.6,
                    color: mane.withAlphaComponent(0.42)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.02, y: h * 0.55), rx: w * 0.04, ry: h * 0.08, color: mane.lightened(by: 0.12).withAlphaComponent(0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.00, y: h * 0.70), rx: w * 0.05, ry: h * 0.06, color: mane.darkened(by: 0.15).withAlphaComponent(0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.04, y: h * 0.78), rx: w * 0.035, ry: h * 0.04, color: mane.lightened(by: 0.08).withAlphaComponent(0.20))

            // Longer slender legs with joint knobs + hoof
            let legs: [(CGFloat, Bool, CGFloat)] = [
                (0.16, false, 0.006), (0.26, false, -0.004), (0.46, true, 0.008), (0.56, true, -0.006)
            ]
            for (x, whiteSock, lean) in legs {
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * x, y: h * 0.48), to: CGPoint(x: w * (x + lean), y: h * 0.66), width: w * 0.032, color: body)
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (x + lean), y: h * 0.64), to: CGPoint(x: w * (x + lean * 1.8), y: h * 0.90), width: w * 0.017, color: body)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 0.5), y: h * 0.62), rx: w * 0.016, ry: h * 0.024, color: shade.withAlphaComponent(0.34)) // knee/hock
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 1.5), y: h * 0.84), rx: w * 0.014, ry: h * 0.016, color: body) // fetlock
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (x + 0.01), y: h * 0.50), to: CGPoint(x: w * (x + lean + 0.01), y: h * 0.82), width: w * 0.006, color: shade.withAlphaComponent(0.32))
                if whiteSock && colors.socks {
                    // Soft sock rise up cannon
                    PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (x + lean * 1.5), y: h * 0.78), to: CGPoint(x: w * (x + lean * 1.8), y: h * 0.91), width: w * 0.022, color: UIColor(white: 0.94, alpha: 0.92))
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 1.8), y: h * 0.91), rx: w * 0.024, ry: h * 0.018, color: UIColor(white: 0.95, alpha: 1))
                } else {
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 1.8), y: h * 0.91), rx: w * 0.024, ry: h * 0.018, color: UIColor(white: 0.07, alpha: 1))
                }
                // Soft hoof wedge + coronary band
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 1.85), y: h * 0.935), rx: w * 0.018, ry: h * 0.012, color: UIColor(red: 0.28, green: 0.18, blue: 0.10, alpha: 0.85))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (x + lean * 1.82), y: h * 0.922), rx: w * 0.016, ry: h * 0.006, color: UIColor(red: 0.40, green: 0.28, blue: 0.16, alpha: 0.45))
            }

            // Eye + brow + nostril (readable at distance)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.845, y: h * 0.10), rx: w * 0.018, ry: h * 0.012, color: shade.withAlphaComponent(0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.85, y: h * 0.108), rx: w * 0.012, ry: h * 0.014, color: UIColor(white: 0.05, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.852, y: h * 0.108), rx: w * 0.006, ry: h * 0.007, color: UIColor(red: 0.35, green: 0.22, blue: 0.12, alpha: 0.70)) // iris
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.855, y: h * 0.102), rx: w * 0.004, ry: h * 0.005, color: UIColor.white.withAlphaComponent(0.95))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.96, y: h * 0.14), rx: w * 0.012, ry: h * 0.01, color: shade.withAlphaComponent(0.62))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.968, y: h * 0.138), rx: w * 0.004, ry: h * 0.004, color: UIColor(red: 0.55, green: 0.35, blue: 0.32, alpha: 0.45))
            // Soft mouth crease
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.94, y: h * 0.16), to: CGPoint(x: w * 0.98, y: h * 0.15), width: 1.3, color: shade.withAlphaComponent(0.35))
            // Bridle set + bit ring
            let leather = UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.50)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.80, y: h * 0.11), to: CGPoint(x: w * 0.92, y: h * 0.17), width: 2.0, color: leather)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.82, y: h * 0.08), to: CGPoint(x: w * 0.93, y: h * 0.11), width: 1.8, color: leather)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.92, y: h * 0.14), to: CGPoint(x: w * 0.97, y: h * 0.15), width: 1.6, color: leather)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.945, y: h * 0.155), rx: w * 0.012, ry: h * 0.012, color: UIColor(red: 0.72, green: 0.68, blue: 0.52, alpha: 0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.945, y: h * 0.155), rx: w * 0.005, ry: h * 0.005, color: UIColor(red: 0.85, green: 0.82, blue: 0.65, alpha: 0.40)) // bit glint
            // Soft rein line
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.94, y: h * 0.15), to: CGPoint(x: w * 0.55, y: h * 0.30), width: 1.5, color: leather.withAlphaComponent(0.42))
            // English saddle + pad + stirrup
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.28), rx: w * 0.15, ry: h * 0.055, color: UIColor(red: 0.20, green: 0.14, blue: 0.10, alpha: 0.60))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.26), rx: w * 0.10, ry: h * 0.04, color: UIColor(red: 0.40, green: 0.28, blue: 0.18, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.24), rx: w * 0.04, ry: h * 0.03, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.38)) // cantle light
            // Soft pad stitch hint
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.34, y: h * 0.27), to: CGPoint(x: w * 0.48, y: h * 0.27), width: 1.2, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.32))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.30), to: CGPoint(x: w * 0.40, y: h * 0.50), width: 2.2, color: leather)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.52), rx: w * 0.016, ry: h * 0.018, color: UIColor(red: 0.32, green: 0.22, blue: 0.14, alpha: 0.60))
            // Soft stirrup iron
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.54), rx: w * 0.012, ry: h * 0.008, color: UIColor(red: 0.55, green: 0.52, blue: 0.42, alpha: 0.45))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.50, y: h * 0.32), to: CGPoint(x: w * 0.62, y: h * 0.40), width: 1.8, color: leather.withAlphaComponent(0.35))
            // Soft breastplate hint
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.52, y: h * 0.34), to: CGPoint(x: w * 0.58, y: h * 0.42), width: 1.6, color: leather.withAlphaComponent(0.32))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.58, y: h * 0.42), to: CGPoint(x: w * 0.48, y: h * 0.46), width: 1.4, color: leather.withAlphaComponent(0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.42), rx: w * 0.01, ry: h * 0.01, color: UIColor(red: 0.70, green: 0.58, blue: 0.35, alpha: 0.40)) // breastplate buckle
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
        let key = "painterly-rider-v13-\(look.gender.rawValue)-\(look.skin.rawValue)-\(look.hairColor.rawValue)-\(hairStyle)-\(look.shirt.rawValue)-\(look.pants.rawValue)"
        return texture(key: key, size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.5, y: h * 0.95),
                rx: w * 0.32,
                ry: h * 0.032,
                color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.34)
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
                    color: pantsUI.darkened(by: 0.16).withAlphaComponent(0.44)
                )
                // Soft knee crease
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * x, y: h * 0.68), rx: w * 0.04, ry: h * 0.012, color: pantsUI.darkened(by: 0.14).withAlphaComponent(0.28))
                // Soft thigh highlight
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (x - 0.02), y: h * 0.48),
                    to: CGPoint(x: w * (x - 0.015), y: h * 0.64),
                    width: w * 0.022,
                    color: pantsUI.lightened(by: 0.14).withAlphaComponent(0.28)
                )
            }
            let boot = UIColor(cgColor: Theme.boots.cgColor)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.33, y: h * 0.92), rx: w * 0.125, ry: h * 0.045, color: boot)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.63, y: h * 0.92), rx: w * 0.125, ry: h * 0.045, color: boot)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.33, y: h * 0.86), rx: w * 0.08, ry: h * 0.02, color: boot.lightened(by: 0.12).withAlphaComponent(0.52))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.63, y: h * 0.86), rx: w * 0.08, ry: h * 0.02, color: boot.lightened(by: 0.12).withAlphaComponent(0.52))
            // Soft boot cuff + sole
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.26, y: h * 0.88), to: CGPoint(x: w * 0.40, y: h * 0.88), width: 1.6, color: boot.darkened(by: 0.15).withAlphaComponent(0.40))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.56, y: h * 0.88), to: CGPoint(x: w * 0.70, y: h * 0.88), width: 1.6, color: boot.darkened(by: 0.15).withAlphaComponent(0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.33, y: h * 0.945), rx: w * 0.10, ry: h * 0.01, color: boot.darkened(by: 0.20).withAlphaComponent(0.35))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.63, y: h * 0.945), rx: w * 0.10, ry: h * 0.01, color: boot.darkened(by: 0.20).withAlphaComponent(0.35))

            let torso = CGMutablePath()
            torso.move(to: CGPoint(x: w * 0.37, y: h * 0.20))
            torso.addQuadCurve(to: CGPoint(x: w * 0.63, y: h * 0.20), control: CGPoint(x: w * 0.5, y: h * 0.17))
            torso.addQuadCurve(to: CGPoint(x: w * 0.55, y: h * 0.46), control: CGPoint(x: w * 0.67, y: h * 0.34))
            torso.addQuadCurve(to: CGPoint(x: w * 0.45, y: h * 0.46), control: CGPoint(x: w * 0.5, y: h * 0.48))
            torso.addQuadCurve(to: CGPoint(x: w * 0.37, y: h * 0.20), control: CGPoint(x: w * 0.33, y: h * 0.34))
            torso.closeSubpath()
            PainterlyBrush.filledSoftPath(cg, path: torso, color: shirtUI, feather: 3.5)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.26), rx: w * 0.10, ry: h * 0.05, color: shirtUI.lightened(by: 0.25).withAlphaComponent(0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.22), rx: w * 0.08, ry: h * 0.015, color: shirtUI.darkened(by: 0.12).withAlphaComponent(0.35))
            // Soft shirt fold / seam lines + collar
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.50, y: h * 0.22), to: CGPoint(x: w * 0.50, y: h * 0.40), width: 1.6, color: shirtUI.darkened(by: 0.14).withAlphaComponent(0.38))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.28), to: CGPoint(x: w * 0.46, y: h * 0.40), width: 1.4, color: shirtUI.darkened(by: 0.10).withAlphaComponent(0.30))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.58, y: h * 0.28), to: CGPoint(x: w * 0.54, y: h * 0.40), width: 1.4, color: shirtUI.darkened(by: 0.10).withAlphaComponent(0.28))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.21), to: CGPoint(x: w * 0.48, y: h * 0.24), width: 2.0, color: shirtUI.lightened(by: 0.12).withAlphaComponent(0.42))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.60, y: h * 0.21), to: CGPoint(x: w * 0.52, y: h * 0.24), width: 2.0, color: shirtUI.lightened(by: 0.12).withAlphaComponent(0.42))
            // Soft belt / waistband
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.45), rx: w * 0.09, ry: h * 0.014, color: pantsUI.darkened(by: 0.1).withAlphaComponent(0.42))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.445), to: CGPoint(x: w * 0.58, y: h * 0.445), width: 1.8, color: UIColor(red: 0.32, green: 0.22, blue: 0.14, alpha: 0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.448), rx: w * 0.012, ry: h * 0.01, color: UIColor(red: 0.70, green: 0.58, blue: 0.35, alpha: 0.45)) // belt buckle

            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.34, y: h * 0.24), to: CGPoint(x: w * 0.16, y: h * 0.40), width: w * 0.07, color: shirtUI)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.66, y: h * 0.24), to: CGPoint(x: w * 0.84, y: h * 0.40), width: w * 0.07, color: shirtUI)
            // Soft sleeve crease
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.28, y: h * 0.28), to: CGPoint(x: w * 0.20, y: h * 0.36), width: 1.5, color: shirtUI.darkened(by: 0.12).withAlphaComponent(0.30))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.72, y: h * 0.28), to: CGPoint(x: w * 0.80, y: h * 0.36), width: 1.5, color: shirtUI.darkened(by: 0.12).withAlphaComponent(0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.42), rx: w * 0.045, ry: h * 0.030, color: skinUI)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.42), rx: w * 0.045, ry: h * 0.030, color: skinUI)
            // Soft knuckle / glove catch
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.13, y: h * 0.40), rx: w * 0.018, ry: h * 0.012, color: skinUI.lightened(by: 0.12).withAlphaComponent(0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.87, y: h * 0.40), rx: w * 0.018, ry: h * 0.012, color: skinUI.lightened(by: 0.12).withAlphaComponent(0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.435), rx: w * 0.02, ry: h * 0.01, color: skinUI.darkened(by: 0.10).withAlphaComponent(0.28))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.435), rx: w * 0.02, ry: h * 0.01, color: skinUI.darkened(by: 0.10).withAlphaComponent(0.28))

            // --- Face (Ride and Rescue readable at mount distance) ---
            let face = CGMutablePath()
            face.addEllipse(in: CGRect(x: w * 0.34, y: h * 0.048, width: w * 0.32, height: h * 0.185))
            PainterlyBrush.filledSoftPath(cg, path: face, color: skinUI, feather: 3.2)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.45, y: h * 0.095), rx: w * 0.09, ry: h * 0.065, color: skinUI.lightened(by: 0.18).withAlphaComponent(0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.155), rx: w * 0.065, ry: h * 0.05, color: skinUI.darkened(by: 0.10).withAlphaComponent(0.30))
            // Soft cheek warmth (ranch neutrals — not pink theme)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.155), rx: w * 0.04, ry: h * 0.022, color: UIColor(red: 0.78, green: 0.48, blue: 0.38, alpha: 0.22))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.155), rx: w * 0.04, ry: h * 0.022, color: UIColor(red: 0.78, green: 0.48, blue: 0.38, alpha: 0.22))
            // Soft ear lobes peeking under hair
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.33, y: h * 0.12), rx: w * 0.025, ry: h * 0.03, color: skinUI.darkened(by: 0.05).withAlphaComponent(0.70))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.67, y: h * 0.12), rx: w * 0.025, ry: h * 0.03, color: skinUI.darkened(by: 0.05).withAlphaComponent(0.70))
            // Nose bridge + tip
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.50, y: h * 0.115), to: CGPoint(x: w * 0.50, y: h * 0.168), width: w * 0.028, color: skinUI.darkened(by: 0.08).withAlphaComponent(0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.175), rx: w * 0.025, ry: h * 0.013, color: skinUI.darkened(by: 0.12).withAlphaComponent(0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.485, y: h * 0.172), rx: w * 0.008, ry: h * 0.006, color: skinUI.lightened(by: 0.10).withAlphaComponent(0.35))
            // Soft mouth + philtrum hint
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.50, y: h * 0.182), to: CGPoint(x: w * 0.50, y: h * 0.192), width: 1.4, color: skinUI.darkened(by: 0.12).withAlphaComponent(0.35))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.198), rx: w * 0.045, ry: h * 0.011, color: UIColor(red: 0.55, green: 0.32, blue: 0.30, alpha: 0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.196), rx: w * 0.02, ry: h * 0.005, color: UIColor(red: 0.70, green: 0.42, blue: 0.38, alpha: 0.35))
            // Eyes with lids + iris + catchlights (slightly larger for HUD distance)
            for ex in [0.42, 0.58] as [CGFloat] {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * ex, y: h * 0.122), rx: w * 0.042, ry: h * 0.018, color: UIColor(white: 0.95, alpha: 0.92))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * ex, y: h * 0.125), rx: w * 0.026, ry: h * 0.017, color: UIColor(red: 0.28, green: 0.36, blue: 0.42, alpha: 1)) // soft iris
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * ex, y: h * 0.126), rx: w * 0.014, ry: h * 0.012, color: UIColor(white: 0.06, alpha: 1))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (ex + 0.009), y: h * 0.118), rx: w * 0.009, ry: h * 0.007, color: UIColor.white.withAlphaComponent(0.95))
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (ex - 0.038), y: h * 0.105),
                    to: CGPoint(x: w * (ex + 0.038), y: h * 0.102),
                    width: 2.2,
                    color: hairUI.darkened(by: 0.15).withAlphaComponent(0.60)
                )
                // Soft lower lid
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (ex - 0.032), y: h * 0.136),
                    to: CGPoint(x: w * (ex + 0.032), y: h * 0.134),
                    width: 1.4,
                    color: skinUI.darkened(by: 0.12).withAlphaComponent(0.35)
                )
            }

            // --- Hair under / around helmet (Horse Tales volume + strand ribbons) ---
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.085), rx: w * 0.22, ry: h * 0.095, color: hairUI)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.11), rx: w * 0.18, ry: h * 0.04, color: hairUI.darkened(by: 0.18).withAlphaComponent(0.32))
            for i in 0..<13 {
                let t = CGFloat(i) / 13
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (0.38 + t * 0.22), y: h * 0.04),
                    to: CGPoint(x: w * (0.36 + t * 0.24), y: h * 0.15),
                    width: 2.6,
                    color: hairUI.lightened(by: 0.20).withAlphaComponent(0.44)
                )
            }
            // Soft temple wisps
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.12), rx: w * 0.05, ry: h * 0.04, color: hairUI.withAlphaComponent(0.88))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.66, y: h * 0.12), rx: w * 0.05, ry: h * 0.04, color: hairUI.withAlphaComponent(0.88))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.32, y: h * 0.10), to: CGPoint(x: w * 0.28, y: h * 0.16), width: 2.0, color: hairUI.lightened(by: 0.10).withAlphaComponent(0.40))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.68, y: h * 0.10), to: CGPoint(x: w * 0.72, y: h * 0.16), width: 2.0, color: hairUI.lightened(by: 0.10).withAlphaComponent(0.40))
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
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.032), rx: w * 0.08, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.26))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.54, y: h * 0.055), rx: w * 0.05, ry: h * 0.018, color: helmet.darkened(by: 0.12).withAlphaComponent(0.42))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.35, y: h * 0.085), to: CGPoint(x: w * 0.65, y: h * 0.085), width: 2.4, color: helmet.withAlphaComponent(0.78))
            // Soft vent dots + peak ridge
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.44, y: h * 0.048), rx: w * 0.01, ry: h * 0.008, color: helmet.darkened(by: 0.20).withAlphaComponent(0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.042), rx: w * 0.01, ry: h * 0.008, color: helmet.darkened(by: 0.20).withAlphaComponent(0.40))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.048), rx: w * 0.01, ry: h * 0.008, color: helmet.darkened(by: 0.20).withAlphaComponent(0.48))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.028), to: CGPoint(x: w * 0.60, y: h * 0.028), width: 1.6, color: helmet.lightened(by: 0.15).withAlphaComponent(0.35))
            // Chin strap
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.36, y: h * 0.10), to: CGPoint(x: w * 0.42, y: h * 0.19), width: 1.8, color: helmet.withAlphaComponent(0.58))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.64, y: h * 0.10), to: CGPoint(x: w * 0.58, y: h * 0.19), width: 1.8, color: helmet.withAlphaComponent(0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.20), rx: w * 0.04, ry: h * 0.012, color: helmet.withAlphaComponent(0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.20), rx: w * 0.015, ry: h * 0.008, color: UIColor(red: 0.70, green: 0.62, blue: 0.40, alpha: 0.45)) // soft buckle
        }
    }

    // MARK: - Environment

    static func distantHills(size: CGSize = CGSize(width: 768, height: 220)) -> SKTexture {
        texture(key: "painterly-hills-v12", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft sky blend behind hills (misty sage → sky)
            let sky = [
                UIColor(red: 0.62, green: 0.80, blue: 0.94, alpha: 0).cgColor,
                UIColor(red: 0.55, green: 0.72, blue: 0.58, alpha: 0.54).cgColor
            ] as CFArray
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: sky, locations: [0, 1]) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 0, y: h), options: [])
            }
            // Soft distant haze veil (cooler far / warmer near)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.26), rx: w * 0.58, ry: h * 0.20, color: UIColor(red: 0.78, green: 0.86, blue: 0.92, alpha: 0.20))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.18), rx: w * 0.28, ry: h * 0.10, color: UIColor(red: 0.90, green: 0.88, blue: 0.78, alpha: 0.14))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.22), rx: w * 0.22, ry: h * 0.08, color: UIColor(red: 0.70, green: 0.82, blue: 0.92, alpha: 0.12))
            // Five depth bands — far cool → near warm sage (Horse Tales atmospheric hills)
            let bands: [(UIColor, CGFloat, CGFloat, CGFloat)] = [
                (UIColor(red: 0.50, green: 0.66, blue: 0.56, alpha: 0.44), 0.36, 0.08, 0.016),
                (UIColor(red: 0.46, green: 0.62, blue: 0.50, alpha: 0.60), 0.48, 0.11, 0.017),
                (UIColor(red: 0.40, green: 0.58, blue: 0.42, alpha: 0.76), 0.58, 0.14, 0.014),
                (UIColor(red: 0.34, green: 0.52, blue: 0.36, alpha: 0.88), 0.70, 0.15, 0.011),
                (UIColor(red: 0.28, green: 0.46, blue: 0.32, alpha: 0.96), 0.84, 0.12, 0.009)
            ]
            for (color, baseY, amp, freq) in bands {
                let path = CGMutablePath()
                path.move(to: CGPoint(x: 0, y: h))
                path.addLine(to: CGPoint(x: 0, y: h * baseY))
                var x: CGFloat = 0
                let step: CGFloat = 40
                while x < w + step {
                    let peak = h * (baseY - amp - amp * 0.55 * sin(x * freq) - amp * 0.28 * sin(x * freq * 2.3) - amp * 0.12 * sin(x * freq * 4.1))
                    path.addQuadCurve(
                        to: CGPoint(x: min(w, x + step), y: h * baseY),
                        control: CGPoint(x: x + step * 0.5, y: peak)
                    )
                    x += step
                }
                path.addLine(to: CGPoint(x: w, y: h))
                path.closeSubpath()
                PainterlyBrush.filledSoftPath(cg, path: path, color: color, feather: 9)
                // Soft sun-kissed ridge highlights
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.30, y: h * (baseY - amp * 0.55)),
                    rx: w * 0.24,
                    ry: h * 0.045,
                    color: UIColor(red: 0.88, green: 0.92, blue: 0.55, alpha: 0.12)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.68, y: h * (baseY - amp * 0.40)),
                    rx: w * 0.18,
                    ry: h * 0.032,
                    color: UIColor.white.withAlphaComponent(0.08)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.50, y: h * (baseY - amp * 0.30)),
                    rx: w * 0.12,
                    ry: h * 0.022,
                    color: UIColor(red: 0.95, green: 0.90, blue: 0.70, alpha: 0.05)
                )
            }
            // Far tree-line silhouettes on nearest ridge (denser orchard read)
            for i in 0..<42 {
                let tx = w * (0.012 + CGFloat(i) * 0.024)
                let th = h * (0.035 + CGFloat(i % 5) * 0.012)
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: tx, y: h * 0.72 - th * 0.5),
                    rx: w * 0.014,
                    ry: th,
                    color: UIColor(red: 0.20, green: 0.34, blue: 0.24, alpha: 0.46)
                )
            }
            // Soft mid-ridge orchard dots
            for i in 0..<20 {
                let tx = w * (0.05 + CGFloat(i) * 0.048)
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: tx, y: h * 0.58),
                    rx: w * 0.01,
                    ry: h * 0.02,
                    color: UIColor(red: 0.24, green: 0.38, blue: 0.28, alpha: 0.32)
                )
            }
            // Soft near-ridge meadow wash + ochre lift
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.90), rx: w * 0.50, ry: h * 0.09, color: UIColor(red: 0.55, green: 0.62, blue: 0.32, alpha: 0.18))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.35, y: h * 0.92), rx: w * 0.22, ry: h * 0.05, color: UIColor(red: 0.78, green: 0.68, blue: 0.40, alpha: 0.14))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.70, y: h * 0.94), rx: w * 0.18, ry: h * 0.04, color: UIColor(red: 0.48, green: 0.58, blue: 0.34, alpha: 0.12))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.88), rx: w * 0.14, ry: h * 0.035, color: UIColor(red: 0.70, green: 0.72, blue: 0.38, alpha: 0.10))
        }
    }

    static func skyWash(size: CGSize = CGSize(width: 720, height: 400)) -> SKTexture {
        texture(key: "painterly-sky-v13", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Deep cerulean zenith → cream-ochre horizon (Horse Tales)
            let colors = [
                UIColor(red: 0.26, green: 0.52, blue: 0.92, alpha: 1).cgColor,
                UIColor(red: 0.50, green: 0.75, blue: 0.96, alpha: 1).cgColor,
                UIColor(red: 0.74, green: 0.88, blue: 0.90, alpha: 1).cgColor,
                UIColor(red: 0.96, green: 0.88, blue: 0.64, alpha: 1).cgColor
            ] as CFArray
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 0.26, 0.62, 1]) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 0, y: h), options: [])
            }
            // Soft sun disk + glow + warm corona
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.16, y: h * 0.10), rx: w * 0.42, ry: h * 0.32, color: UIColor(red: 1.0, green: 0.96, blue: 0.80, alpha: 0.42))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.16, y: h * 0.10), rx: w * 0.15, ry: h * 0.13, color: UIColor(red: 1.0, green: 0.94, blue: 0.72, alpha: 0.28))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.16, y: h * 0.10), rx: w * 0.075, ry: h * 0.065, color: UIColor(red: 1.0, green: 0.98, blue: 0.90, alpha: 0.70))
            // Soft god-ray wash
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.28), rx: w * 0.24, ry: h * 0.20, color: UIColor(red: 1.0, green: 0.95, blue: 0.82, alpha: 0.14))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.42), rx: w * 0.18, ry: h * 0.14, color: UIColor(red: 1.0, green: 0.93, blue: 0.78, alpha: 0.09))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.18), rx: w * 0.08, ry: h * 0.22, color: UIColor(red: 1.0, green: 0.96, blue: 0.85, alpha: 0.08))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.22), rx: w * 0.05, ry: h * 0.18, color: UIColor(red: 1.0, green: 0.95, blue: 0.84, alpha: 0.06))
            // High cirrus wisps
            for (cx, cy, s) in [(0.55, 0.08, 0.28), (0.78, 0.06, 0.22), (0.38, 0.05, 0.18), (0.90, 0.04, 0.14), (0.20, 0.04, 0.12), (0.66, 0.03, 0.16)] as [(CGFloat, CGFloat, CGFloat)] {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * cx, y: h * cy), rx: w * s, ry: h * 0.018, color: UIColor.white.withAlphaComponent(0.24))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (cx + 0.04), y: h * (cy + 0.012)), rx: w * s * 0.7, ry: h * 0.012, color: UIColor.white.withAlphaComponent(0.14))
            }
            // Layered cloud banks (more volume + under-shadow)
            let clouds: [(CGFloat, CGFloat, CGFloat)] = [
                (0.14, 0.18, 0.20), (0.32, 0.12, 0.22), (0.52, 0.20, 0.18),
                (0.70, 0.14, 0.24), (0.88, 0.22, 0.16), (0.42, 0.28, 0.14),
                (0.62, 0.30, 0.12), (0.22, 0.26, 0.10), (0.78, 0.26, 0.11),
                (0.48, 0.16, 0.15), (0.08, 0.24, 0.12), (0.94, 0.18, 0.13),
                (0.58, 0.10, 0.10), (0.36, 0.22, 0.09), (0.84, 0.12, 0.10),
                (0.26, 0.32, 0.09), (0.72, 0.34, 0.10), (0.16, 0.30, 0.08)
            ]
            for (cx, cy, s) in clouds {
                let c = CGPoint(x: w * cx, y: h * cy)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x, y: c.y + h * 0.045), rx: w * s * 0.95, ry: h * s * 0.24, color: UIColor(red: 0.68, green: 0.74, blue: 0.84, alpha: 0.15))
                PainterlyBrush.softBlob(cg, center: c, rx: w * s, ry: h * s * 0.42, color: UIColor.white.withAlphaComponent(0.50))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x + w * 0.055, y: c.y - h * 0.03), rx: w * s * 0.7, ry: h * s * 0.30, color: UIColor.white.withAlphaComponent(0.36))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x - w * 0.045, y: c.y + h * 0.02), rx: w * s * 0.55, ry: h * s * 0.26, color: UIColor.white.withAlphaComponent(0.24))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x + w * 0.02, y: c.y + h * 0.04), rx: w * s * 0.4, ry: h * s * 0.2, color: UIColor(red: 0.85, green: 0.88, blue: 0.92, alpha: 0.15))
                // Warm underside blush near horizon clouds
                if cy > 0.22 {
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: c.x, y: c.y + h * 0.05), rx: w * s * 0.6, ry: h * s * 0.12, color: UIColor(red: 0.95, green: 0.82, blue: 0.62, alpha: 0.10))
                }
            }
            // Soft horizon haze band
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.88), rx: w * 0.55, ry: h * 0.10, color: UIColor(red: 0.96, green: 0.90, blue: 0.72, alpha: 0.14))
        }
    }

    static func jumpFence(size: CGSize = CGSize(width: 200, height: 120)) -> SKTexture {
        texture(key: "painterly-jump-fence-v11", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.93), rx: w * 0.54, ry: h * 0.082, color: UIColor(red: 0.12, green: 0.20, blue: 0.16, alpha: 0.42))
            let post = UIColor(red: 0.82, green: 0.78, blue: 0.62, alpha: 1)
            let postShade = UIColor(red: 0.50, green: 0.46, blue: 0.34, alpha: 1)
            // Wing standards
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.10, y: h * 0.12), to: CGPoint(x: w * 0.10, y: h * 0.90), width: w * 0.09, color: post)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.90, y: h * 0.12), to: CGPoint(x: w * 0.90, y: h * 0.90), width: w * 0.09, color: post)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.08, y: h * 0.28), to: CGPoint(x: w * 0.08, y: h * 0.82), width: w * 0.025, color: postShade.withAlphaComponent(0.52))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.92, y: h * 0.28), to: CGPoint(x: w * 0.92, y: h * 0.82), width: w * 0.025, color: postShade.withAlphaComponent(0.52))
            // Soft cup holders + pin dots
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.34), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.34), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.54), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.54), rx: w * 0.04, ry: h * 0.03, color: postShade.withAlphaComponent(0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.34), rx: w * 0.012, ry: h * 0.012, color: UIColor(red: 0.35, green: 0.30, blue: 0.22, alpha: 0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.54), rx: w * 0.012, ry: h * 0.012, color: UIColor(red: 0.35, green: 0.30, blue: 0.22, alpha: 0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.54), rx: w * 0.01, ry: h * 0.01, color: UIColor(red: 0.35, green: 0.30, blue: 0.22, alpha: 0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.34), rx: w * 0.01, ry: h * 0.01, color: UIColor(red: 0.35, green: 0.30, blue: 0.22, alpha: 0.48))
            let rail = UIColor(red: 0.58, green: 0.40, blue: 0.26, alpha: 1)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.14, y: h * 0.54), to: CGPoint(x: w * 0.86, y: h * 0.54), width: h * 0.10, color: rail)
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.14, y: h * 0.34), to: CGPoint(x: w * 0.86, y: h * 0.34), width: h * 0.085, color: rail)
            // Soft rail stripe
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.18, y: h * 0.54), to: CGPoint(x: w * 0.82, y: h * 0.54), width: h * 0.035, color: UIColor(red: 0.90, green: 0.86, blue: 0.72, alpha: 0.40))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.18, y: h * 0.34), to: CGPoint(x: w * 0.82, y: h * 0.34), width: h * 0.028, color: UIColor(red: 0.90, green: 0.86, blue: 0.72, alpha: 0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.50), rx: w * 0.18, ry: h * 0.025, color: UIColor.white.withAlphaComponent(0.18))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.60, y: h * 0.32), rx: w * 0.14, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.14))
            // Flower box filler (Horse Tales jump)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.70), rx: w * 0.34, ry: h * 0.11, color: UIColor(red: 0.30, green: 0.52, blue: 0.28, alpha: 0.66))
            for fx in [0.24, 0.30, 0.36, 0.42, 0.48, 0.54, 0.60, 0.66, 0.72, 0.78] as [CGFloat] {
                let warm = Int(fx * 100) % 2 == 0
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * fx, y: h * 0.66),
                    rx: w * 0.030,
                    ry: h * 0.026,
                    color: warm
                        ? UIColor(red: 0.90, green: 0.68, blue: 0.48, alpha: 0.56)
                        : UIColor(red: 0.82, green: 0.48, blue: 0.42, alpha: 0.50)
                )
            }
            // Soft ground flowers beside standards
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.18, y: h * 0.82), rx: w * 0.07, ry: h * 0.045, color: UIColor(red: 0.88, green: 0.60, blue: 0.50, alpha: 0.42))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.82, y: h * 0.82), rx: w * 0.07, ry: h * 0.045, color: UIColor(red: 0.92, green: 0.78, blue: 0.48, alpha: 0.42))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.84), rx: w * 0.04, ry: h * 0.025, color: UIColor(red: 0.90, green: 0.72, blue: 0.40, alpha: 0.28))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.12, y: h * 0.18), rx: w * 0.04, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.18))
            // Soft top flag tip on left standard + right tip
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.10, y: h * 0.10), rx: w * 0.035, ry: h * 0.02, color: UIColor(red: 0.75, green: 0.28, blue: 0.24, alpha: 0.60))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.10, y: h * 0.12), to: CGPoint(x: w * 0.16, y: h * 0.08), width: 1.8, color: UIColor(red: 0.75, green: 0.28, blue: 0.24, alpha: 0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.90, y: h * 0.10), rx: w * 0.028, ry: h * 0.016, color: UIColor(red: 0.30, green: 0.48, blue: 0.70, alpha: 0.45))
        }
    }

    /// Soft reflective pond — replaces flat Theme.water circles.
    static func pond(size: CGSize = CGSize(width: 280, height: 180)) -> SKTexture {
        texture(key: "painterly-pond-v6", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Cool contact shadow under water
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.78), rx: w * 0.52, ry: h * 0.28, color: UIColor(red: 0.08, green: 0.18, blue: 0.16, alpha: 0.46))
            let deep = UIColor(red: 0.18, green: 0.44, blue: 0.58, alpha: 0.95)
            let mid = UIColor(red: 0.34, green: 0.64, blue: 0.74, alpha: 0.90)
            let shallow = UIColor(red: 0.55, green: 0.78, blue: 0.80, alpha: 0.78)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.52), rx: w * 0.46, ry: h * 0.36, color: deep)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.48), rx: w * 0.32, ry: h * 0.24, color: mid)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.58), rx: w * 0.24, ry: h * 0.18, color: shallow)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.56), rx: w * 0.14, ry: h * 0.10, color: UIColor(red: 0.22, green: 0.50, blue: 0.62, alpha: 0.37))
            // Soft lily pads + bloom dots
            for (lx, ly) in [(0.30, 0.54), (0.48, 0.62), (0.62, 0.52), (0.40, 0.58), (0.55, 0.56), (0.35, 0.48), (0.68, 0.58), (0.44, 0.50), (0.58, 0.46), (0.72, 0.54)] as [(CGFloat, CGFloat)] {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * lx, y: h * ly), rx: w * 0.05, ry: h * 0.025, color: UIColor(red: 0.28, green: 0.48, blue: 0.30, alpha: 0.60))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (lx + 0.01), y: h * (ly - 0.01)), rx: w * 0.012, ry: h * 0.01, color: UIColor(red: 0.92, green: 0.72, blue: 0.48, alpha: 0.50))
            }
            // Soft ripple arcs
            for i in 0..<5 {
                let t = CGFloat(i)
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.48 + t * 0.032), y: h * (0.50 + t * 0.026)),
                    rx: w * (0.08 + t * 0.032),
                    ry: h * (0.012 + t * 0.004),
                    color: UIColor.white.withAlphaComponent(0.12 - t * 0.016)
                )
            }
            // Sky reflection streak + secondary glitter
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.40), rx: w * 0.26, ry: h * 0.10, color: UIColor(red: 0.85, green: 0.92, blue: 0.98, alpha: 0.46))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.44), rx: w * 0.12, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.38))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.48), rx: w * 0.06, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.45, y: h * 0.46), rx: w * 0.04, ry: h * 0.015, color: UIColor.white.withAlphaComponent(0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.42), rx: w * 0.03, ry: h * 0.012, color: UIColor(red: 1.0, green: 0.96, blue: 0.85, alpha: 0.20))
            // Soft reed clumps on bank (taller + denser)
            for i in 0..<22 {
                let rx = 0.08 + CGFloat(i) * 0.042
                let tip = 0.44 + CGFloat(i % 3) * 0.035
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * rx, y: h * 0.74),
                    to: CGPoint(x: w * (rx + 0.012), y: h * tip),
                    width: 2.15,
                    color: UIColor(red: 0.30, green: 0.48, blue: 0.28, alpha: 0.66)
                )
            }
            // Soft duckweed flecks
            for i in 0..<14 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.24 + CGFloat(i) * 0.048), y: h * (0.50 + CGFloat(i % 3) * 0.04)),
                    rx: w * 0.012,
                    ry: h * 0.008,
                    color: UIColor(red: 0.40, green: 0.58, blue: 0.32, alpha: 0.40)
                )
            }
            // Near bank mud rim + soft moss
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.78), rx: w * 0.44, ry: h * 0.10, color: UIColor(red: 0.48, green: 0.40, blue: 0.28, alpha: 0.46))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.74), rx: w * 0.11, ry: h * 0.045, color: UIColor(red: 0.36, green: 0.50, blue: 0.30, alpha: 0.36))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.76), rx: w * 0.09, ry: h * 0.035, color: UIColor(red: 0.34, green: 0.48, blue: 0.28, alpha: 0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.80), rx: w * 0.08, ry: h * 0.03, color: UIColor(red: 0.38, green: 0.52, blue: 0.30, alpha: 0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.82), rx: w * 0.06, ry: h * 0.025, color: UIColor(red: 0.42, green: 0.54, blue: 0.32, alpha: 0.18))
        }
    }

    static func barn(size: CGSize = CGSize(width: 480, height: 350)) -> SKTexture {
        texture(key: "painterly-barn-v14", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Cool contact shadow
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.94), rx: w * 0.54, ry: h * 0.065, color: UIColor(red: 0.08, green: 0.16, blue: 0.14, alpha: 0.50))
            // Horse Tales terracotta (warmer, less cartoon-red)
            let wall = UIColor(red: 0.67, green: 0.35, blue: 0.26, alpha: 1)
            let wallShade = UIColor(red: 0.46, green: 0.22, blue: 0.18, alpha: 1)
            let wallLight = UIColor(red: 0.80, green: 0.48, blue: 0.34, alpha: 1)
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
            for i in 0..<18 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.09 + CGFloat(i) * 0.037), y: h * 0.56),
                    rx: w * 0.011,
                    ry: h * 0.22,
                    color: UIColor.black.withAlphaComponent(0.038 + CGFloat(i % 3) * 0.012)
                )
            }
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.08, y: h * 0.32), to: CGPoint(x: w * 0.08, y: h * 0.82), width: w * 0.018, color: timber.withAlphaComponent(0.55))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.72, y: h * 0.32), to: CGPoint(x: w * 0.72, y: h * 0.82), width: w * 0.018, color: timber.withAlphaComponent(0.55))
            // Soft mid timber post
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.34), to: CGPoint(x: w * 0.40, y: h * 0.50), width: w * 0.012, color: timber.withAlphaComponent(0.35))
            // Warm sun wash left / cool shade right
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.42), rx: w * 0.24, ry: h * 0.18, color: UIColor(red: 1.0, green: 0.94, blue: 0.82, alpha: 0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.60, y: h * 0.58), rx: w * 0.18, ry: h * 0.20, color: wallShade.withAlphaComponent(0.26))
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
            // Soft cupola window
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.08), rx: w * 0.025, ry: h * 0.02, color: UIColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 0.70))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.00), to: CGPoint(x: w * 0.40, y: h * -0.04), width: 2.0, color: timber)
            // Soft weathervane arrow
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.36, y: h * -0.03), to: CGPoint(x: w * 0.44, y: h * -0.03), width: 1.8, color: UIColor(red: 0.55, green: 0.48, blue: 0.32, alpha: 0.85))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.44, y: h * -0.03), rx: w * 0.018, ry: h * 0.012, color: UIColor(red: 0.60, green: 0.50, blue: 0.32, alpha: 0.90))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * -0.045), rx: w * 0.012, ry: h * 0.01, color: UIColor(red: 0.55, green: 0.45, blue: 0.30, alpha: 0.80))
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
            // Hay loft opening (dark recess + warm straw + spill glow)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.26), rx: w * 0.09, ry: h * 0.06, color: UIColor(red: 0.16, green: 0.12, blue: 0.10, alpha: 0.88))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.28), rx: w * 0.06, ry: h * 0.03, color: UIColor(red: 0.85, green: 0.70, blue: 0.38, alpha: 0.62))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.24), rx: w * 0.028, ry: h * 0.018, color: UIColor.white.withAlphaComponent(0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.34), rx: w * 0.10, ry: h * 0.04, color: UIColor(red: 1.0, green: 0.88, blue: 0.55, alpha: 0.14)) // loft spill
            // Soft warm glow from open door crack
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.41, y: h * 0.66), rx: w * 0.04, ry: h * 0.14, color: UIColor(red: 1.0, green: 0.86, blue: 0.55, alpha: 0.18))
            // Side window on shed
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.82, y: h * 0.62), rx: w * 0.045, ry: h * 0.038, color: UIColor(red: 0.50, green: 0.68, blue: 0.82, alpha: 0.82))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.805, y: h * 0.605), rx: w * 0.014, ry: h * 0.012, color: UIColor.white.withAlphaComponent(0.42))
            // Soft stall door hints along lower wall (Horse Tales aisle read)
            for i in 0..<3 {
                let sx = 0.12 + CGFloat(i) * 0.14
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * sx, y: h * 0.72),
                    rx: w * 0.048,
                    ry: h * 0.065,
                    color: UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.38)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * sx, y: h * 0.67),
                    rx: w * 0.032,
                    ry: h * 0.028,
                    color: UIColor(red: 0.55, green: 0.72, blue: 0.82, alpha: 0.28)
                )
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (sx - 0.03), y: h * 0.78),
                    to: CGPoint(x: w * (sx + 0.03), y: h * 0.78),
                    width: 2.0,
                    color: timber.withAlphaComponent(0.4)
                )
            }
            // Hay bale stack by lean-to (stacked read)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.88, y: h * 0.82), rx: w * 0.065, ry: h * 0.035, color: UIColor(red: 0.78, green: 0.64, blue: 0.34, alpha: 0.88))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.86, y: h * 0.77), rx: w * 0.06, ry: h * 0.032, color: UIColor(red: 0.72, green: 0.58, blue: 0.30, alpha: 0.85))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.90, y: h * 0.74), rx: w * 0.05, ry: h * 0.028, color: UIColor(red: 0.80, green: 0.66, blue: 0.36, alpha: 0.75))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.90, y: h * 0.78), rx: w * 0.02, ry: h * 0.015, color: UIColor.white.withAlphaComponent(0.20))
            // Soft ivy / moss near foundation
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.82), rx: w * 0.09, ry: h * 0.035, color: UIColor(red: 0.32, green: 0.48, blue: 0.28, alpha: 0.46))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.64, y: h * 0.82), rx: w * 0.07, ry: h * 0.028, color: UIColor(red: 0.36, green: 0.52, blue: 0.30, alpha: 0.42))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.10, y: h * 0.78), rx: w * 0.04, ry: h * 0.04, color: UIColor(red: 0.30, green: 0.46, blue: 0.26, alpha: 0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.83), rx: w * 0.05, ry: h * 0.022, color: UIColor(red: 0.34, green: 0.50, blue: 0.28, alpha: 0.28))
            // Soft ladder to loft
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.58, y: h * 0.78), to: CGPoint(x: w * 0.52, y: h * 0.34), width: 2.2, color: timber.withAlphaComponent(0.48))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.62, y: h * 0.78), to: CGPoint(x: w * 0.56, y: h * 0.34), width: 2.2, color: timber.withAlphaComponent(0.48))
            for i in 0..<7 {
                let t = CGFloat(i) / 7
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * (0.58 - t * 0.06), y: h * (0.72 - t * 0.36)),
                    to: CGPoint(x: w * (0.62 - t * 0.06), y: h * (0.72 - t * 0.36)),
                    width: 1.8,
                    color: timber.withAlphaComponent(0.44)
                )
            }
            // Soft gutter drip line + downspout
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.08, y: h * 0.38), to: CGPoint(x: w * 0.72, y: h * 0.38), width: 1.65, color: UIColor(red: 0.35, green: 0.28, blue: 0.22, alpha: 0.38))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.72, y: h * 0.38), to: CGPoint(x: w * 0.74, y: h * 0.82), width: 2.0, color: UIColor(red: 0.40, green: 0.35, blue: 0.28, alpha: 0.42))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.40), rx: w * 0.015, ry: h * 0.012, color: UIColor(red: 0.45, green: 0.40, blue: 0.32, alpha: 0.45))
            // Soft roof ridge vent
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.08), rx: w * 0.04, ry: h * 0.012, color: UIColor(red: 0.35, green: 0.25, blue: 0.18, alpha: 0.45))
        }
    }

    static func house(size: CGSize = CGSize(width: 320, height: 248)) -> SKTexture {
        texture(key: "painterly-house-v13", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.93), rx: w * 0.50, ry: h * 0.065, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.42))
            let cream = UIColor(red: 0.95, green: 0.89, blue: 0.77, alpha: 1)
            let creamShade = UIColor(red: 0.72, green: 0.64, blue: 0.52, alpha: 1)
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.12, y: h * 0.32, width: w * 0.76, height: h * 0.48),
                base: cream, highlight: UIColor.white, shade: creamShade
            )
            for i in 0..<10 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.5, y: h * (0.36 + CGFloat(i) * 0.05)),
                    rx: w * 0.34,
                    ry: h * 0.01,
                    color: creamShade.withAlphaComponent(0.16)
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
            // Soft chimney smoke trail
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.02), rx: w * 0.05, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.26))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.76, y: h * -0.01), rx: w * 0.06, ry: h * 0.035, color: UIColor.white.withAlphaComponent(0.16))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.80, y: h * -0.03), rx: w * 0.05, ry: h * 0.025, color: UIColor.white.withAlphaComponent(0.10))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.84, y: h * -0.04), rx: w * 0.04, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.06))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.48), to: CGPoint(x: w * 0.5, y: h * 0.76), width: w * 0.14, color: UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.26, y: h * 0.52), rx: w * 0.085, ry: h * 0.07, color: UIColor(red: 0.52, green: 0.70, blue: 0.84, alpha: 0.92))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.52), rx: w * 0.085, ry: h * 0.07, color: UIColor(red: 0.52, green: 0.70, blue: 0.84, alpha: 0.92))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.49), rx: w * 0.025, ry: h * 0.02, color: UIColor.white.withAlphaComponent(0.50))
            // Soft window muntins
            for wx in [0.26, 0.74] as [CGFloat] {
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * wx, y: h * 0.47), to: CGPoint(x: w * wx, y: h * 0.57), width: 1.4, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.48))
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (wx - 0.04), y: h * 0.52), to: CGPoint(x: w * (wx + 0.04), y: h * 0.52), width: 1.4, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.48))
                // Soft sill shadow
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * wx, y: h * 0.58), rx: w * 0.05, ry: h * 0.01, color: UIColor(red: 0.40, green: 0.30, blue: 0.20, alpha: 0.25))
            }
            // Soft dormer window under roof
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.30), rx: w * 0.04, ry: h * 0.03, color: UIColor(red: 0.52, green: 0.70, blue: 0.84, alpha: 0.78))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.37, y: h * 0.29), rx: w * 0.012, ry: h * 0.01, color: UIColor.white.withAlphaComponent(0.42))
            // Soft roof shingle bands
            for i in 0..<4 {
                let y = 0.12 + CGFloat(i) * 0.05
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.18, y: h * y), to: CGPoint(x: w * 0.82, y: h * y), width: 1.2, color: UIColor(red: 0.22, green: 0.28, blue: 0.30, alpha: 0.18))
            }
            // Window flower boxes
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.26, y: h * 0.60), rx: w * 0.08, ry: h * 0.02, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.60), rx: w * 0.08, ry: h * 0.02, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.58), rx: w * 0.025, ry: h * 0.02, color: UIColor(red: 0.85, green: 0.55, blue: 0.40, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.76, y: h * 0.58), rx: w * 0.025, ry: h * 0.02, color: UIColor(red: 0.55, green: 0.72, blue: 0.40, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.57), rx: w * 0.02, ry: h * 0.015, color: UIColor(red: 0.92, green: 0.72, blue: 0.48, alpha: 0.45))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.57), rx: w * 0.02, ry: h * 0.015, color: UIColor(red: 0.88, green: 0.50, blue: 0.42, alpha: 0.42))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.30, y: h * 0.36), rx: w * 0.14, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.14))
            // Soft side garden hedge + blooms
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.08, y: h * 0.78), rx: w * 0.09, ry: h * 0.055, color: UIColor(red: 0.34, green: 0.52, blue: 0.30, alpha: 0.60))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.92, y: h * 0.78), rx: w * 0.09, ry: h * 0.055, color: UIColor(red: 0.38, green: 0.54, blue: 0.32, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.06, y: h * 0.74), rx: w * 0.02, ry: h * 0.018, color: UIColor(red: 0.88, green: 0.55, blue: 0.40, alpha: 0.5))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.94, y: h * 0.74), rx: w * 0.02, ry: h * 0.018, color: UIColor(red: 0.90, green: 0.72, blue: 0.45, alpha: 0.5))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.10, y: h * 0.72), rx: w * 0.015, ry: h * 0.012, color: UIColor(red: 0.95, green: 0.90, blue: 0.70, alpha: 0.40))
            // Soft door knob + sidelight
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.62), rx: w * 0.012, ry: h * 0.012, color: UIColor(red: 0.72, green: 0.58, blue: 0.28, alpha: 0.75))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.55), rx: w * 0.035, ry: h * 0.04, color: UIColor(red: 0.55, green: 0.70, blue: 0.82, alpha: 0.38))
            // Soft porch rail + balusters
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.18, y: h * 0.68), to: CGPoint(x: w * 0.82, y: h * 0.68), width: 2.0, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.58))
            for i in 0..<6 {
                let px = 0.22 + CGFloat(i) * 0.10
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * px, y: h * 0.68), to: CGPoint(x: w * px, y: h * 0.76), width: 1.5, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.42))
            }
            // Soft porch step lip
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.20, y: h * 0.82), to: CGPoint(x: w * 0.80, y: h * 0.82), width: 2.2, color: UIColor(red: 0.55, green: 0.45, blue: 0.32, alpha: 0.40))
            // Warm interior door glow
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.62), rx: w * 0.04, ry: h * 0.08, color: UIColor(red: 1.0, green: 0.88, blue: 0.60, alpha: 0.20))
        }
    }

    static func shopFront(seed: String, size: CGSize = CGSize(width: 180, height: 140)) -> SKTexture {
        texture(key: "painterly-shop-v12-\(seed)", size: size) { cg, sz in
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
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.93), rx: w * 0.50, ry: h * 0.072, color: UIColor(red: 0.12, green: 0.20, blue: 0.16, alpha: 0.40))
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.84, height: h * 0.56),
                base: wall, highlight: UIColor.white, shade: wallShade
            )
            // Soft clapboard
            for i in 0..<10 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.5, y: h * (0.34 + CGFloat(i) * 0.055)),
                    rx: w * 0.36,
                    ry: h * 0.01,
                    color: wallShade.withAlphaComponent(0.16)
                )
            }
            // Striped awning + posts
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.04, y: h * 0.34), to: CGPoint(x: w * 0.96, y: h * 0.34), width: h * 0.09, color: UIColor(red: 0.55, green: 0.28, blue: 0.24, alpha: 0.72))
            for i in 0..<10 {
                let x = 0.06 + CGFloat(i) * 0.095
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.30),
                    to: CGPoint(x: w * x, y: h * 0.38),
                    width: w * 0.036,
                    color: UIColor(red: 0.92, green: 0.86, blue: 0.72, alpha: 0.60)
                )
            }
            // Soft awning fringe
            for i in 0..<12 {
                let x = 0.08 + CGFloat(i) * 0.075
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * x, y: h * 0.38), to: CGPoint(x: w * x, y: h * 0.43), width: 1.35, color: UIColor(red: 0.55, green: 0.28, blue: 0.24, alpha: 0.44))
            }
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.12, y: h * 0.38), to: CGPoint(x: w * 0.12, y: h * 0.78), width: 2.0, color: UIColor(red: 0.42, green: 0.30, blue: 0.20, alpha: 0.48))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.88, y: h * 0.38), to: CGPoint(x: w * 0.88, y: h * 0.78), width: 2.0, color: UIColor(red: 0.42, green: 0.30, blue: 0.20, alpha: 0.48))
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
            // Soft window muntins
            for wx in [0.24, 0.76] as [CGFloat] {
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * wx, y: h * 0.48), to: CGPoint(x: w * wx, y: h * 0.60), width: 1.3, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.40))
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * (wx - 0.05), y: h * 0.54), to: CGPoint(x: w * (wx + 0.05), y: h * 0.54), width: 1.3, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.40))
            }
            // Window flower boxes + blooms
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.24, y: h * 0.64), rx: w * 0.10, ry: h * 0.022, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.68))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.76, y: h * 0.64), rx: w * 0.10, ry: h * 0.022, color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.68))
            for (bx, col) in [
                (0.20, UIColor(red: 0.85, green: 0.55, blue: 0.40, alpha: 0.55)),
                (0.26, UIColor(red: 0.92, green: 0.72, blue: 0.48, alpha: 0.5)),
                (0.74, UIColor(red: 0.55, green: 0.72, blue: 0.40, alpha: 0.5)),
                (0.80, UIColor(red: 0.82, green: 0.48, blue: 0.55, alpha: 0.45))
            ] as [(CGFloat, UIColor)] {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * bx, y: h * 0.61), rx: w * 0.022, ry: h * 0.018, color: col)
            }
            // Soft porch step
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.28, y: h * 0.82), to: CGPoint(x: w * 0.72, y: h * 0.82), width: h * 0.04, color: UIColor(red: 0.55, green: 0.45, blue: 0.32, alpha: 0.58))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.32, y: h * 0.86), to: CGPoint(x: w * 0.68, y: h * 0.86), width: h * 0.025, color: UIColor(red: 0.48, green: 0.38, blue: 0.28, alpha: 0.40))
            // Warm interior door glow
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.62), rx: w * 0.06, ry: h * 0.10, color: UIColor(red: 1.0, green: 0.88, blue: 0.55, alpha: 0.18))
            // Soft door knob
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.64), rx: w * 0.012, ry: h * 0.012, color: UIColor(red: 0.72, green: 0.58, blue: 0.28, alpha: 0.65))
            // Hanging sign + chain
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.22), to: CGPoint(x: w * 0.5, y: h * 0.28), width: 1.6, color: UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 0.7))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.30), rx: w * 0.13, ry: h * 0.055, color: UIColor(red: 0.92, green: 0.88, blue: 0.78, alpha: 0.92))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.30), rx: w * 0.08, ry: h * 0.02, color: wallShade.withAlphaComponent(0.35))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.28), rx: w * 0.03, ry: h * 0.015, color: UIColor.white.withAlphaComponent(0.22))
            // Soft sidewalk planter
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.82), rx: w * 0.06, ry: h * 0.04, color: UIColor(red: 0.45, green: 0.32, blue: 0.22, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.78), rx: w * 0.04, ry: h * 0.03, color: UIColor(red: 0.36, green: 0.52, blue: 0.30, alpha: 0.50))
        }
    }

    /// Sandy beach crescent with wet-sand rim.
    static func beachShore(size: CGSize = CGSize(width: 360, height: 140)) -> SKTexture {
        texture(key: "painterly-beach-v6", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.70), rx: w * 0.50, ry: h * 0.36, color: UIColor(red: 0.91, green: 0.83, blue: 0.62, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.45, y: h * 0.58), rx: w * 0.34, ry: h * 0.22, color: UIColor(red: 0.94, green: 0.88, blue: 0.72, alpha: 0.78))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.52), rx: w * 0.20, ry: h * 0.11, color: UIColor(red: 0.96, green: 0.90, blue: 0.76, alpha: 0.46))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.62), rx: w * 0.14, ry: h * 0.08, color: UIColor(red: 0.88, green: 0.78, blue: 0.58, alpha: 0.30))
            // Wet sand band near water
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.82), rx: w * 0.48, ry: h * 0.12, color: UIColor(red: 0.70, green: 0.62, blue: 0.46, alpha: 0.66))
            // Soft foam scallops
            for i in 0..<14 {
                let fx = 0.06 + CGFloat(i) * 0.068
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * fx, y: h * 0.88), rx: w * 0.07, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.36))
            }
            // Soft shell hints
            for i in 0..<18 {
                let sx = 0.08 + CGFloat(i) * 0.052
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * sx, y: h * (0.46 + CGFloat(i % 3) * 0.07)),
                    rx: w * 0.018,
                    ry: h * 0.014,
                    color: UIColor(red: 0.95, green: 0.90, blue: 0.82, alpha: 0.66)
                )
            }
            // Soft driftwood stick + dune grass tuft
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.68, y: h * 0.60), to: CGPoint(x: w * 0.82, y: h * 0.56), width: 2.2, color: UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 0.60))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.72, y: h * 0.62), to: CGPoint(x: w * 0.86, y: h * 0.58), width: 1.6, color: UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 0.44))
            for i in 0..<10 {
                let gx = 0.14 + CGFloat(i) * 0.045
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * gx, y: h * 0.48), to: CGPoint(x: w * (gx + 0.01), y: h * 0.32), width: 1.5, color: UIColor(red: 0.42, green: 0.55, blue: 0.32, alpha: 0.52))
            }
            // Soft seaweed strand
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.40, y: h * 0.78), to: CGPoint(x: w * 0.52, y: h * 0.74), width: 2.0, color: UIColor(red: 0.32, green: 0.42, blue: 0.28, alpha: 0.40))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.55, y: h * 0.80), to: CGPoint(x: w * 0.64, y: h * 0.76), width: 1.6, color: UIColor(red: 0.30, green: 0.40, blue: 0.26, alpha: 0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.35, y: h * 0.48), rx: w * 0.16, ry: h * 0.06, color: UIColor.white.withAlphaComponent(0.16))
        }
    }

    /// Soft surf strip with foam crests.
    static func surfStrip(size: CGSize = CGSize(width: 360, height: 70)) -> SKTexture {
        texture(key: "painterly-surf-v6", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let deep = UIColor(red: 0.24, green: 0.50, blue: 0.70, alpha: 0.95)
            let mid = UIColor(red: 0.40, green: 0.68, blue: 0.80, alpha: 0.88)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.55), rx: w * 0.48, ry: h * 0.40, color: deep)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.45, y: h * 0.45), rx: w * 0.34, ry: h * 0.26, color: mid)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.60, y: h * 0.58), rx: w * 0.22, ry: h * 0.16, color: UIColor(red: 0.34, green: 0.60, blue: 0.72, alpha: 0.50))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.62), rx: w * 0.16, ry: h * 0.12, color: UIColor(red: 0.28, green: 0.54, blue: 0.68, alpha: 0.32))
            // Foam crests
            for i in 0..<20 {
                let fx = 0.04 + CGFloat(i) * 0.048
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * fx, y: h * (0.26 + CGFloat(i % 2) * 0.04)),
                    rx: w * 0.07,
                    ry: h * 0.12,
                    color: UIColor.white.withAlphaComponent(0.54 - CGFloat(i % 3) * 0.08)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.20), rx: w * 0.44, ry: h * 0.10, color: UIColor.white.withAlphaComponent(0.38))
            // Soft spray mist
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.35, y: h * 0.14), rx: w * 0.20, ry: h * 0.09, color: UIColor.white.withAlphaComponent(0.18))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.65, y: h * 0.12), rx: w * 0.14, ry: h * 0.06, color: UIColor.white.withAlphaComponent(0.14))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.08), rx: w * 0.18, ry: h * 0.05, color: UIColor.white.withAlphaComponent(0.10))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.18), rx: w * 0.08, ry: h * 0.05, color: UIColor.white.withAlphaComponent(0.10))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.78, y: h * 0.16), rx: w * 0.07, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.08))
        }
    }

    /// Stone ranch well with soft water glint.
    static func well(size: CGSize = CGSize(width: 96, height: 110)) -> SKTexture {
        texture(key: "painterly-well-v6", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.90), rx: w * 0.48, ry: h * 0.12, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.40))
            // Stone cylinder
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.18, y: h * 0.38, width: w * 0.64, height: h * 0.48),
                base: UIColor(red: 0.64, green: 0.60, blue: 0.54, alpha: 1),
                highlight: UIColor.white,
                shade: UIColor(red: 0.40, green: 0.36, blue: 0.32, alpha: 1)
            )
            for i in 0..<16 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.20 + CGFloat(i) * 0.045), y: h * (0.44 + CGFloat(i % 4) * 0.09)),
                    rx: w * 0.055,
                    ry: h * 0.040,
                    color: UIColor(red: 0.48, green: 0.44, blue: 0.40, alpha: 0.52)
                )
            }
            // Mortar ring highlight + coping lip
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.42), rx: w * 0.30, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.20))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.40), rx: w * 0.34, ry: h * 0.025, color: UIColor(red: 0.58, green: 0.54, blue: 0.48, alpha: 0.48))
            // Soft ivy on stones
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.70), rx: w * 0.10, ry: h * 0.08, color: UIColor(red: 0.34, green: 0.50, blue: 0.30, alpha: 0.48))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.68), rx: w * 0.08, ry: h * 0.06, color: UIColor(red: 0.36, green: 0.52, blue: 0.32, alpha: 0.38))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.78), rx: w * 0.06, ry: h * 0.04, color: UIColor(red: 0.32, green: 0.48, blue: 0.28, alpha: 0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.74), rx: w * 0.035, ry: h * 0.03, color: UIColor(red: 0.70, green: 0.45, blue: 0.40, alpha: 0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.72), rx: w * 0.045, ry: h * 0.035, color: UIColor(red: 0.34, green: 0.50, blue: 0.30, alpha: 0.28))
            // Dark water disk + dual glints
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.48), rx: w * 0.22, ry: h * 0.10, color: UIColor(red: 0.20, green: 0.40, blue: 0.52, alpha: 0.90))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.46), rx: w * 0.10, ry: h * 0.04, color: UIColor.white.withAlphaComponent(0.36))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.52, y: h * 0.50), rx: w * 0.04, ry: h * 0.015, color: UIColor.white.withAlphaComponent(0.20))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.47), rx: w * 0.02, ry: h * 0.01, color: UIColor(red: 0.70, green: 0.88, blue: 0.95, alpha: 0.30))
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
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.12), rx: w * 0.10, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.20))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.30, y: h * 0.14), to: CGPoint(x: w * 0.70, y: h * 0.14), width: 1.2, color: UIColor(red: 0.28, green: 0.20, blue: 0.14, alpha: 0.35))
            // Soft hanging bucket + rim highlight + water drip
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.18), to: CGPoint(x: w * 0.5, y: h * 0.32), width: 1.6, color: UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 0.72))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.34), rx: w * 0.07, ry: h * 0.05, color: UIColor(red: 0.55, green: 0.36, blue: 0.24, alpha: 0.90))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.32), rx: w * 0.025, ry: h * 0.015, color: UIColor.white.withAlphaComponent(0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.52, y: h * 0.38), rx: w * 0.012, ry: h * 0.018, color: UIColor(red: 0.45, green: 0.65, blue: 0.78, alpha: 0.40))
            // Soft winch crank hint
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.74, y: h * 0.28), rx: w * 0.032, ry: h * 0.022, color: UIColor(red: 0.40, green: 0.30, blue: 0.18, alpha: 0.60))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.74, y: h * 0.28), to: CGPoint(x: w * 0.80, y: h * 0.24), width: 1.4, color: UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 0.50))
            // Soft ivy on stone
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.62), rx: w * 0.06, ry: h * 0.08, color: UIColor(red: 0.34, green: 0.50, blue: 0.28, alpha: 0.45))
        }
    }

    /// Horse trailer landmark (Mark’s / travel unlock visual).
    static func trailer(size: CGSize = CGSize(width: 200, height: 110)) -> SKTexture {
        texture(key: "painterly-trailer-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.92), rx: w * 0.54, ry: h * 0.12, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.42))
            let shell = UIColor(red: 0.82, green: 0.78, blue: 0.68, alpha: 1)
            let shellShade = UIColor(red: 0.54, green: 0.49, blue: 0.41, alpha: 1)
            // Box body
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.08, y: h * 0.28, width: w * 0.72, height: h * 0.52),
                base: shell, highlight: UIColor.white, shade: shellShade
            )
            // Soft panel seams + rivet dots
            for x in [0.22, 0.38, 0.54, 0.70] as [CGFloat] {
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * x, y: h * 0.34), to: CGPoint(x: w * x, y: h * 0.74), width: 1.35, color: shellShade.withAlphaComponent(0.28))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * x, y: h * 0.40), rx: w * 0.01, ry: h * 0.012, color: shellShade.withAlphaComponent(0.44))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * x, y: h * 0.54), rx: w * 0.008, ry: h * 0.01, color: shellShade.withAlphaComponent(0.34))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * x, y: h * 0.68), rx: w * 0.01, ry: h * 0.012, color: shellShade.withAlphaComponent(0.44))
            }
            // Soft roof line + roof vents
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.06, y: h * 0.30), to: CGPoint(x: w * 0.82, y: h * 0.30), width: h * 0.08, color: shellShade.withAlphaComponent(0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.26), rx: w * 0.04, ry: h * 0.02, color: shellShade.withAlphaComponent(0.45))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.56, y: h * 0.26), rx: w * 0.04, ry: h * 0.02, color: shellShade.withAlphaComponent(0.45))
            // Soft clearance lights on roof
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.28), rx: w * 0.015, ry: h * 0.012, color: UIColor(red: 0.85, green: 0.55, blue: 0.20, alpha: 0.72))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.27), rx: w * 0.012, ry: h * 0.01, color: UIColor(red: 0.90, green: 0.85, blue: 0.55, alpha: 0.50))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.28), rx: w * 0.015, ry: h * 0.012, color: UIColor(red: 0.85, green: 0.30, blue: 0.22, alpha: 0.68))
            // Rear ramp / door
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.52), rx: w * 0.06, ry: h * 0.20, color: shellShade.withAlphaComponent(0.48))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.12, y: h * 0.36), to: CGPoint(x: w * 0.12, y: h * 0.72), width: 2.0, color: UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.14, y: h * 0.58), rx: w * 0.015, ry: h * 0.02, color: UIColor(red: 0.70, green: 0.58, blue: 0.30, alpha: 0.55))
            // Soft warm stall glow through ramp crack
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.16, y: h * 0.52), rx: w * 0.03, ry: h * 0.12, color: UIColor(red: 1.0, green: 0.88, blue: 0.55, alpha: 0.16))
            // Side window + frame + muntin
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.46), rx: w * 0.14, ry: h * 0.10, color: UIColor(red: 0.45, green: 0.62, blue: 0.78, alpha: 0.80))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.44, y: h * 0.43), rx: w * 0.04, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.40))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.48, y: h * 0.38), to: CGPoint(x: w * 0.48, y: h * 0.54), width: 1.5, color: shellShade.withAlphaComponent(0.38))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.38, y: h * 0.46), to: CGPoint(x: w * 0.58, y: h * 0.46), width: 1.3, color: shellShade.withAlphaComponent(0.32))
            // Hitch tongue + coupler + safety chain hint
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.78, y: h * 0.62), to: CGPoint(x: w * 0.96, y: h * 0.62), width: h * 0.07, color: UIColor(red: 0.40, green: 0.36, blue: 0.32, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.96, y: h * 0.62), rx: w * 0.025, ry: h * 0.04, color: UIColor(red: 0.30, green: 0.28, blue: 0.26, alpha: 0.9))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.86, y: h * 0.66), to: CGPoint(x: w * 0.94, y: h * 0.70), width: 1.4, color: UIColor(red: 0.35, green: 0.32, blue: 0.28, alpha: 0.55))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.84, y: h * 0.68), to: CGPoint(x: w * 0.92, y: h * 0.74), width: 1.2, color: UIColor(red: 0.35, green: 0.32, blue: 0.28, alpha: 0.40))
            // Wheels + fender arches
            for wx in [0.28, 0.58] as [CGFloat] {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * wx, y: h * 0.70), rx: w * 0.10, ry: h * 0.06, color: shellShade.withAlphaComponent(0.42))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * wx, y: h * 0.82), rx: w * 0.085, ry: h * 0.125, color: UIColor(white: 0.12, alpha: 1))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * wx, y: h * 0.80), rx: w * 0.03, ry: h * 0.04, color: UIColor(white: 0.55, alpha: 0.72))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * wx, y: h * 0.78), rx: w * 0.012, ry: h * 0.015, color: UIColor(white: 0.75, alpha: 0.35)) // hub glint
            }
            // Soft stripe + badge
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.18, y: h * 0.58), to: CGPoint(x: w * 0.74, y: h * 0.58), width: h * 0.04, color: UIColor(red: 0.55, green: 0.32, blue: 0.24, alpha: 0.50))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.68, y: h * 0.42), rx: w * 0.04, ry: h * 0.035, color: UIColor(red: 0.55, green: 0.32, blue: 0.24, alpha: 0.52))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.67, y: h * 0.41), rx: w * 0.015, ry: h * 0.012, color: UIColor.white.withAlphaComponent(0.28))
        }
    }

    /// Soft push-mower silhouette for lawn hub.
    static func mower(size: CGSize = CGSize(width: 80, height: 48)) -> SKTexture {
        texture(key: "painterly-mower-v5", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.88), rx: w * 0.46, ry: h * 0.13, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.38))
            // Deck
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.62), rx: w * 0.38, ry: h * 0.24, color: UIColor(red: 0.28, green: 0.52, blue: 0.36, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.55), rx: w * 0.16, ry: h * 0.10, color: UIColor.white.withAlphaComponent(0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.68), rx: w * 0.18, ry: h * 0.08, color: UIColor(red: 0.18, green: 0.34, blue: 0.24, alpha: 0.40))
            // Soft deck seam + bolt rivets
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.22, y: h * 0.62), to: CGPoint(x: w * 0.72, y: h * 0.62), width: 1.5, color: UIColor(red: 0.16, green: 0.30, blue: 0.22, alpha: 0.42))
            for i in 0..<6 {
                let x = 0.26 + CGFloat(i) * 0.09
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * x, y: h * 0.60), rx: w * 0.012, ry: h * 0.015, color: UIColor(red: 0.20, green: 0.28, blue: 0.22, alpha: 0.48))
            }
            // Engine hump + cooling ridges
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.48), rx: w * 0.12, ry: h * 0.10, color: UIColor(red: 0.22, green: 0.24, blue: 0.24, alpha: 0.88))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.45), rx: w * 0.04, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.26))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.50), to: CGPoint(x: w * 0.54, y: h * 0.50), width: 1.1, color: UIColor.black.withAlphaComponent(0.22))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.46), to: CGPoint(x: w * 0.54, y: h * 0.46), width: 1.0, color: UIColor.black.withAlphaComponent(0.18))
            // Soft pull cord knob + cord loop
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.42), rx: w * 0.025, ry: h * 0.03, color: UIColor(red: 0.75, green: 0.30, blue: 0.22, alpha: 0.75))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.56, y: h * 0.42), to: CGPoint(x: w * 0.52, y: h * 0.48), width: 1.2, color: UIColor(red: 0.55, green: 0.55, blue: 0.52, alpha: 0.50))
            // Wheels + hub bolts
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.72), rx: w * 0.10, ry: h * 0.14, color: UIColor(red: 0.18, green: 0.18, blue: 0.18, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.72), rx: w * 0.10, ry: h * 0.14, color: UIColor(red: 0.18, green: 0.18, blue: 0.18, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.70), rx: w * 0.035, ry: h * 0.05, color: UIColor(red: 0.70, green: 0.70, blue: 0.72, alpha: 0.78))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.70), rx: w * 0.035, ry: h * 0.05, color: UIColor(red: 0.70, green: 0.70, blue: 0.72, alpha: 0.78))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.22, y: h * 0.70), rx: w * 0.012, ry: h * 0.016, color: UIColor(red: 0.35, green: 0.35, blue: 0.36, alpha: 0.65))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.70), rx: w * 0.012, ry: h * 0.016, color: UIColor(red: 0.35, green: 0.35, blue: 0.36, alpha: 0.65))
            // Soft grass clippings under deck
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.78), rx: w * 0.18, ry: h * 0.055, color: UIColor(red: 0.42, green: 0.58, blue: 0.30, alpha: 0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.82), rx: w * 0.06, ry: h * 0.03, color: UIColor(red: 0.48, green: 0.62, blue: 0.32, alpha: 0.22))
            // Handle
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.55, y: h * 0.55), to: CGPoint(x: w * 0.78, y: h * 0.18), width: 3.3, color: UIColor(red: 0.35, green: 0.35, blue: 0.36, alpha: 1))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.70, y: h * 0.16), to: CGPoint(x: w * 0.88, y: h * 0.22), width: 3.1, color: UIColor(red: 0.35, green: 0.35, blue: 0.36, alpha: 1))
            // Soft grip ends + highlight
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.88, y: h * 0.22), rx: w * 0.038, ry: h * 0.042, color: UIColor(red: 0.22, green: 0.22, blue: 0.24, alpha: 0.88))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.87, y: h * 0.20), rx: w * 0.012, ry: h * 0.014, color: UIColor.white.withAlphaComponent(0.20))
        }
    }

    /// Soft pasture fence rail (replaces flat Theme.fence softRect).
    static func fenceRail(size: CGSize = CGSize(width: 96, height: 20)) -> SKTexture {
        texture(key: "painterly-fence-rail-v6", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            let wood = UIColor(red: 0.66, green: 0.54, blue: 0.36, alpha: 1)
            let shade = UIColor(red: 0.40, green: 0.30, blue: 0.18, alpha: 1)
            // Soft ground contact shadow
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.92), rx: w * 0.50, ry: h * 0.15, color: UIColor(red: 0.10, green: 0.16, blue: 0.12, alpha: 0.34))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.55), rx: w * 0.48, ry: h * 0.38, color: wood)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.36), rx: w * 0.44, ry: h * 0.15, color: UIColor.white.withAlphaComponent(0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.72), rx: w * 0.44, ry: h * 0.14, color: shade.withAlphaComponent(0.46))
            // Soft grain streaks + knot
            for i in 0..<12 {
                let y = 0.24 + CGFloat(i) * 0.065
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * 0.08, y: h * y),
                    to: CGPoint(x: w * 0.92, y: h * (y + 0.018)),
                    width: 1.25,
                    color: shade.withAlphaComponent(0.30)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.38, y: h * 0.52), rx: w * 0.045, ry: h * 0.20, color: shade.withAlphaComponent(0.34))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.48), rx: w * 0.03, ry: h * 0.12, color: shade.withAlphaComponent(0.26))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.55), rx: w * 0.025, ry: h * 0.10, color: shade.withAlphaComponent(0.20))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.50), rx: w * 0.02, ry: h * 0.08, color: shade.withAlphaComponent(0.16))
            // End post nubs + nail dots + moss lick
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.06, y: h * 0.5), rx: w * 0.055, ry: h * 0.40, color: shade.withAlphaComponent(0.64))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.94, y: h * 0.5), rx: w * 0.055, ry: h * 0.40, color: shade.withAlphaComponent(0.64))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.08, y: h * 0.40), rx: w * 0.012, ry: h * 0.08, color: UIColor(red: 0.25, green: 0.20, blue: 0.14, alpha: 0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.92, y: h * 0.40), rx: w * 0.012, ry: h * 0.08, color: UIColor(red: 0.25, green: 0.20, blue: 0.14, alpha: 0.58))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.42), rx: w * 0.01, ry: h * 0.06, color: UIColor(red: 0.25, green: 0.20, blue: 0.14, alpha: 0.42))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.30, y: h * 0.38), rx: w * 0.008, ry: h * 0.05, color: UIColor(red: 0.25, green: 0.20, blue: 0.14, alpha: 0.34))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.70, y: h * 0.40), rx: w * 0.008, ry: h * 0.05, color: UIColor(red: 0.25, green: 0.20, blue: 0.14, alpha: 0.30))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.18, y: h * 0.78), rx: w * 0.06, ry: h * 0.08, color: UIColor(red: 0.34, green: 0.48, blue: 0.28, alpha: 0.32))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.78, y: h * 0.80), rx: w * 0.05, ry: h * 0.06, color: UIColor(red: 0.34, green: 0.48, blue: 0.28, alpha: 0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.82), rx: w * 0.04, ry: h * 0.04, color: UIColor(red: 0.36, green: 0.50, blue: 0.30, alpha: 0.18))
            // Soft weathered edge chip
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.28), rx: w * 0.04, ry: h * 0.05, color: UIColor(red: 0.55, green: 0.48, blue: 0.36, alpha: 0.28))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.25, y: h * 0.30), rx: w * 0.03, ry: h * 0.04, color: UIColor(red: 0.58, green: 0.50, blue: 0.38, alpha: 0.20))
        }
    }

    /// Soft meadow bush / flower clump prop.
    static func bush(seed: Int, size: CGSize = CGSize(width: 72, height: 48)) -> SKTexture {
        texture(key: "painterly-bush-v5-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.88), rx: w * 0.46, ry: h * 0.17, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.38))
            let greens: [UIColor] = [
                UIColor(red: 0.34, green: 0.52, blue: 0.30, alpha: 0.9),
                UIColor(red: 0.44, green: 0.58, blue: 0.32, alpha: 0.85),
                UIColor(red: 0.28, green: 0.46, blue: 0.28, alpha: 0.88),
                UIColor(red: 0.40, green: 0.56, blue: 0.34, alpha: 0.82),
                UIColor(red: 0.36, green: 0.50, blue: 0.28, alpha: 0.80),
                UIColor(red: 0.48, green: 0.60, blue: 0.34, alpha: 0.78)
            ]
            for i in 0..<14 {
                let ox = CGFloat((i * 19 + seed * 7) % 48) / 100 - 0.20
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.5 + ox), y: h * (0.36 + CGFloat(i % 3) * 0.09)),
                    rx: w * (0.30 - CGFloat(i % 3) * 0.032),
                    ry: h * (0.30 - CGFloat(i % 2) * 0.035),
                    color: greens[(i + seed) % greens.count]
                )
            }
            // Soft underside shade + sun rim
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.50, y: h * 0.62), rx: w * 0.28, ry: h * 0.10, color: UIColor(red: 0.18, green: 0.30, blue: 0.18, alpha: 0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.26), rx: w * 0.18, ry: h * 0.10, color: UIColor(red: 0.88, green: 0.90, blue: 0.50, alpha: 0.22))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.30), rx: w * 0.10, ry: h * 0.06, color: UIColor.white.withAlphaComponent(0.14))
            // Tiny flower dots + centers
            let blooms: [UIColor] = [
                UIColor(red: 0.90, green: 0.70, blue: 0.50, alpha: 0.74),
                UIColor(red: 0.85, green: 0.50, blue: 0.45, alpha: 0.64),
                UIColor(red: 0.95, green: 0.92, blue: 0.80, alpha: 0.70),
                UIColor(red: 0.78, green: 0.55, blue: 0.78, alpha: 0.48)
            ]
            for i in 0..<12 {
                let cx = w * (0.22 + CGFloat((i * 17 + seed) % 54) / 100)
                let cy = h * (0.26 + CGFloat(i % 3) * 0.1)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: cx, y: cy), rx: w * 0.04, ry: h * 0.05, color: blooms[(i + seed) % blooms.count])
                PainterlyBrush.softBlob(cg, center: CGPoint(x: cx, y: cy), rx: w * 0.012, ry: h * 0.015, color: UIColor(red: 0.92, green: 0.78, blue: 0.30, alpha: 0.58))
            }
        }
    }

    static func tree(seed: Int, size: CGSize = CGSize(width: 170, height: 210)) -> SKTexture {
        texture(key: "painterly-tree-v13-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.94), rx: w * 0.42, ry: h * 0.062, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.42))
            // Trunk with bark shade + highlight + root flare
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.90), to: CGPoint(x: w * 0.5, y: h * 0.38), width: w * 0.13, color: UIColor(red: 0.40, green: 0.28, blue: 0.16, alpha: 1))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.46, y: h * 0.90), rx: w * 0.06, ry: h * 0.03, color: UIColor(red: 0.36, green: 0.24, blue: 0.14, alpha: 0.57))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.54, y: h * 0.90), rx: w * 0.05, ry: h * 0.025, color: UIColor(red: 0.36, green: 0.24, blue: 0.14, alpha: 0.47))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.48, y: h * 0.78), to: CGPoint(x: w * 0.45, y: h * 0.46), width: w * 0.045, color: UIColor(red: 0.28, green: 0.18, blue: 0.10, alpha: 0.54))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.52, y: h * 0.82), to: CGPoint(x: w * 0.54, y: h * 0.50), width: w * 0.025, color: UIColor(red: 0.58, green: 0.45, blue: 0.28, alpha: 0.37))
            // Soft bark hatch
            for i in 0..<7 {
                let y = 0.50 + CGFloat(i) * 0.06
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.46, y: h * y), to: CGPoint(x: w * 0.54, y: h * (y + 0.02)), width: 1.2, color: UIColor(red: 0.28, green: 0.18, blue: 0.10, alpha: 0.32))
            }
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.50), to: CGPoint(x: w * 0.24, y: h * 0.30), width: w * 0.055, color: UIColor(red: 0.38, green: 0.26, blue: 0.15, alpha: 0.90))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.5, y: h * 0.48), to: CGPoint(x: w * 0.76, y: h * 0.28), width: w * 0.055, color: UIColor(red: 0.38, green: 0.26, blue: 0.15, alpha: 0.90))
            // Secondary branch forks + fine twigs
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.42, y: h * 0.42), to: CGPoint(x: w * 0.18, y: h * 0.36), width: w * 0.032, color: UIColor(red: 0.36, green: 0.24, blue: 0.14, alpha: 0.75))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.58, y: h * 0.40), to: CGPoint(x: w * 0.82, y: h * 0.34), width: w * 0.032, color: UIColor(red: 0.36, green: 0.24, blue: 0.14, alpha: 0.75))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.30, y: h * 0.34), to: CGPoint(x: w * 0.14, y: h * 0.28), width: w * 0.018, color: UIColor(red: 0.34, green: 0.22, blue: 0.12, alpha: 0.55))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.70, y: h * 0.32), to: CGPoint(x: w * 0.88, y: h * 0.26), width: w * 0.018, color: UIColor(red: 0.34, green: 0.22, blue: 0.12, alpha: 0.55))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.36, y: h * 0.38), to: CGPoint(x: w * 0.22, y: h * 0.42), width: w * 0.014, color: UIColor(red: 0.34, green: 0.22, blue: 0.12, alpha: 0.40))
            PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.64, y: h * 0.36), to: CGPoint(x: w * 0.78, y: h * 0.40), width: w * 0.014, color: UIColor(red: 0.34, green: 0.22, blue: 0.12, alpha: 0.40))
            // Ochre-sage canopy (match ranch meadow, not neon lime)
            let greens: [UIColor] = [
                UIColor(red: 0.32, green: 0.52, blue: 0.30, alpha: 0.90),
                UIColor(red: 0.42, green: 0.58, blue: 0.32, alpha: 0.86),
                UIColor(red: 0.26, green: 0.44, blue: 0.26, alpha: 0.88),
                UIColor(red: 0.50, green: 0.62, blue: 0.34, alpha: 0.82),
                UIColor(red: 0.38, green: 0.54, blue: 0.30, alpha: 0.84),
                UIColor(red: 0.55, green: 0.58, blue: 0.32, alpha: 0.70),
                UIColor(red: 0.30, green: 0.48, blue: 0.28, alpha: 0.78),
                UIColor(red: 0.46, green: 0.60, blue: 0.36, alpha: 0.76)
            ]
            for i in 0..<34 {
                let ox = CGFloat((i * 17 + seed * 11) % 50) / 100 - 0.23
                let oy = CGFloat((i * 13 + seed * 5) % 34) / 100
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.5 + ox), y: h * (0.10 + oy + CGFloat(i % 4) * 0.04)),
                    rx: w * (0.33 - CGFloat(i % 5) * 0.016),
                    ry: h * (0.16 - CGFloat(i % 4) * 0.01),
                    color: greens[(i + seed) % greens.count]
                )
            }
            // Canopy depth shade underside + sun rim
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.52, y: h * 0.36), rx: w * 0.30, ry: h * 0.09, color: UIColor(red: 0.18, green: 0.28, blue: 0.16, alpha: 0.24))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.34, y: h * 0.10), rx: w * 0.20, ry: h * 0.11, color: UIColor(red: 0.90, green: 0.92, blue: 0.50, alpha: 0.26))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.12), rx: w * 0.14, ry: h * 0.07, color: UIColor.white.withAlphaComponent(0.20))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.14), rx: w * 0.10, ry: h * 0.05, color: UIColor(red: 0.85, green: 0.88, blue: 0.55, alpha: 0.14))
            // Soft leaf scatter under canopy
            for i in 0..<8 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.30 + CGFloat(i) * 0.06), y: h * (0.86 + CGFloat(i % 2) * 0.02)),
                    rx: w * 0.035,
                    ry: h * 0.012,
                    color: UIColor(red: 0.42, green: 0.48, blue: 0.28, alpha: 0.32)
                )
            }
            // Orchard apple dots when seed ≥ 10 (RanchWorld orchard uses 10+)
            if seed >= 10 {
                let apple = UIColor(red: 0.78, green: 0.28, blue: 0.24, alpha: 0.85)
                for i in 0..<16 {
                    let ax = 0.26 + CGFloat((i * 13 + seed) % 48) / 100
                    let ay = 0.14 + CGFloat((i * 17 + seed * 3) % 36) / 100
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * ax, y: h * ay), rx: w * 0.028, ry: h * 0.022, color: apple)
                    PainterlyBrush.softBlob(cg, center: CGPoint(x: w * (ax - 0.008), y: h * (ay - 0.006)), rx: w * 0.01, ry: h * 0.008, color: UIColor.white.withAlphaComponent(0.35))
                }
            }
        }
    }

    static func debris(seed: Int, size: CGSize = CGSize(width: 52, height: 30)) -> SKTexture {
        texture(key: "painterly-debris-v10-\(seed)", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            // Soft hay / stone / wood scrap cluster
            let base: UIColor = (seed % 3 == 0)
                ? UIColor(red: 0.74, green: 0.64, blue: 0.38, alpha: 0.90) // hay
                : (seed % 3 == 1)
                    ? UIColor(red: 0.54, green: 0.50, blue: 0.44, alpha: 0.92) // stone
                    : UIColor(red: 0.50, green: 0.36, blue: 0.22, alpha: 0.90) // wood
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.82), rx: w * 0.46, ry: h * 0.22, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.38))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.48, y: h * 0.55), rx: w * 0.42, ry: h * 0.32, color: base)
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.48), rx: w * 0.24, ry: h * 0.22, color: base.darkened(by: 0.12).withAlphaComponent(0.76))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.42), rx: w * 0.16, ry: h * 0.14, color: UIColor.white.withAlphaComponent(0.24))
            if seed % 3 == 0 {
                for i in 0..<10 {
                    PainterlyBrush.softStroke(
                        cg,
                        from: CGPoint(x: w * (0.16 + CGFloat(i) * 0.075), y: h * 0.74),
                        to: CGPoint(x: w * (0.22 + CGFloat(i) * 0.075), y: h * 0.22),
                        width: 1.6,
                        color: UIColor(red: 0.60, green: 0.50, blue: 0.28, alpha: 0.60)
                    )
                }
                // Soft straw scatter
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.72, y: h * 0.70), rx: w * 0.09, ry: h * 0.07, color: UIColor(red: 0.80, green: 0.68, blue: 0.40, alpha: 0.46))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.28, y: h * 0.68), rx: w * 0.06, ry: h * 0.04, color: UIColor(red: 0.78, green: 0.66, blue: 0.38, alpha: 0.34))
            } else if seed % 3 == 1 {
                // Soft stone speckles + moss lick + quartz fleck
                for i in 0..<9 {
                    PainterlyBrush.softBlob(
                        cg,
                        center: CGPoint(x: w * (0.24 + CGFloat(i) * 0.09), y: h * (0.38 + CGFloat(i % 2) * 0.14)),
                        rx: w * 0.05,
                        ry: h * 0.06,
                        color: base.darkened(by: 0.08).withAlphaComponent(0.50)
                    )
                }
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.55, y: h * 0.62), rx: w * 0.09, ry: h * 0.055, color: UIColor(red: 0.36, green: 0.50, blue: 0.30, alpha: 0.34))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.42, y: h * 0.48), rx: w * 0.025, ry: h * 0.03, color: UIColor.white.withAlphaComponent(0.30))
            } else {
                // Soft wood grain + nails + end check
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.20, y: h * 0.45), to: CGPoint(x: w * 0.78, y: h * 0.50), width: 1.55, color: base.darkened(by: 0.15).withAlphaComponent(0.46))
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.25, y: h * 0.58), to: CGPoint(x: w * 0.72, y: h * 0.62), width: 1.35, color: base.darkened(by: 0.10).withAlphaComponent(0.38))
                PainterlyBrush.softStroke(cg, from: CGPoint(x: w * 0.22, y: h * 0.36), to: CGPoint(x: w * 0.70, y: h * 0.40), width: 1.2, color: base.darkened(by: 0.12).withAlphaComponent(0.30))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.40, y: h * 0.48), rx: w * 0.02, ry: h * 0.025, color: UIColor(red: 0.25, green: 0.22, blue: 0.18, alpha: 0.60))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.52), rx: w * 0.018, ry: h * 0.022, color: UIColor(red: 0.25, green: 0.22, blue: 0.18, alpha: 0.50))
                PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.78, y: h * 0.50), rx: w * 0.03, ry: h * 0.08, color: base.darkened(by: 0.18).withAlphaComponent(0.42))
            }
        }
    }

    static func barrel(size: CGSize = CGSize(width: 56, height: 62)) -> SKTexture {
        texture(key: "painterly-barrel-v11", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.92), rx: w * 0.50, ry: h * 0.12, color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.42))
            PainterlyBrush.layeredWash(
                cg,
                rect: CGRect(x: w * 0.12, y: h * 0.10, width: w * 0.76, height: h * 0.74),
                base: UIColor(red: 0.72, green: 0.40, blue: 0.24, alpha: 1),
                highlight: UIColor.white,
                shade: UIColor(red: 0.34, green: 0.16, blue: 0.10, alpha: 1)
            )
            // Soft stave suggestion
            for i in 0..<10 {
                let x = 0.14 + CGFloat(i) * 0.08
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: w * x, y: h * 0.16),
                    to: CGPoint(x: w * x, y: h * 0.78),
                    width: 1.5,
                    color: UIColor(red: 0.40, green: 0.20, blue: 0.12, alpha: 0.30)
                )
            }
            for y in [0.24, 0.46, 0.68] as [CGFloat] {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.5, y: h * y),
                    rx: w * 0.38,
                    ry: h * 0.035,
                    color: UIColor(red: 0.32, green: 0.20, blue: 0.12, alpha: 0.64)
                )
                // Soft metal hoop glint
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.38, y: h * (y - 0.01)),
                    rx: w * 0.08,
                    ry: h * 0.015,
                    color: UIColor(red: 0.75, green: 0.70, blue: 0.55, alpha: 0.35)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * 0.62, y: h * (y + 0.005)),
                    rx: w * 0.05,
                    ry: h * 0.01,
                    color: UIColor(red: 0.70, green: 0.65, blue: 0.50, alpha: 0.22)
                )
            }
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.36, y: h * 0.30), rx: w * 0.12, ry: h * 0.18, color: UIColor.white.withAlphaComponent(0.24))
            // Soft lid rim
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.12), rx: w * 0.30, ry: h * 0.04, color: UIColor(red: 0.50, green: 0.30, blue: 0.18, alpha: 0.60))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.10), rx: w * 0.22, ry: h * 0.02, color: UIColor(red: 0.40, green: 0.24, blue: 0.14, alpha: 0.48))
            // Soft bung hole hint
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.46), rx: w * 0.04, ry: h * 0.035, color: UIColor(red: 0.22, green: 0.12, blue: 0.08, alpha: 0.55))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.58, y: h * 0.46), rx: w * 0.015, ry: h * 0.012, color: UIColor(red: 0.45, green: 0.30, blue: 0.18, alpha: 0.35))
        }
    }

    static func arenaRing(size: CGSize = CGSize(width: 260, height: 160)) -> SKTexture {
        texture(key: "painterly-arena-v11", size: size) { cg, sz in
            let w = sz.width, h = sz.height
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: w * 0.5, y: h * 0.5),
                rx: w * 0.48,
                ry: h * 0.44,
                color: UIColor(cgColor: Theme.path.cgColor).withAlphaComponent(0.62)
            )
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.4, y: h * 0.45), rx: w * 0.26, ry: h * 0.18, color: UIColor.white.withAlphaComponent(0.16))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.62, y: h * 0.58), rx: w * 0.22, ry: h * 0.14, color: UIColor(cgColor: Theme.pathShade.cgColor).withAlphaComponent(0.32))
            // Soft center track oval dust
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.52), rx: w * 0.30, ry: h * 0.20, color: UIColor(red: 0.72, green: 0.62, blue: 0.42, alpha: 0.16))
            // Soft rail fence hint around rim
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.18), rx: w * 0.42, ry: h * 0.04, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.26))
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.82), rx: w * 0.42, ry: h * 0.04, color: UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 0.24))
            // Soft hoof-scuff marks
            for i in 0..<24 {
                let ox = CGFloat((i * 37) % 64) / 100 - 0.22
                let oy = CGFloat((i * 19) % 44) / 100 - 0.16
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: w * (0.5 + ox), y: h * (0.5 + oy)),
                    rx: w * 0.04,
                    ry: h * 0.02,
                    color: UIColor(cgColor: Theme.pathShade.cgColor).withAlphaComponent(0.24)
                )
            }
            for i in 0..<36 {
                let t = CGFloat(i) / 36 * (.pi * 2)
                let px = w * 0.5 + cos(t) * (w * 0.42)
                let py = h * 0.5 + sin(t) * (h * 0.38)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: px, y: py), rx: 7.5, ry: 5.2, color: UIColor(cgColor: Theme.fence.cgColor).withAlphaComponent(0.84))
            }
            // Soft post uprights at cardinals
            for i in 0..<10 {
                let t = CGFloat(i) / 10 * (.pi * 2)
                let px = w * 0.5 + cos(t) * (w * 0.42)
                let py = h * 0.5 + sin(t) * (h * 0.38)
                PainterlyBrush.softStroke(cg, from: CGPoint(x: px, y: py - 6), to: CGPoint(x: px, y: py + 8), width: 3.2, color: UIColor(cgColor: Theme.fence.cgColor).withAlphaComponent(0.74))
            }
            for i in 0..<28 {
                let t = CGFloat(i) / 28 * (.pi * 2)
                let px = w * 0.5 + cos(t) * (w * 0.36)
                let py = h * 0.5 + sin(t) * (h * 0.32)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: px, y: py), rx: 3.5, ry: 2.5, color: UIColor.white.withAlphaComponent(0.15))
            }
            // Soft gate opening gap hint
            PainterlyBrush.softBlob(cg, center: CGPoint(x: w * 0.5, y: h * 0.12), rx: w * 0.08, ry: h * 0.03, color: UIColor(cgColor: Theme.path.cgColor).withAlphaComponent(0.38))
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
