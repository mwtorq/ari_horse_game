import UIKit
import SceneKit

/// Procedural painterly textures — Horse Tales soft washes, no pink.
enum TextureFactory3D {
    static func image(size: Int = 512, draw: (CGContext, CGFloat) -> Void) -> UIImage {
        let s = CGFloat(MetalTextureLimit.clampSide(size))
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = true
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: s, height: s), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            draw(c, s)
        }
    }

    static func softBlob(_ c: CGContext, x: CGFloat, y: CGFloat, rx: CGFloat, ry: CGFloat, color: UIColor) {
        c.saveGState()
        let colors = [color.cgColor, color.withAlphaComponent(0).cgColor] as CFArray
        let space = CGColorSpaceCreateDeviceRGB()
        guard let grad = CGGradient(colorsSpace: space, colors: colors, locations: [0, 1]) else { return }
        c.addEllipse(in: CGRect(x: x - rx, y: y - ry, width: rx * 2, height: ry * 2))
        c.clip()
        c.drawRadialGradient(grad, startCenter: CGPoint(x: x, y: y), startRadius: 0,
                             endCenter: CGPoint(x: x, y: y), endRadius: max(rx, ry),
                             options: [.drawsAfterEndLocation])
        c.restoreGState()
    }

    /// CC0 photoreal lawn — prefer lush grass_color (HT), dry as fallback. HARD BAN streaky paint.
    static let grass: UIImage = {
        if let url = Bundle.main.url(forResource: "grass_color", withExtension: "jpg", subdirectory: "Models/turf"),
           let img = UIImage(contentsOfFile: url.path) {
            return MetalTextureLimit.clampImage(img)
        }
        if let url = Bundle.main.url(forResource: "grass_dry_color", withExtension: "jpg", subdirectory: "Models/turf"),
           let img = UIImage(contentsOfFile: url.path) {
            return MetalTextureLimit.clampImage(img)
        }
        // Fallback muted olive fill only (never streaky procedural blades)
        return image(size: 512) { c, s in
            c.setFillColor(UIColor(red: 0.30, green: 0.40, blue: 0.22, alpha: 1).cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            for _ in 0..<80 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 12...40), ry: CGFloat.random(in: 12...40),
                         color: UIColor(red: CGFloat.random(in: 0.28...0.42), green: CGFloat.random(in: 0.36...0.50),
                                        blue: CGFloat.random(in: 0.16...0.28), alpha: 0.35))
            }
        }
    }()

    /// Organic Organic curved blade fan — irregular silhouette (HARD BAN: rectangular Minecraft cards).
    static let grassClump: UIImage = {
        let size = 256
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            let cx = s * 0.5
            let baseY = s * 0.92
            softBlob(c, x: cx, y: baseY - 6, rx: s * 0.28, ry: s * 0.1,
                     color: UIColor(red: 0.32, green: 0.48, blue: 0.20, alpha: 0.4))
            c.setLineCap(.round)
            for _ in 0..<36 {
                let lean = CGFloat.random(in: -0.7...0.7)
                let h = s * CGFloat.random(in: 0.28...0.85)
                let x0 = cx + CGFloat.random(in: -s * 0.38...s * 0.38)
                let r = CGFloat.random(in: 0.26...0.48)
                let g = CGFloat.random(in: 0.42...0.68)
                let b = CGFloat.random(in: 0.12...0.28)
                c.setStrokeColor(UIColor(red: r, green: g, blue: b, alpha: CGFloat.random(in: 0.45...0.85)).cgColor)
                c.setLineWidth(CGFloat.random(in: 1.4...4.0))
                c.move(to: CGPoint(x: x0, y: baseY))
                let mid = CGPoint(x: x0 + lean * s * 0.12, y: baseY - h * 0.55)
                let tip = CGPoint(x: x0 + lean * s * 0.22 + CGFloat.random(in: -6...6), y: baseY - h)
                c.addQuadCurve(to: tip, control: mid)
                c.strokePath()
            }
        }
    }()

    /// Irregular feathered dirt stamp for path blend (not a hard circle).
    static let dirtStamp: UIImage = {
        let size = 320
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            let cx = s * 0.5
            let cy = s * 0.5
            for i in 0..<28 {
                let ang = CGFloat(i) / 28 * .pi * 2 + CGFloat.random(in: 0...0.4)
                let dist = s * CGFloat.random(in: 0.04...0.2)
                softBlob(c,
                         x: cx + cos(ang) * dist,
                         y: cy + sin(ang) * dist * 0.7,
                         rx: s * CGFloat.random(in: 0.18...0.36),
                         ry: s * CGFloat.random(in: 0.12...0.26),
                         color: UIColor(
                            red: CGFloat.random(in: 0.55...0.72),
                            green: CGFloat.random(in: 0.40...0.55),
                            blue: CGFloat.random(in: 0.24...0.38),
                            alpha: CGFloat.random(in: 0.35...0.7)
                         ))
            }
        }
    }()

    /// Horse-shaped contact AO from above (torso + neck + legs + hoof pads — not a blob).
    static let horseContactAO: UIImage = {
        let size = 256
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            let cx = s * 0.5
            let cy = s * 0.52
            softBlob(c, x: cx, y: cy, rx: s * 0.16, ry: s * 0.28,
                     color: UIColor(red: 0.05, green: 0.04, blue: 0.03, alpha: 0.65))
            softBlob(c, x: cx, y: cy - s * 0.28, rx: s * 0.1, ry: s * 0.14,
                     color: UIColor(red: 0.05, green: 0.04, blue: 0.03, alpha: 0.45))
            softBlob(c, x: cx, y: cy + s * 0.22, rx: s * 0.14, ry: s * 0.12,
                     color: UIColor(red: 0.05, green: 0.04, blue: 0.03, alpha: 0.4))
            for (fx, fz0, fz1) in [(-0.2, -0.12, -0.34), (0.2, -0.12, -0.34), (-0.18, 0.14, 0.36), (0.18, 0.14, 0.36)] as [(CGFloat, CGFloat, CGFloat)] {
                for k in 0..<6 {
                    let t = CGFloat(k) / 5
                    softBlob(c, x: cx + fx * s, y: cy + (fz0 + (fz1 - fz0) * t) * s,
                             rx: s * 0.045, ry: s * 0.05,
                             color: UIColor(red: 0.04, green: 0.03, blue: 0.02, alpha: 0.4))
                }
            }
            for (fx, fz) in [(-0.34, -0.4), (0.34, -0.4), (-0.32, 0.42), (0.32, 0.42)] as [(CGFloat, CGFloat)] {
                softBlob(c, x: cx + fx * s, y: cy + fz * s, rx: s * 0.1, ry: s * 0.075,
                         color: UIColor(red: 0.04, green: 0.03, blue: 0.02, alpha: 0.75))
            }
        }
    }()

    static let dirt: UIImage = {
        if let url = Bundle.main.url(forResource: "dirt_color", withExtension: "jpg", subdirectory: "Models/turf"),
           let img = UIImage(contentsOfFile: url.path) {
            return MetalTextureLimit.clampImage(img)
        }
        return image(size: 512) { c, s in
            c.setFillColor(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1).cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        }
    }()

    static let wood: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.62, green: 0.44, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<42 {
            let y = CGFloat(i) * (s / 42) + CGFloat.random(in: -2...2)
            c.setStrokeColor(UIColor(red: 0.38, green: 0.24, blue: 0.14, alpha: 0.55).cgColor)
            c.setLineWidth(CGFloat.random(in: 1.2...3.5))
            c.move(to: CGPoint(x: 0, y: y))
            c.addCurve(to: CGPoint(x: s, y: y + CGFloat.random(in: -6...6)),
                       control1: CGPoint(x: s * 0.33, y: y + CGFloat.random(in: -8...8)),
                       control2: CGPoint(x: s * 0.66, y: y + CGFloat.random(in: -8...8)))
            c.strokePath()
        }
        // Fine grain hatch for readable albedo at distance
        for i in 0..<80 {
            let y = CGFloat(i) * (s / 80)
            c.setStrokeColor(UIColor(red: 0.48, green: 0.32, blue: 0.18, alpha: 0.22).cgColor)
            c.setLineWidth(0.8)
            c.move(to: CGPoint(x: 0, y: y))
            c.addLine(to: CGPoint(x: s, y: y + CGFloat.random(in: -2...2)))
            c.strokePath()
        }
        for _ in 0..<50 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...20), ry: CGFloat.random(in: 4...12),
                     color: UIColor(white: CGFloat.random(in: 0.1...0.3), alpha: 0.14))
        }
    }

    static let barnSiding: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.70, green: 0.20, blue: 0.14, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let boardW = s / 12
        for i in 0..<12 {
            let x = CGFloat(i) * boardW
            c.setFillColor(UIColor(red: 0.62 + CGFloat(i % 3) * 0.06, green: 0.16 + CGFloat(i % 2) * 0.04, blue: 0.12, alpha: 1).cgColor)
            c.fill(CGRect(x: x + 1, y: 0, width: boardW - 2, height: s))
            c.setStrokeColor(UIColor(red: 0.42, green: 0.18, blue: 0.12, alpha: 0.7).cgColor)
            c.setLineWidth(2.5)
            c.move(to: CGPoint(x: x, y: 0))
            c.addLine(to: CGPoint(x: x, y: s))
            c.strokePath()
            // Horizontal wood grain on each board
            for g in 0..<18 {
                let y = CGFloat(g) * (s / 18) + CGFloat.random(in: -2...2)
                c.setStrokeColor(UIColor(red: 0.5, green: 0.22, blue: 0.14, alpha: 0.35).cgColor)
                c.setLineWidth(1.2)
                c.move(to: CGPoint(x: x + 2, y: y))
                c.addCurve(to: CGPoint(x: x + boardW - 2, y: y + CGFloat.random(in: -3...3)),
                           control1: CGPoint(x: x + boardW * 0.35, y: y + CGFloat.random(in: -4...4)),
                           control2: CGPoint(x: x + boardW * 0.7, y: y + CGFloat.random(in: -4...4)))
                c.strokePath()
            }
        }
        for _ in 0..<60 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...30), ry: CGFloat.random(in: 20...60),
                     color: UIColor(white: 0, alpha: 0.08))
        }
    }

    static let shingles: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.42, green: 0.32, blue: 0.24, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let rows = 16
        let cols = 10
        let rh = s / CGFloat(rows)
        let cw = s / CGFloat(cols)
        for r in 0..<rows {
            for col in 0..<cols {
                let ox = (r % 2 == 0) ? 0 : cw * 0.5
                let x = CGFloat(col) * cw + ox
                let y = CGFloat(r) * rh
                c.setFillColor(UIColor(
                    red: CGFloat.random(in: 0.35...0.50),
                    green: CGFloat.random(in: 0.26...0.38),
                    blue: CGFloat.random(in: 0.18...0.28),
                    alpha: 1
                ).cgColor)
                c.fill(CGRect(x: x + 1, y: y + 1, width: cw - 2, height: rh - 2))
            }
        }
    }

    static let sky: UIImage = image(size: 768) { c, s in
        let space = CGColorSpaceCreateDeviceRGB()
        // HT Emerald Valley sky — saturated zenith blue, soft cool horizon haze
        let top = UIColor(red: 0.26, green: 0.54, blue: 0.88, alpha: 1).cgColor
        let mid = UIColor(red: 0.48, green: 0.72, blue: 0.94, alpha: 1).cgColor
        let bot = UIColor(red: 0.86, green: 0.93, blue: 0.98, alpha: 1).cgColor
        if let g = CGGradient(colorsSpace: space, colors: [top, mid, bot] as CFArray, locations: [0, 0.42, 1]) {
            c.drawLinearGradient(g, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: s), options: [])
        }
        // Soft painterly cloud bands (no hard edges)
        for _ in 0..<22 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: s * 0.05...s * 0.42),
                     rx: CGFloat.random(in: 50...140), ry: CGFloat.random(in: 16...42),
                     color: UIColor(red: 0.96, green: 0.98, blue: 1.0, alpha: 0.38))
        }
        for _ in 0..<10 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: s * 0.08...s * 0.28),
                     rx: CGFloat.random(in: 70...160), ry: CGFloat.random(in: 22...48),
                     color: UIColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.22))
        }
    }

    /// Soft cool HT contact AO (purple-blue tint) — never green blob / hard circle.
    static let htSoftContactAO: UIImage = {
        let size = 256
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            let cx = s * 0.5
            let cy = s * 0.52
            softBlob(c, x: cx, y: cy, rx: s * 0.18, ry: s * 0.30,
                     color: UIColor(red: 0.10, green: 0.14, blue: 0.22, alpha: 0.55))
            softBlob(c, x: cx, y: cy - s * 0.26, rx: s * 0.11, ry: s * 0.14,
                     color: UIColor(red: 0.12, green: 0.16, blue: 0.24, alpha: 0.38))
            softBlob(c, x: cx, y: cy + s * 0.24, rx: s * 0.15, ry: s * 0.12,
                     color: UIColor(red: 0.10, green: 0.14, blue: 0.22, alpha: 0.34))
            for (fx, fz0, fz1) in [(-0.2, -0.12, -0.34), (0.2, -0.12, -0.34), (-0.18, 0.14, 0.36), (0.18, 0.14, 0.36)] as [(CGFloat, CGFloat, CGFloat)] {
                for k in 0..<5 {
                    let t = CGFloat(k) / 4
                    softBlob(c, x: cx + fx * s, y: cy + (fz0 + (fz1 - fz0) * t) * s,
                             rx: s * 0.04, ry: s * 0.045,
                             color: UIColor(red: 0.10, green: 0.13, blue: 0.20, alpha: 0.32))
                }
            }
            for (fx, fz) in [(-0.32, -0.4), (0.32, -0.4), (-0.30, 0.42), (0.30, 0.42)] as [(CGFloat, CGFloat)] {
                softBlob(c, x: cx + fx * s, y: cy + fz * s, rx: s * 0.09, ry: s * 0.07,
                         color: UIColor(red: 0.08, green: 0.12, blue: 0.20, alpha: 0.62))
            }
        }
    }()

    /// Soft grey rock albedo — chunky charming HT boulders.
    static let rock: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.56, green: 0.56, blue: 0.54, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 18...55), ry: CGFloat.random(in: 14...40),
                     color: UIColor(red: CGFloat.random(in: 0.45...0.62),
                                    green: CGFloat.random(in: 0.46...0.62),
                                    blue: CGFloat.random(in: 0.48...0.64), alpha: 0.4))
        }
        for _ in 0..<25 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...24), ry: CGFloat.random(in: 6...18),
                     color: UIColor(white: CGFloat.random(in: 0.15...0.35), alpha: 0.18))
        }
        // Cool moss kiss — subtle, not pond-green
        for _ in 0..<12 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 10...28), ry: CGFloat.random(in: 8...20),
                     color: UIColor(red: 0.35, green: 0.48, blue: 0.30, alpha: 0.12))
        }
    }

    /// Emerald meadow wash overlay for multiply tints.
    static let meadowWash: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.42, green: 0.68, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<90 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 14...48), ry: CGFloat.random(in: 12...40),
                     color: UIColor(red: CGFloat.random(in: 0.35...0.58),
                                    green: CGFloat.random(in: 0.58...0.82),
                                    blue: CGFloat.random(in: 0.18...0.36), alpha: 0.35))
        }
        // Soft cool shadow pockets
        for _ in 0..<20 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 20...60), ry: CGFloat.random(in: 16...44),
                     color: UIColor(red: 0.22, green: 0.36, blue: 0.42, alpha: 0.12))
        }
    }

    static let hay: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.82, green: 0.70, blue: 0.38, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setLineCap(.round)
        for _ in 0..<200 {
            c.setStrokeColor(UIColor(red: CGFloat.random(in: 0.70...0.90), green: CGFloat.random(in: 0.58...0.78),
                                     blue: CGFloat.random(in: 0.25...0.42), alpha: 0.7).cgColor)
            c.setLineWidth(1.2)
            let x = CGFloat.random(in: 0...s)
            let y = CGFloat.random(in: 0...s)
            c.move(to: CGPoint(x: x, y: y))
            c.addLine(to: CGPoint(x: x + CGFloat.random(in: -8...8), y: y + CGFloat.random(in: 4...14)))
            c.strokePath()
        }
    }

    static func coatNoise(base: UIColor) -> UIImage {
        image(size: 384) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            base.getRed(&r, green: &g, blue: &b, alpha: &a)
            // Soft muscle shade pockets (painterly, not noisy film grain)
            for _ in 0..<70 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 10...36), ry: CGFloat.random(in: 8...28),
                         color: UIColor(red: max(0, r - 0.10), green: max(0, g - 0.08), blue: max(0, b - 0.05), alpha: 0.28))
            }
            for _ in 0..<45 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 8...24), ry: CGFloat.random(in: 6...18),
                         color: UIColor(red: min(1, r + 0.12), green: min(1, g + 0.10), blue: min(1, b + 0.06), alpha: 0.22))
            }
            // Cool underside wash — HT soft cool shadow cue
            for _ in 0..<18 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: s * 0.55...s),
                         rx: CGFloat.random(in: 16...40), ry: CGFloat.random(in: 10...24),
                         color: UIColor(red: max(0, r * 0.85), green: max(0, g * 0.88), blue: min(1, b * 1.05 + 0.04), alpha: 0.18))
            }
        }
    }

    /// Clean leather albedo for tack — ranch neutrals, no pink.
    static let leather: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.36, green: 0.24, blue: 0.14, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<28 {
            let y = CGFloat(i) * (s / 28) + CGFloat.random(in: -3...3)
            c.setStrokeColor(UIColor(red: 0.22, green: 0.14, blue: 0.08, alpha: 0.35).cgColor)
            c.setLineWidth(CGFloat.random(in: 1.0...2.8))
            c.move(to: CGPoint(x: 0, y: y))
            c.addCurve(to: CGPoint(x: s, y: y + CGFloat.random(in: -5...5)),
                       control1: CGPoint(x: s * 0.3, y: y + CGFloat.random(in: -6...6)),
                       control2: CGPoint(x: s * 0.7, y: y + CGFloat.random(in: -6...6)))
            c.strokePath()
        }
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...26), ry: CGFloat.random(in: 6...18),
                     color: UIColor(red: 0.48, green: 0.32, blue: 0.18, alpha: 0.2))
        }
    }

    /// Soft fabric weave for rider clothes (ranch neutrals).
    static func fabricNoise(base: UIColor) -> UIImage {
        image(size: 256) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            base.getRed(&r, green: &g, blue: &b, alpha: &a)
            for i in 0..<32 {
                let y = CGFloat(i) * (s / 32)
                c.setStrokeColor(UIColor(red: r * 0.9, green: g * 0.9, blue: b * 0.9, alpha: 0.18).cgColor)
                c.setLineWidth(1)
                c.move(to: CGPoint(x: 0, y: y))
                c.addLine(to: CGPoint(x: s, y: y))
                c.strokePath()
            }
            for _ in 0..<30 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 6...18), ry: CGFloat.random(in: 5...14),
                         color: UIColor(red: min(1, r + 0.06), green: min(1, g + 0.05), blue: min(1, b + 0.04), alpha: 0.16))
            }
        }
    }

    /// Diamond-quilt English saddle pad — navy ranch neutral (not pink).
    static let saddlePadQuilt: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.16, green: 0.22, blue: 0.36, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setStrokeColor(UIColor(red: 0.88, green: 0.90, blue: 0.94, alpha: 0.55).cgColor)
        c.setLineWidth(2.2)
        let step = s / 8
        for row in -2..<12 {
            for col in -2..<12 {
                let cx = CGFloat(col) * step + (row % 2 == 0 ? 0 : step * 0.5)
                let cy = CGFloat(row) * step * 0.55
                c.move(to: CGPoint(x: cx, y: cy - step * 0.35))
                c.addLine(to: CGPoint(x: cx + step * 0.35, y: cy))
                c.addLine(to: CGPoint(x: cx, y: cy + step * 0.35))
                c.addLine(to: CGPoint(x: cx - step * 0.35, y: cy))
                c.closePath()
                c.strokePath()
            }
        }
        for _ in 0..<25 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 12...36), ry: CGFloat.random(in: 10...28),
                     color: UIColor(white: 0, alpha: 0.08))
        }
    }

    /// Soft stream foam / splash — HT bright water accents.
    static let waterFoam: UIImage = {
        let size = 256
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            for _ in 0..<18 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 18...50), ry: CGFloat.random(in: 10...28),
                         color: UIColor(red: 0.95, green: 0.98, blue: 1.0, alpha: CGFloat.random(in: 0.25...0.55)))
            }
        }
    }()

    /// Soft bark for tree trunks — clean HT wood, not noisy photo noise.
    static let bark: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.42, green: 0.30, blue: 0.20, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<18 {
            let x = CGFloat(i) * (s / 18) + CGFloat.random(in: -4...4)
            c.setStrokeColor(UIColor(red: 0.28, green: 0.18, blue: 0.12, alpha: 0.55).cgColor)
            c.setLineWidth(CGFloat.random(in: 2...5))
            c.move(to: CGPoint(x: x, y: 0))
            c.addCurve(to: CGPoint(x: x + CGFloat.random(in: -8...8), y: s),
                       control1: CGPoint(x: x + CGFloat.random(in: -10...10), y: s * 0.33),
                       control2: CGPoint(x: x + CGFloat.random(in: -10...10), y: s * 0.66))
            c.strokePath()
        }
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...20), ry: CGFloat.random(in: 10...30),
                     color: UIColor(white: CGFloat.random(in: 0.05...0.25), alpha: 0.16))
        }
    }

    /// Western saddle blanket — ranch diamond neutrals (tan/navy/terracotta, never pink).
    static let westernBlanket: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.78, green: 0.66, blue: 0.42, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let bands: [(UIColor, CGFloat)] = [
            (UIColor(red: 0.16, green: 0.28, blue: 0.48, alpha: 1), 0.18),
            (UIColor(red: 0.62, green: 0.22, blue: 0.16, alpha: 1), 0.12),
            (UIColor(red: 0.92, green: 0.88, blue: 0.78, alpha: 1), 0.08),
        ]
        var y: CGFloat = s * 0.12
        for (color, hFrac) in bands {
            let h = s * hFrac
            c.setFillColor(color.cgColor)
            c.fill(CGRect(x: 0, y: y, width: s, height: h))
            y += h + s * 0.04
        }
        // Soft diamond stamps
        c.setStrokeColor(UIColor(red: 0.16, green: 0.28, blue: 0.48, alpha: 0.55).cgColor)
        c.setLineWidth(2)
        let step = s / 6
        for row in 0..<8 {
            for col in 0..<8 {
                let cx = CGFloat(col) * step + step * 0.5
                let cy = CGFloat(row) * step * 0.55 + s * 0.35
                c.move(to: CGPoint(x: cx, y: cy - 10))
                c.addLine(to: CGPoint(x: cx + 10, y: cy))
                c.addLine(to: CGPoint(x: cx, y: cy + 10))
                c.addLine(to: CGPoint(x: cx - 10, y: cy))
                c.closePath()
                c.strokePath()
            }
        }
    }

    /// Soft red/blue ranch plaid for shirts — HT storyboard neutrals.
    static func plaid(base: UIColor, stripe: UIColor) -> UIImage {
        image(size: 256) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            let step = s / 10
            c.setStrokeColor(stripe.withAlphaComponent(0.55).cgColor)
            c.setLineWidth(step * 0.35)
            for i in 0..<12 {
                let o = CGFloat(i) * step
                c.move(to: CGPoint(x: o, y: 0)); c.addLine(to: CGPoint(x: o, y: s)); c.strokePath()
                c.move(to: CGPoint(x: 0, y: o)); c.addLine(to: CGPoint(x: s, y: o)); c.strokePath()
            }
            c.setStrokeColor(UIColor.white.withAlphaComponent(0.12).cgColor)
            c.setLineWidth(1.2)
            for i in 0..<12 {
                let o = CGFloat(i) * step + step * 0.5
                c.move(to: CGPoint(x: o, y: 0)); c.addLine(to: CGPoint(x: o, y: s)); c.strokePath()
                c.move(to: CGPoint(x: 0, y: o)); c.addLine(to: CGPoint(x: s, y: o)); c.strokePath()
            }
        }
    }

    /// Soft mane strand atlas — painterly hair ribbons.
    static let maneStrand: UIImage = {
        let size = 256
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            c.setLineCap(.round)
            for i in 0..<16 {
                let x = s * (0.15 + CGFloat(i) / 16 * 0.7)
                let dark = UIColor(red: 0.08, green: 0.06, blue: 0.05, alpha: CGFloat.random(in: 0.35...0.75))
                c.setStrokeColor(dark.cgColor)
                c.setLineWidth(CGFloat.random(in: 3...7))
                c.move(to: CGPoint(x: x, y: s * 0.05))
                c.addQuadCurve(
                    to: CGPoint(x: x + CGFloat.random(in: -12...12), y: s * 0.95),
                    control: CGPoint(x: x + CGFloat.random(in: -18...18), y: s * 0.5)
                )
                c.strokePath()
            }
        }
    }()

    /// Soft cumulus cloud atlas for sky dome accents.
    static let softCloud: UIImage = {
        let size = 512
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            let cx = s * 0.5
            let cy = s * 0.55
            for (ox, oy, rx, ry, a) in [
                (0.0, 0.0, 0.28, 0.16, 0.55),
                (-0.18, 0.02, 0.2, 0.12, 0.45),
                (0.2, -0.02, 0.22, 0.13, 0.48),
                (0.0, -0.1, 0.16, 0.1, 0.4),
                (-0.08, 0.08, 0.14, 0.09, 0.35),
            ] as [(CGFloat, CGFloat, CGFloat, CGFloat, CGFloat)] {
                softBlob(c, x: cx + ox * s, y: cy + oy * s, rx: rx * s, ry: ry * s,
                         color: UIColor(red: 0.97, green: 0.98, blue: 1.0, alpha: a))
            }
        }
    }()

    /// Dry turf tint overlay — kills pond-green wet read when multiplied on grass.
    static let dryTurfTint: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.52, green: 0.62, blue: 0.34, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<50 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 10...36), ry: CGFloat.random(in: 8...28),
                     color: UIColor(red: CGFloat.random(in: 0.45...0.62),
                                    green: CGFloat.random(in: 0.55...0.72),
                                    blue: CGFloat.random(in: 0.22...0.36), alpha: 0.3))
        }
        // Warm dry patches — matte ochre kiss
        for _ in 0..<18 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 12...32), ry: CGFloat.random(in: 10...24),
                     color: UIColor(red: 0.72, green: 0.64, blue: 0.38, alpha: 0.14))
        }
    }

    /// Soft stone path pavers — town/plaza HT neutrals.
    static let stonePavers: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.62, green: 0.60, blue: 0.56, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let cols = 6
        let rows = 8
        let cw = s / CGFloat(cols)
        let rh = s / CGFloat(rows)
        for r in 0..<rows {
            for col in 0..<cols {
                let ox = (r % 2 == 0) ? 0 : cw * 0.35
                let x = CGFloat(col) * cw + ox + CGFloat.random(in: -2...2)
                let y = CGFloat(r) * rh + CGFloat.random(in: -2...2)
                c.setFillColor(UIColor(
                    red: CGFloat.random(in: 0.52...0.68),
                    green: CGFloat.random(in: 0.50...0.64),
                    blue: CGFloat.random(in: 0.48...0.60),
                    alpha: 1
                ).cgColor)
                let path = CGMutablePath()
                path.addRoundedRect(in: CGRect(x: x + 3, y: y + 3, width: cw - 8, height: rh - 8),
                                    cornerWidth: 6, cornerHeight: 6)
                c.addPath(path)
                c.fillPath()
            }
        }
    }

    /// Soft pine-needle carpet — dry brown forest floor (never pond green).
    static let needleCarpet: UIImage = {
        let size = 512
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.45, ry: s * 0.4,
                     color: UIColor(red: 0.42, green: 0.34, blue: 0.22, alpha: 0.7))
            c.setLineCap(.round)
            for _ in 0..<120 {
                let x = CGFloat.random(in: 0...s)
                let y = CGFloat.random(in: 0...s)
                c.setStrokeColor(UIColor(
                    red: CGFloat.random(in: 0.28...0.48),
                    green: CGFloat.random(in: 0.22...0.38),
                    blue: CGFloat.random(in: 0.12...0.22),
                    alpha: CGFloat.random(in: 0.35...0.7)
                ).cgColor)
                c.setLineWidth(CGFloat.random(in: 1.0...2.4))
                let ang = CGFloat.random(in: 0...(CGFloat.pi * 2))
                let len = CGFloat.random(in: 8...22)
                c.move(to: CGPoint(x: x, y: y))
                c.addLine(to: CGPoint(x: x + cos(ang) * len, y: y + sin(ang) * len))
                c.strokePath()
            }
        }
    }()

    /// Soft sand albedo for beach — dry ranch beach, not green water.
    static let sand: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.90, green: 0.82, blue: 0.64, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<60 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 10...40), ry: CGFloat.random(in: 8...28),
                     color: UIColor(red: CGFloat.random(in: 0.78...0.92),
                                    green: CGFloat.random(in: 0.70...0.84),
                                    blue: CGFloat.random(in: 0.50...0.66), alpha: 0.3))
        }
    }

    /// Soft rope/fiber for hitch rails and beach posts.
    static let rope: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.72, green: 0.62, blue: 0.42, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<20 {
            let y = CGFloat(i) * (s / 20)
            c.setStrokeColor(UIColor(red: 0.48, green: 0.38, blue: 0.22, alpha: 0.45).cgColor)
            c.setLineWidth(2)
            c.move(to: CGPoint(x: 0, y: y))
            c.addCurve(to: CGPoint(x: s, y: y + 2),
                       control1: CGPoint(x: s * 0.3, y: y - 4),
                       control2: CGPoint(x: s * 0.7, y: y + 4))
            c.strokePath()
        }
    }

    /// Soft rail flag fabric — navy ranch neutral.
    static let flagFabric: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.14, green: 0.22, blue: 0.40, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setFillColor(UIColor(red: 0.92, green: 0.90, blue: 0.84, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: s * 0.42, width: s, height: s * 0.16))
        for _ in 0..<20 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...24), ry: CGFloat.random(in: 6...16),
                     color: UIColor(white: 1, alpha: 0.08))
        }
    }

    /// Soft bench wood end-grain stamp.
    static let woodEndGrain: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.58, green: 0.42, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<8 {
            let r = CGFloat(i + 1) * (s / 18)
            c.setStrokeColor(UIColor(red: 0.38, green: 0.26, blue: 0.16, alpha: 0.4).cgColor)
            c.setLineWidth(1.5)
            c.addEllipse(in: CGRect(x: s * 0.5 - r, y: s * 0.5 - r, width: r * 2, height: r * 2))
            c.strokePath()
        }
        for _ in 0..<15 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 4...14), ry: CGFloat.random(in: 3...10),
                     color: UIColor(white: 0, alpha: 0.1))
        }
    }

    /// Soft cool horizon haze ribbon — emerald-sky blend, never gray sludge.
    static let hazeRibbon: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.78, green: 0.88, blue: 0.92, alpha: 0.0).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<8 {
            let y = s * (0.25 + CGFloat(i) * 0.07)
            softBlob(c, x: s * 0.5, y: y, rx: s * 0.48, ry: s * 0.08,
                     color: UIColor(red: 0.72, green: 0.86, blue: 0.90,
                                    alpha: 0.18 + CGFloat(i) * 0.04))
        }
        for _ in 0..<12 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: s * 0.3...s * 0.7),
                     rx: CGFloat.random(in: 40...120), ry: CGFloat.random(in: 12...36),
                     color: UIColor(red: 0.80, green: 0.90, blue: 0.84, alpha: 0.12))
        }
    }

    /// Soft distant ridge silhouette — cool foliage blue-green.
    static let ridgeSilhouette: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.32, green: 0.48, blue: 0.38, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<6 {
            softBlob(c, x: CGFloat(i) * (s / 5), y: s * 0.55,
                     rx: s * 0.28, ry: s * 0.22,
                     color: UIColor(red: 0.28, green: 0.42, blue: 0.34, alpha: 0.55))
        }
        for _ in 0..<20 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...28), ry: CGFloat.random(in: 6...18),
                     color: UIColor(white: 0, alpha: 0.08))
        }
    }

    /// Soft sun disc — warm cream core, cool rim (not chrome flare). Black = additive-safe.
    static let sunDisc: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.42, ry: s * 0.42,
                 color: UIColor(red: 1.0, green: 0.96, blue: 0.82, alpha: 0.55))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.22, ry: s * 0.22,
                 color: UIColor(red: 1.0, green: 0.98, blue: 0.90, alpha: 0.85))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.48, ry: s * 0.48,
                 color: UIColor(red: 0.85, green: 0.92, blue: 1.0, alpha: 0.18))
    }

    /// Soft petal/seed mote card — cream/rose wash on dark for alpha materials.
    static let petalMote: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.45, rx: s * 0.28, ry: s * 0.38,
                 color: UIColor(red: 0.96, green: 0.78, blue: 0.82, alpha: 0.75))
        softBlob(c, x: s * 0.55, y: s * 0.55, rx: s * 0.18, ry: s * 0.22,
                 color: UIColor(red: 0.98, green: 0.92, blue: 0.88, alpha: 0.6))
    }

    /// Soft dry dust mote — warm sand, never wet green.
    static let dustMote: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<14 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...22), ry: CGFloat.random(in: 4...14),
                     color: UIColor(red: 0.78, green: 0.68, blue: 0.48, alpha: 0.22))
        }
    }

    /// Soft diagonal god-ray shaft gradient.
    static let godRayShaft: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<10 {
            let t = CGFloat(i) / 10
            softBlob(c, x: s * 0.5, y: s * t, rx: s * (0.12 + t * 0.2), ry: s * 0.08,
                     color: UIColor(red: 1.0, green: 0.96, blue: 0.86, alpha: 0.12 * (1 - t)))
        }
    }

    /// Soft warm porch glow disc.
    static let warmGlowDisc: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.45, ry: s * 0.45,
                 color: UIColor(red: 1.0, green: 0.86, blue: 0.55, alpha: 0.45))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.2, ry: s * 0.2,
                 color: UIColor(red: 1.0, green: 0.94, blue: 0.75, alpha: 0.7))
    }

    /// Soft distant bird silhouette strip.
    static let birdSilhouette: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setFillColor(UIColor(red: 0.18, green: 0.22, blue: 0.28, alpha: 0.55).cgColor)
        c.fillEllipse(in: CGRect(x: s * 0.35, y: s * 0.42, width: s * 0.3, height: s * 0.16))
        // Soft wing arcs
        c.setStrokeColor(UIColor(red: 0.18, green: 0.22, blue: 0.28, alpha: 0.5).cgColor)
        c.setLineWidth(3)
        c.move(to: CGPoint(x: s * 0.15, y: s * 0.55))
        c.addQuadCurve(to: CGPoint(x: s * 0.5, y: s * 0.4), control: CGPoint(x: s * 0.3, y: s * 0.25))
        c.strokePath()
        c.move(to: CGPoint(x: s * 0.85, y: s * 0.55))
        c.addQuadCurve(to: CGPoint(x: s * 0.5, y: s * 0.4), control: CGPoint(x: s * 0.7, y: s * 0.25))
        c.strokePath()
    }

    /// Soft weathered fence board — dry ranch wood grain, never plastic white.
    static let fenceBoard: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.58, green: 0.44, blue: 0.30, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<14 {
            let y = CGFloat(i) * (s / 14)
            c.setStrokeColor(UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 0.35).cgColor)
            c.setLineWidth(1.5)
            c.move(to: CGPoint(x: 0, y: y))
            c.addCurve(to: CGPoint(x: s, y: y + 1),
                       control1: CGPoint(x: s * 0.3, y: y - 3),
                       control2: CGPoint(x: s * 0.7, y: y + 3))
            c.strokePath()
        }
        for _ in 0..<18 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...20), ry: CGFloat.random(in: 4...12),
                     color: UIColor(white: 0, alpha: 0.08))
        }
        // Soft cool shadow wash (HT, not pink)
        softBlob(c, x: s * 0.15, y: s * 0.5, rx: s * 0.2, ry: s * 0.45,
                 color: UIColor(red: 0.55, green: 0.62, blue: 0.70, alpha: 0.12))
    }

    /// Soft picket face — cream ranch neutral with soft tip shade.
    static let picketFace: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.82, green: 0.76, blue: 0.62, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.15, rx: s * 0.35, ry: s * 0.2,
                 color: UIColor(red: 0.65, green: 0.58, blue: 0.45, alpha: 0.35))
        for i in 0..<6 {
            let x = CGFloat(i) * (s / 6)
            c.setStrokeColor(UIColor(red: 0.55, green: 0.48, blue: 0.35, alpha: 0.25).cgColor)
            c.setLineWidth(1)
            c.move(to: CGPoint(x: x, y: 0))
            c.addLine(to: CGPoint(x: x + 2, y: s))
            c.strokePath()
        }
    }

    /// Soft gate panel — darker board with soft knot blobs.
    static let gatePanel: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<5 {
            let y = s * (0.15 + CGFloat(i) * 0.16)
            softBlob(c, x: s * 0.5, y: y, rx: s * 0.48, ry: s * 0.06,
                     color: UIColor(red: 0.38, green: 0.28, blue: 0.18, alpha: 0.4))
        }
        for _ in 0..<8 {
            softBlob(c, x: CGFloat.random(in: s * 0.2...s * 0.8), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...18), ry: CGFloat.random(in: 6...12),
                     color: UIColor(red: 0.32, green: 0.22, blue: 0.14, alpha: 0.35))
        }
    }

    /// Soft foam ripple — bright white crescents on transparent-black (additive/alpha safe).
    static let foamRipple: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<5 {
            let y = s * (0.25 + CGFloat(i) * 0.12)
            softBlob(c, x: s * 0.5, y: y, rx: s * (0.35 - CGFloat(i) * 0.04), ry: s * 0.06,
                     color: UIColor(white: 1, alpha: 0.55 - CGFloat(i) * 0.08))
        }
        for _ in 0..<10 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: s * 0.2...s * 0.8),
                     rx: CGFloat.random(in: 8...24), ry: CGFloat.random(in: 4...10),
                     color: UIColor(white: 1, alpha: 0.25))
        }
    }

    /// Soft wet sand — cool damp beach edge, never green.
    static let wetSand: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.62, green: 0.55, blue: 0.42, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<30 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 10...36), ry: CGFloat.random(in: 8...24),
                     color: UIColor(red: CGFloat.random(in: 0.45...0.65),
                                    green: CGFloat.random(in: 0.42...0.55),
                                    blue: CGFloat.random(in: 0.35...0.48), alpha: 0.35))
        }
        softBlob(c, x: s * 0.5, y: s * 0.7, rx: s * 0.45, ry: s * 0.2,
                 color: UIColor(red: 0.55, green: 0.62, blue: 0.70, alpha: 0.22))
    }

    /// Soft lily pad top — cool sage disc with notch cue.
    static let lilyPad: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.28, green: 0.48, blue: 0.32, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.42, ry: s * 0.42,
                 color: UIColor(red: 0.35, green: 0.58, blue: 0.38, alpha: 0.7))
        softBlob(c, x: s * 0.55, y: s * 0.4, rx: s * 0.2, ry: s * 0.18,
                 color: UIColor(red: 0.45, green: 0.68, blue: 0.42, alpha: 0.45))
        // Soft radial vein
        for i in 0..<5 {
            let a = CGFloat(i) / 5 * .pi * 2
            c.setStrokeColor(UIColor(red: 0.2, green: 0.35, blue: 0.22, alpha: 0.35).cgColor)
            c.setLineWidth(1.5)
            c.move(to: CGPoint(x: s * 0.5, y: s * 0.5))
            c.addLine(to: CGPoint(x: s * 0.5 + cos(a) * s * 0.4, y: s * 0.5 + sin(a) * s * 0.4))
            c.strokePath()
        }
    }

    /// Soft stream ribbon — bright HT water wash along path.
    static let streamRibbon: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.42, ry: s * 0.22,
                 color: UIColor(red: 0.45, green: 0.75, blue: 0.95, alpha: 0.7))
        for i in 0..<6 {
            softBlob(c, x: s * (0.2 + CGFloat(i) * 0.12), y: s * 0.5,
                     rx: s * 0.1, ry: s * 0.12,
                     color: UIColor(red: 0.7, green: 0.9, blue: 1.0, alpha: 0.35))
        }
    }

    /// Soft chimney smoke puff — cool grey-white, never black soot.
    static let smokePuff: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<12 {
            softBlob(c, x: CGFloat.random(in: s * 0.2...s * 0.8), y: CGFloat.random(in: s * 0.2...s * 0.8),
                     rx: CGFloat.random(in: 28...70), ry: CGFloat.random(in: 22...55),
                     color: UIColor(red: 0.88, green: 0.90, blue: 0.92, alpha: 0.35))
        }
        softBlob(c, x: s * 0.5, y: s * 0.45, rx: s * 0.35, ry: s * 0.3,
                 color: UIColor(white: 0.95, alpha: 0.4))
    }

    /// Soft barn loft door planks.
    static let barnLoftDoor: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.48, green: 0.34, blue: 0.22, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<6 {
            let x = CGFloat(i) * (s / 6)
            c.setStrokeColor(UIColor(red: 0.32, green: 0.22, blue: 0.14, alpha: 0.45).cgColor)
            c.setLineWidth(2)
            c.move(to: CGPoint(x: x, y: 0))
            c.addLine(to: CGPoint(x: x + 1, y: s))
            c.strokePath()
        }
        // Soft Z-brace cue
        c.setStrokeColor(UIColor(red: 0.3, green: 0.2, blue: 0.12, alpha: 0.5).cgColor)
        c.setLineWidth(6)
        c.move(to: CGPoint(x: s * 0.15, y: s * 0.2))
        c.addLine(to: CGPoint(x: s * 0.85, y: s * 0.8))
        c.strokePath()
        for _ in 0..<10 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...16), ry: CGFloat.random(in: 4...12),
                     color: UIColor(white: 0, alpha: 0.1))
        }
    }

    /// Soft striped awning fabric — ranch neutrals.
    static func awningStripe(base: UIColor) -> UIImage {
        image(size: 256) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            base.getRed(&r, green: &g, blue: &b, alpha: &a)
            let stripe = UIColor(red: min(1, r + 0.25), green: min(1, g + 0.22), blue: min(1, b + 0.18), alpha: 1)
            for i in 0..<8 {
                if i % 2 == 0 {
                    c.setFillColor(stripe.cgColor)
                    c.fill(CGRect(x: 0, y: CGFloat(i) * (s / 8), width: s, height: s / 8))
                }
            }
            for _ in 0..<12 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 8...20), ry: CGFloat.random(in: 6...14),
                         color: UIColor(white: 1, alpha: 0.06))
            }
        }
    }

    /// Soft bucket side — painted ranch wood/metal wash.
    static let bucketSide: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<6 {
            let y = CGFloat(i) * (s / 6)
            c.setStrokeColor(UIColor(red: 0.4, green: 0.3, blue: 0.18, alpha: 0.35).cgColor)
            c.setLineWidth(1.5)
            c.move(to: CGPoint(x: 0, y: y))
            c.addLine(to: CGPoint(x: s, y: y))
            c.strokePath()
        }
        softBlob(c, x: s * 0.5, y: s * 0.3, rx: s * 0.35, ry: s * 0.2,
                 color: UIColor(white: 1, alpha: 0.1))
    }

    /// Soft warm lantern glass glow.
    static let lanternGlass: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.4, ry: s * 0.4,
                 color: UIColor(red: 1.0, green: 0.88, blue: 0.55, alpha: 0.7))
        softBlob(c, x: s * 0.5, y: s * 0.45, rx: s * 0.18, ry: s * 0.18,
                 color: UIColor(red: 1.0, green: 0.96, blue: 0.8, alpha: 0.85))
    }

    /// Soft feed sack cloth — burlap weave cue.
    static let sackCloth: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.72, green: 0.62, blue: 0.42, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<16 {
            let o = CGFloat(i) * (s / 16)
            c.setStrokeColor(UIColor(red: 0.55, green: 0.45, blue: 0.28, alpha: 0.3).cgColor)
            c.setLineWidth(1)
            c.move(to: CGPoint(x: o, y: 0)); c.addLine(to: CGPoint(x: o, y: s)); c.strokePath()
            c.move(to: CGPoint(x: 0, y: o)); c.addLine(to: CGPoint(x: s, y: o)); c.strokePath()
        }
        for _ in 0..<15 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...18), ry: CGFloat.random(in: 4...12),
                     color: UIColor(white: 0, alpha: 0.08))
        }
    }

    /// Soft trail sign board face.
    static let signBoard: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.7, green: 0.62, blue: 0.45, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.35, ry: s * 0.25,
                 color: UIColor(red: 0.35, green: 0.42, blue: 0.28, alpha: 0.45))
        for i in 0..<3 {
            let y = s * (0.3 + CGFloat(i) * 0.18)
            c.setStrokeColor(UIColor(red: 0.3, green: 0.28, blue: 0.2, alpha: 0.5).cgColor)
            c.setLineWidth(3)
            c.move(to: CGPoint(x: s * 0.2, y: y))
            c.addLine(to: CGPoint(x: s * 0.8, y: y))
            c.strokePath()
        }
    }

    /// Soft hoof print stamp — dark crescent on transparent-black.
    static let hoofPrint: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.55, rx: s * 0.28, ry: s * 0.32,
                 color: UIColor(red: 0.25, green: 0.18, blue: 0.12, alpha: 0.7))
        softBlob(c, x: s * 0.35, y: s * 0.3, rx: s * 0.1, ry: s * 0.12,
                 color: UIColor(red: 0.25, green: 0.18, blue: 0.12, alpha: 0.55))
        softBlob(c, x: s * 0.65, y: s * 0.3, rx: s * 0.1, ry: s * 0.12,
                 color: UIColor(red: 0.25, green: 0.18, blue: 0.12, alpha: 0.55))
    }

    /// Soft forest needle path — dry brown needles, never green wet.
    static let needlePath: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.42, green: 0.34, blue: 0.22, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<60 {
            let x = CGFloat.random(in: 0...s)
            let y = CGFloat.random(in: 0...s)
            c.setStrokeColor(UIColor(red: 0.35, green: 0.28, blue: 0.16, alpha: 0.5).cgColor)
            c.setLineWidth(1.2)
            let a = CGFloat.random(in: 0...(2 * .pi))
            c.move(to: CGPoint(x: x, y: y))
            c.addLine(to: CGPoint(x: x + cos(a) * 14, y: y + sin(a) * 14))
            c.strokePath()
        }
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.4, ry: s * 0.25,
                 color: UIColor(red: 0.5, green: 0.42, blue: 0.28, alpha: 0.25))
    }

    /// Soft honey jar — warm amber fill.
    static let honeyJar: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor(red: 0.85, green: 0.65, blue: 0.25, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(
            c,
            x: s * 0.4,
            y: s * 0.35,
            rx: s * 0.2,
            ry: s * 0.3,
            color: UIColor(red: 1.0, green: 0.85, blue: 0.4, alpha: 0.45)
        )
    }

    /// Soft crushed-stone drive apron.
    static let driveApron: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<80 {
            softBlob(
                c,
                x: CGFloat.random(in: 0.02...0.98) * s,
                y: CGFloat.random(in: 0.02...0.98) * s,
                rx: CGFloat.random(in: 0.01...0.04) * s,
                ry: CGFloat.random(in: 0.01...0.03) * s,
                color: UIColor(
                    red: CGFloat.random(in: 0.4...0.65),
                    green: CGFloat.random(in: 0.38...0.6),
                    blue: CGFloat.random(in: 0.35...0.55),
                    alpha: 0.55
                )
            )
        }
    }

    /// Soft clock face — cream with soft hands.
    static let clockFace: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.9, green: 0.88, blue: 0.8, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setStrokeColor(UIColor(red: 0.3, green: 0.25, blue: 0.2, alpha: 0.6).cgColor)
        c.setLineWidth(2)
        c.strokeEllipse(in: CGRect(x: 4, y: 4, width: s - 8, height: s - 8))
        // Soft hour marks
        for i in 0..<12 {
            let a = CGFloat(i) / 12 * .pi * 2 - .pi / 2
            let r0 = s * 0.38
            let r1 = s * 0.45
            c.move(to: CGPoint(x: s * 0.5 + cos(a) * r0, y: s * 0.5 + sin(a) * r0))
            c.addLine(to: CGPoint(x: s * 0.5 + cos(a) * r1, y: s * 0.5 + sin(a) * r1))
            c.strokePath()
        }
        // Soft hands at ~10:10
        c.setLineWidth(3)
        c.move(to: CGPoint(x: s * 0.5, y: s * 0.5))
        c.addLine(to: CGPoint(x: s * 0.5 + s * 0.12, y: s * 0.5 - s * 0.25))
        c.strokePath()
        c.move(to: CGPoint(x: s * 0.5, y: s * 0.5))
        c.addLine(to: CGPoint(x: s * 0.5 + s * 0.2, y: s * 0.5 + s * 0.05))
        c.strokePath()
    }

    /// Soft ice block — pale blue translucent cue.
    static let iceBlock: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.7, green: 0.85, blue: 0.95, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<12 {
            softBlob(
                c,
                x: CGFloat.random(in: 0.15...0.85) * s,
                y: CGFloat.random(in: 0.15...0.85) * s,
                rx: CGFloat.random(in: 0.05...0.12) * s,
                ry: CGFloat.random(in: 0.04...0.1) * s,
                color: UIColor(red: 0.85, green: 0.95, blue: 1.0, alpha: 0.45)
            )
        }
    }

    /// Soft sawdust — warm tan flecks.
    static let sawdust: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.72, green: 0.62, blue: 0.42, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<40 {
            softBlob(
                c,
                x: CGFloat.random(in: 0.05...0.95) * s,
                y: CGFloat.random(in: 0.05...0.95) * s,
                rx: CGFloat.random(in: 0.01...0.04) * s,
                ry: CGFloat.random(in: 0.01...0.03) * s,
                color: UIColor(red: 0.6, green: 0.5, blue: 0.32, alpha: 0.5)
            )
        }
    }

    /// Soft stained glass — cool jewel tones, soft muntins, no harsh black.
    static let stainedGlass: UIImage = image(size: 256) { c, s in
        let colors: [UIColor] = [
            UIColor(red: 0.3, green: 0.5, blue: 0.75, alpha: 1),
            UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1),
            UIColor(red: 0.85, green: 0.75, blue: 0.35, alpha: 1),
            UIColor(red: 0.35, green: 0.6, blue: 0.4, alpha: 1),
        ]
        for row in 0..<4 {
            for col in 0..<3 {
                c.setFillColor(colors[(row + col) % 4].cgColor)
                c.fill(CGRect(
                    x: CGFloat(col) / 3 * s,
                    y: CGFloat(row) / 4 * s,
                    width: s / 3,
                    height: s / 4
                ))
            }
        }
        c.setStrokeColor(UIColor(red: 0.45, green: 0.4, blue: 0.3, alpha: 0.55).cgColor)
        c.setLineWidth(3)
        for i in 0...3 {
            let x = CGFloat(i) / 3 * s
            c.move(to: CGPoint(x: x, y: 0)); c.addLine(to: CGPoint(x: x, y: s)); c.strokePath()
        }
        for i in 0...4 {
            let y = CGFloat(i) / 4 * s
            c.move(to: CGPoint(x: 0, y: y)); c.addLine(to: CGPoint(x: s, y: y)); c.strokePath()
        }
    }

    /// Soft silo warning stripe — ranch yellow/black bands, soft not harsh.
    static let siloWarning: UIImage = image(size: 128) { c, s in
        for i in 0..<6 {
            let dark = i % 2 == 0
            c.setFillColor(
                (dark
                    ? UIColor(red: 0.25, green: 0.22, blue: 0.18, alpha: 1)
                    : UIColor(red: 0.85, green: 0.7, blue: 0.25, alpha: 1)
                ).cgColor
            )
            c.fill(CGRect(x: 0, y: CGFloat(i) / 6 * s, width: s, height: s / 6))
        }
    }

    /// Soft trail map — cream with soft path lines.
    static let trailMap: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.88, green: 0.82, blue: 0.7, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setStrokeColor(UIColor(red: 0.4, green: 0.32, blue: 0.22, alpha: 0.55).cgColor)
        c.setLineWidth(3)
        c.move(to: CGPoint(x: s * 0.15, y: s * 0.8))
        c.addCurve(
            to: CGPoint(x: s * 0.85, y: s * 0.2),
            control1: CGPoint(x: s * 0.4, y: s * 0.7),
            control2: CGPoint(x: s * 0.55, y: s * 0.3)
        )
        c.strokePath()
        for (x, y) in [(0.2, 0.75), (0.5, 0.5), (0.8, 0.25)] as [(CGFloat, CGFloat)] {
            softBlob(
                c,
                x: s * x,
                y: s * y,
                rx: s * 0.04,
                ry: s * 0.04,
                color: UIColor(red: 0.55, green: 0.3, blue: 0.22, alpha: 0.6)
            )
        }
    }

    /// Soft greenhouse glass — pale cool tint with soft muntins.
    static let greenhouseGlass: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.75, green: 0.88, blue: 0.92, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setStrokeColor(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 0.55).cgColor)
        c.setLineWidth(4)
        c.move(to: CGPoint(x: s * 0.5, y: 0)); c.addLine(to: CGPoint(x: s * 0.5, y: s)); c.strokePath()
        c.move(to: CGPoint(x: 0, y: s * 0.5)); c.addLine(to: CGPoint(x: s, y: s * 0.5)); c.strokePath()
        softBlob(
            c,
            x: s * 0.3,
            y: s * 0.3,
            rx: s * 0.15,
            ry: s * 0.1,
            color: UIColor(red: 1, green: 1, blue: 1, alpha: 0.25)
        )
    }

    /// Soft bridge water reflection — cool blue shimmer, no black.
    static let bridgeReflect: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.05, green: 0.08, blue: 0.1, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<8 {
            let y = CGFloat(i) / 8 * s
            softBlob(
                c,
                x: s * 0.5,
                y: y,
                rx: s * (0.35 + CGFloat(i % 3) * 0.05),
                ry: s * 0.04,
                color: UIColor(
                    red: 0.35 + CGFloat(i) * 0.03,
                    green: 0.55 + CGFloat(i) * 0.02,
                    blue: 0.75,
                    alpha: 0.35
                )
            )
        }
    }

    /// Soft grooming aisle mat — dry rubber ranch neutral.
    static let groomingMat: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.28, green: 0.28, blue: 0.3, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<12 {
            for j in 0..<12 {
                if (i + j) % 2 == 0 {
                    softBlob(
                        c,
                        x: (CGFloat(i) + 0.5) / 12 * s,
                        y: (CGFloat(j) + 0.5) / 12 * s,
                        rx: s * 0.03,
                        ry: s * 0.03,
                        color: UIColor(red: 0.22, green: 0.22, blue: 0.24, alpha: 0.7)
                    )
                }
            }
        }
    }

    /// Soft ration chalkboard — dark slate with chalk lines.
    static let rationChalk: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.18, green: 0.2, blue: 0.18, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setStrokeColor(UIColor(red: 0.85, green: 0.85, blue: 0.8, alpha: 0.55).cgColor)
        c.setLineWidth(2)
        for i in 0..<5 {
            let y = s * (0.2 + CGFloat(i) * 0.14)
            c.move(to: CGPoint(x: s * 0.12, y: y))
            c.addLine(to: CGPoint(x: s * 0.88, y: y))
            c.strokePath()
            softBlob(
                c,
                x: s * 0.22,
                y: y - s * 0.04,
                rx: s * 0.08,
                ry: s * 0.025,
                color: UIColor(red: 0.9, green: 0.9, blue: 0.85, alpha: 0.4)
            )
        }
        // Soft wood frame hint
        c.setStrokeColor(UIColor(red: 0.45, green: 0.32, blue: 0.2, alpha: 0.8).cgColor)
        c.setLineWidth(10)
        c.stroke(CGRect(x: 4, y: 4, width: s - 8, height: s - 8))
    }

    /// Soft picnic plaid — ranch neutrals, never pink.
    static let picnicPlaid: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.75, green: 0.72, blue: 0.62, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let stripeA = UIColor(red: 0.35, green: 0.28, blue: 0.22, alpha: 0.55).cgColor
        let stripeB = UIColor(red: 0.25, green: 0.4, blue: 0.35, alpha: 0.4).cgColor
        for i in 0..<8 {
            let o = CGFloat(i) / 8 * s
            c.setStrokeColor(i % 2 == 0 ? stripeA : stripeB)
            c.setLineWidth(s / 18)
            c.move(to: CGPoint(x: o, y: 0)); c.addLine(to: CGPoint(x: o, y: s)); c.strokePath()
            c.move(to: CGPoint(x: 0, y: o)); c.addLine(to: CGPoint(x: s, y: o)); c.strokePath()
        }
    }

    /// Soft woven welcome mat — ranch neutrals stripes.
    static let welcomeMat: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.45, green: 0.38, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<10 {
            let y = CGFloat(i) / 10 * s
            let dark = i % 2 == 0
            c.setFillColor(
                (dark
                    ? UIColor(red: 0.35, green: 0.28, blue: 0.2, alpha: 1)
                    : UIColor(red: 0.55, green: 0.48, blue: 0.35, alpha: 1)
                ).cgColor
            )
            c.fill(CGRect(x: 0, y: y, width: s, height: s / 10))
        }
        softBlob(
            c,
            x: s * 0.5,
            y: s * 0.5,
            rx: s * 0.28,
            ry: s * 0.12,
            color: UIColor(red: 0.3, green: 0.25, blue: 0.18, alpha: 0.35)
        )
    }

    /// Soft salt / mineral block — pale pink-white with soft pits.
    static let saltBlock: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.92, green: 0.82, blue: 0.78, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<22 {
            let x = CGFloat.random(in: 0.1...0.9) * s
            let y = CGFloat.random(in: 0.1...0.9) * s
            let r = CGFloat.random(in: 0.02...0.06) * s
            softBlob(
                c,
                x: x,
                y: y,
                rx: r,
                ry: r * 0.85,
                color: UIColor(red: 0.75, green: 0.65, blue: 0.62, alpha: 0.45)
            )
        }
        softBlob(
            c,
            x: s * 0.5,
            y: s * 0.5,
            rx: s * 0.35,
            ry: s * 0.3,
            color: UIColor(red: 1.0, green: 0.92, blue: 0.9, alpha: 0.25)
        )
    }

    /// Soft shoe-rack board — warm wood with peg hints.
    static let shoeRackBoard: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<6 {
            let y = s * (0.2 + CGFloat(i) * 0.12)
            c.setStrokeColor(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 0.35).cgColor)
            c.setLineWidth(2)
            c.move(to: CGPoint(x: 0, y: y))
            c.addLine(to: CGPoint(x: s, y: y))
            c.strokePath()
        }
        for col in 0..<4 {
            for row in 0..<2 {
                softBlob(
                    c,
                    x: s * (0.18 + CGFloat(col) * 0.22),
                    y: s * (0.35 + CGFloat(row) * 0.3),
                    rx: s * 0.03,
                    ry: s * 0.03,
                    color: UIColor(red: 0.3, green: 0.22, blue: 0.15, alpha: 0.55)
                )
            }
        }
    }

    /// Soft forge coal glow disc — warm orange, no harsh black.
    static let forgeCoal: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.15, green: 0.1, blue: 0.08, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<18 {
            let x = CGFloat.random(in: 0.15...0.85) * s
            let y = CGFloat.random(in: 0.15...0.85) * s
            let r = CGFloat.random(in: 0.04...0.1) * s
            softBlob(
                c,
                x: x,
                y: y,
                rx: r,
                ry: r * 0.8,
                color: UIColor(
                    red: CGFloat.random(in: 0.7...1.0),
                    green: CGFloat.random(in: 0.25...0.55),
                    blue: 0.1,
                    alpha: 0.85
                )
            )
        }
    }

    /// Soft pedigree chart board — cream with soft tree lines.
    static let pedigreeChart: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.9, green: 0.86, blue: 0.75, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        c.setStrokeColor(UIColor(red: 0.35, green: 0.3, blue: 0.22, alpha: 0.5).cgColor)
        c.setLineWidth(2)
        // Soft tree: root → two → four
        c.move(to: CGPoint(x: s * 0.5, y: s * 0.85))
        c.addLine(to: CGPoint(x: s * 0.5, y: s * 0.55))
        c.strokePath()
        c.move(to: CGPoint(x: s * 0.25, y: s * 0.55)); c.addLine(to: CGPoint(x: s * 0.75, y: s * 0.55)); c.strokePath()
        c.move(to: CGPoint(x: s * 0.25, y: s * 0.55)); c.addLine(to: CGPoint(x: s * 0.25, y: s * 0.3)); c.strokePath()
        c.move(to: CGPoint(x: s * 0.75, y: s * 0.55)); c.addLine(to: CGPoint(x: s * 0.75, y: s * 0.3)); c.strokePath()
        for x in [0.12, 0.38, 0.62, 0.88] as [CGFloat] {
            softBlob(c, x: s * x, y: s * 0.22, rx: s * 0.08, ry: s * 0.05,
                     color: UIColor(red: 0.3, green: 0.28, blue: 0.22, alpha: 0.4))
        }
        softBlob(c, x: s * 0.5, y: s * 0.85, rx: s * 0.1, ry: s * 0.06,
                 color: UIColor(red: 0.3, green: 0.28, blue: 0.22, alpha: 0.45))
    }

    /// Soft window glow — warm rectangle.
    static let windowGlow: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.4, ry: s * 0.42,
                 color: UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 0.7))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.2, ry: s * 0.22,
                 color: UIColor(red: 1.0, green: 0.95, blue: 0.75, alpha: 0.85))
    }

    /// Soft star field — sparse white dots on black.
    static let starField: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 1...3), ry: CGFloat.random(in: 1...3),
                     color: UIColor(white: 1, alpha: CGFloat.random(in: 0.4...0.9)))
        }
    }

    /// Soft moon disc.
    static let moonDisc: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.4, ry: s * 0.4,
                 color: UIColor(red: 0.92, green: 0.94, blue: 0.98, alpha: 0.75))
        softBlob(c, x: s * 0.4, y: s * 0.4, rx: s * 0.1, ry: s * 0.1,
                 color: UIColor(white: 0.8, alpha: 0.25))
    }

    /// Soft firefly mote.
    static let firefly: UIImage = image(size: 32) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.35, ry: s * 0.35,
                 color: UIColor(red: 0.85, green: 1.0, blue: 0.4, alpha: 0.8))
    }

    /// Soft campfire flame glow.
    static let flameGlow: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.55, rx: s * 0.22, ry: s * 0.35,
                 color: UIColor(red: 1.0, green: 0.55, blue: 0.15, alpha: 0.75))
        softBlob(c, x: s * 0.5, y: s * 0.4, rx: s * 0.12, ry: s * 0.2,
                 color: UIColor(red: 1.0, green: 0.9, blue: 0.4, alpha: 0.7))
    }

    /// Soft bit / hardware metal wash.
    static let bitMetal: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.35, y: s * 0.35, rx: s * 0.25, ry: s * 0.2,
                 color: UIColor(white: 1, alpha: 0.35))
        softBlob(c, x: s * 0.65, y: s * 0.65, rx: s * 0.2, ry: s * 0.18,
                 color: UIColor(white: 0, alpha: 0.2))
    }

    /// Soft wash mat — dark rubber with soft grooves.
    static let washMat: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.22, green: 0.24, blue: 0.26, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<12 {
            let y = CGFloat(i) * (s / 12)
            c.setStrokeColor(UIColor(red: 0.15, green: 0.16, blue: 0.18, alpha: 0.5).cgColor)
            c.setLineWidth(3)
            c.move(to: CGPoint(x: 0, y: y)); c.addLine(to: CGPoint(x: s, y: y)); c.strokePath()
        }
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.4, ry: s * 0.3,
                 color: UIColor(white: 1, alpha: 0.05))
    }

    /// Soft drain grate grid.
    static let drainGrate: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.35, green: 0.37, blue: 0.4, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<6 {
            let o = CGFloat(i) * (s / 6)
            c.setStrokeColor(UIColor(red: 0.2, green: 0.22, blue: 0.25, alpha: 0.7).cgColor)
            c.setLineWidth(3)
            c.move(to: CGPoint(x: o, y: 0)); c.addLine(to: CGPoint(x: o, y: s)); c.strokePath()
            c.move(to: CGPoint(x: 0, y: o)); c.addLine(to: CGPoint(x: s, y: o)); c.strokePath()
        }
    }

    /// Soft barrel stripe paint — terracotta with cream bands.
    static let barrelStripe: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.55, green: 0.28, blue: 0.18, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<3 {
            let y = s * (0.2 + CGFloat(i) * 0.25)
            c.setFillColor(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 0.7).cgColor)
            c.fill(CGRect(x: 0, y: y, width: s, height: s * 0.08))
        }
        for _ in 0..<15 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...18), ry: CGFloat.random(in: 4...12),
                     color: UIColor(white: 0, alpha: 0.1))
        }
    }

    /// Soft jump rail — painted ranch wood with soft bands.
    static let jumpRail: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.85, green: 0.82, blue: 0.72, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<4 {
            let x = CGFloat(i) * (s / 4)
            c.setFillColor(UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 0.55).cgColor)
            c.fill(CGRect(x: x + s / 16, y: 0, width: s / 8, height: s))
        }
        for _ in 0..<12 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...16), ry: CGFloat.random(in: 4...12),
                     color: UIColor(white: 0, alpha: 0.08))
        }
    }

    /// Soft dressage letter board face.
    static let dressageLetterFace: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.88, green: 0.85, blue: 0.75, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.28, ry: s * 0.32,
                 color: UIColor(red: 0.25, green: 0.28, blue: 0.35, alpha: 0.55))
        c.setStrokeColor(UIColor(red: 0.4, green: 0.35, blue: 0.25, alpha: 0.5).cgColor)
        c.setLineWidth(4)
        c.stroke(CGRect(x: 8, y: 8, width: s - 16, height: s - 16))
    }

    /// Soft centerline stripe — white on transparent-black.
    static let centerlineStripe: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.35, ry: s * 0.48,
                 color: UIColor(white: 0.95, alpha: 0.85))
    }

    /// Soft arena sand — dry warm grit, never green.
    static let arenaSand: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.78, green: 0.68, blue: 0.48, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...28), ry: CGFloat.random(in: 6...18),
                     color: UIColor(red: CGFloat.random(in: 0.65...0.85),
                                    green: CGFloat.random(in: 0.55...0.72),
                                    blue: CGFloat.random(in: 0.38...0.52), alpha: 0.35))
        }
    }

    /// Soft race finish bunting — alternating ranch-neutral triangles.
    static let raceBunting: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let colors: [UIColor] = [
            UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 0.85),
            UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 0.85),
            UIColor(red: 0.92, green: 0.88, blue: 0.78, alpha: 0.85),
        ]
        for i in 0..<8 {
            let x0 = CGFloat(i) * (s / 8)
            let x1 = x0 + s / 8
            c.setFillColor(colors[i % 3].cgColor)
            c.move(to: CGPoint(x: x0, y: 0))
            c.addLine(to: CGPoint(x: x1, y: 0))
            c.addLine(to: CGPoint(x: (x0 + x1) / 2, y: s * 0.7))
            c.closePath()
            c.fillPath()
        }
    }

    /// Soft well stone curb wash.
    static let wellStone: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.58, green: 0.56, blue: 0.52, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<25 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 10...30), ry: CGFloat.random(in: 8...22),
                     color: UIColor(red: CGFloat.random(in: 0.45...0.65),
                                    green: CGFloat.random(in: 0.45...0.62),
                                    blue: CGFloat.random(in: 0.42...0.58), alpha: 0.4))
        }
        softBlob(c, x: s * 0.3, y: s * 0.6, rx: s * 0.25, ry: s * 0.2,
                 color: UIColor(red: 0.4, green: 0.55, blue: 0.38, alpha: 0.2))
        // Soft mortar lines between curb stones
        for i in 0..<5 {
            let y = CGFloat(i) * (s / 5)
            c.setStrokeColor(UIColor(red: 0.4, green: 0.38, blue: 0.35, alpha: 0.25).cgColor)
            c.setLineWidth(1.5)
            c.move(to: CGPoint(x: 0, y: y))
            c.addLine(to: CGPoint(x: s, y: y + 2))
            c.strokePath()
        }
    }

    /// Soft cobblestone plaza stamp.
    static let cobbleStone: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for row in 0..<6 {
            for col in 0..<6 {
                let x = CGFloat(col) * (s / 6) + CGFloat(row % 2) * (s / 12)
                let y = CGFloat(row) * (s / 6)
                softBlob(c, x: x + s / 12, y: y + s / 12, rx: s / 14, ry: s / 16,
                         color: UIColor(red: CGFloat.random(in: 0.45...0.65),
                                        green: CGFloat.random(in: 0.42...0.6),
                                        blue: CGFloat.random(in: 0.38...0.55), alpha: 0.55))
            }
        }
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.4, ry: s * 0.3,
                 color: UIColor(red: 0.5, green: 0.55, blue: 0.6, alpha: 0.12))
    }

    /// Soft tall grass blade atlas wash.
    static let tallGrass: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<12 {
            let x = s * (0.1 + CGFloat(i) * 0.07)
            softBlob(c, x: x, y: s * 0.55, rx: s * 0.04, ry: s * 0.4,
                     color: UIColor(red: 0.35, green: 0.55, blue: 0.28, alpha: 0.7))
        }
    }

    /// Soft clover patch ground.
    static let cloverPatch: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.32, green: 0.52, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 8...20), ry: CGFloat.random(in: 6...16),
                     color: UIColor(red: 0.4, green: 0.65, blue: 0.35, alpha: 0.4))
        }
    }

    /// Soft butterfly wing silhouette.
    static let butterflyWing: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.3, y: s * 0.45, rx: s * 0.22, ry: s * 0.28,
                 color: UIColor(red: 0.95, green: 0.75, blue: 0.25, alpha: 0.75))
        softBlob(c, x: s * 0.7, y: s * 0.45, rx: s * 0.22, ry: s * 0.28,
                 color: UIColor(red: 0.95, green: 0.75, blue: 0.25, alpha: 0.75))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.06, ry: s * 0.15,
                 color: UIColor(red: 0.25, green: 0.2, blue: 0.15, alpha: 0.7))
    }

    /// Soft blossom petal — cream/pink wash (subtle, not pink ranch).
    static let blossomPetal: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.45, rx: s * 0.28, ry: s * 0.35,
                 color: UIColor(red: 0.96, green: 0.88, blue: 0.90, alpha: 0.8))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.12, ry: s * 0.12,
                 color: UIColor(red: 0.95, green: 0.85, blue: 0.55, alpha: 0.5))
    }

    /// Soft basket weave — ranch wicker.
    static let basketWeave: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.72, green: 0.55, blue: 0.32, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<10 {
            let o = CGFloat(i) * (s / 10)
            c.setStrokeColor(UIColor(red: 0.55, green: 0.4, blue: 0.22, alpha: 0.4).cgColor)
            c.setLineWidth(2)
            c.move(to: CGPoint(x: o, y: 0)); c.addLine(to: CGPoint(x: o, y: s)); c.strokePath()
            c.move(to: CGPoint(x: 0, y: o)); c.addLine(to: CGPoint(x: s, y: o)); c.strokePath()
        }
    }

    /// Soft fern frond — cool sage leaf wash.
    static let fernFrond: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor.black.cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.55, rx: s * 0.2, ry: s * 0.4,
                 color: UIColor(red: 0.32, green: 0.55, blue: 0.32, alpha: 0.75))
        for i in 0..<7 {
            let t = CGFloat(i) / 7
            let y = s * (0.2 + t * 0.65)
            let w = s * (0.35 * (1 - abs(t - 0.5)))
            softBlob(c, x: s * 0.5 - w, y: y, rx: w * 0.5, ry: s * 0.05,
                     color: UIColor(red: 0.28, green: 0.5, blue: 0.28, alpha: 0.55))
            softBlob(c, x: s * 0.5 + w, y: y, rx: w * 0.5, ry: s * 0.05,
                     color: UIColor(red: 0.28, green: 0.5, blue: 0.28, alpha: 0.55))
        }
    }

    /// Soft mossy bark — brown with cool green wash.
    static let mossBark: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.42, green: 0.30, blue: 0.20, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<10 {
            let x = CGFloat(i) * (s / 10)
            c.setStrokeColor(UIColor(red: 0.28, green: 0.2, blue: 0.12, alpha: 0.4).cgColor)
            c.setLineWidth(2)
            c.move(to: CGPoint(x: x, y: 0)); c.addLine(to: CGPoint(x: x + 2, y: s)); c.strokePath()
        }
        for _ in 0..<20 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 10...28), ry: CGFloat.random(in: 8...20),
                     color: UIColor(red: 0.35, green: 0.55, blue: 0.32, alpha: 0.35))
        }
    }

    /// Soft mushroom cap — warm brown with soft spots.
    static let mushroomCap: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<8 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 4...10), ry: CGFloat.random(in: 3...8),
                     color: UIColor(red: 0.85, green: 0.75, blue: 0.6, alpha: 0.4))
        }
    }

    /// Soft sand dune albedo — warm dry beach sand.
    static let sandDune: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.86, green: 0.78, blue: 0.58, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<35 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 12...40), ry: CGFloat.random(in: 8...24),
                     color: UIColor(red: CGFloat.random(in: 0.75...0.92),
                                    green: CGFloat.random(in: 0.68...0.84),
                                    blue: CGFloat.random(in: 0.48...0.65), alpha: 0.35))
        }
    }

    /// Soft seashell wash.
    static let seashell: UIImage = image(size: 64) { c, s in
        c.setFillColor(UIColor(red: 0.92, green: 0.88, blue: 0.80, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.35, ry: s * 0.28,
                 color: UIColor(red: 0.95, green: 0.72, blue: 0.68, alpha: 0.35))
        for i in 0..<4 {
            let a = CGFloat(i) / 4 * .pi
            c.setStrokeColor(UIColor(red: 0.7, green: 0.65, blue: 0.55, alpha: 0.4).cgColor)
            c.setLineWidth(1)
            c.move(to: CGPoint(x: s * 0.5, y: s * 0.5))
            c.addLine(to: CGPoint(x: s * 0.5 + cos(a) * s * 0.4, y: s * 0.5 + sin(a) * s * 0.4))
            c.strokePath()
        }
    }

    /// Soft umbrella canopy stripes.
    static func umbrellaCanopy(base: UIColor) -> UIImage {
        image(size: 256) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            base.getRed(&r, green: &g, blue: &b, alpha: &a)
            let stripe = UIColor(red: min(1, r + 0.35), green: min(1, g + 0.3), blue: min(1, b + 0.25), alpha: 1)
            for i in 0..<8 {
                if i % 2 == 0 {
                    c.setFillColor(stripe.cgColor)
                    let path = CGMutablePath()
                    path.move(to: CGPoint(x: s * 0.5, y: s * 0.5))
                    let a0 = CGFloat(i) / 8 * .pi * 2
                    let a1 = CGFloat(i + 1) / 8 * .pi * 2
                    path.addArc(center: CGPoint(x: s * 0.5, y: s * 0.5), radius: s * 0.5,
                                startAngle: a0, endAngle: a1, clockwise: false)
                    path.closeSubpath()
                    c.addPath(path)
                    c.fillPath()
                }
            }
        }
    }

    /// Soft towel stripe fabric.
    static func towelStripe(base: UIColor) -> UIImage {
        image(size: 128) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            let stripe = UIColor(white: 0.95, alpha: 0.55)
            for i in 0..<6 {
                c.setFillColor(stripe.cgColor)
                c.fill(CGRect(x: 0, y: CGFloat(i) * (s / 6), width: s, height: s / 12))
            }
        }
    }

    /// Soft straw bedding — dry gold strands, never green.
    static let strawBedding: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.78, green: 0.68, blue: 0.38, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<80 {
            let x = CGFloat.random(in: 0...s)
            let y = CGFloat.random(in: 0...s)
            let a = CGFloat.random(in: 0...(2 * .pi))
            c.setStrokeColor(UIColor(red: 0.65, green: 0.55, blue: 0.28, alpha: 0.55).cgColor)
            c.setLineWidth(1.2)
            c.move(to: CGPoint(x: x, y: y))
            c.addLine(to: CGPoint(x: x + cos(a) * 18, y: y + sin(a) * 18))
            c.strokePath()
        }
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.4, ry: s * 0.3,
                 color: UIColor(red: 0.85, green: 0.75, blue: 0.45, alpha: 0.2))
    }

    /// Soft stall name plate face — wood with dark label wash.
    static let stallPlate: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.62, green: 0.48, blue: 0.32, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.38, ry: s * 0.22,
                 color: UIColor(red: 0.28, green: 0.22, blue: 0.14, alpha: 0.45))
        for i in 0..<2 {
            let y = s * (0.35 + CGFloat(i) * 0.22)
            c.setStrokeColor(UIColor(red: 0.2, green: 0.16, blue: 0.1, alpha: 0.5).cgColor)
            c.setLineWidth(4)
            c.move(to: CGPoint(x: s * 0.2, y: y))
            c.addLine(to: CGPoint(x: s * 0.8, y: y))
            c.strokePath()
        }
    }

    /// Soft garden soil — dry brown loam, never wet green.
    static let gardenSoil: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...22), ry: CGFloat.random(in: 4...16),
                     color: UIColor(red: CGFloat.random(in: 0.28...0.5),
                                    green: CGFloat.random(in: 0.2...0.35),
                                    blue: CGFloat.random(in: 0.1...0.22), alpha: 0.4))
        }
    }

    /// Soft terracotta pot wash — ranch clay, not pink plastic.
    static let terracottaPot: UIImage = image(size: 128) { c, s in
        c.setFillColor(UIColor(red: 0.72, green: 0.42, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        softBlob(c, x: s * 0.5, y: s * 0.3, rx: s * 0.4, ry: s * 0.2,
                 color: UIColor(red: 0.85, green: 0.55, blue: 0.38, alpha: 0.35))
        softBlob(c, x: s * 0.5, y: s * 0.75, rx: s * 0.4, ry: s * 0.2,
                 color: UIColor(red: 0.5, green: 0.28, blue: 0.18, alpha: 0.3))
        for i in 0..<4 {
            let y = CGFloat(i) * (s / 4)
            c.setStrokeColor(UIColor(red: 0.55, green: 0.3, blue: 0.2, alpha: 0.25).cgColor)
            c.setLineWidth(1.5)
            c.move(to: CGPoint(x: 0, y: y)); c.addLine(to: CGPoint(x: s, y: y)); c.strokePath()
        }
    }

    /// Soft crate wood — light ranch box planks.
    static let crateWood: UIImage = image(size: 256) { c, s in
        c.setFillColor(UIColor(red: 0.68, green: 0.55, blue: 0.36, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<5 {
            let y = CGFloat(i) * (s / 5)
            c.setStrokeColor(UIColor(red: 0.48, green: 0.36, blue: 0.22, alpha: 0.4).cgColor)
            c.setLineWidth(2)
            c.move(to: CGPoint(x: 0, y: y)); c.addLine(to: CGPoint(x: s, y: y + 1)); c.strokePath()
        }
        // Soft corner frame
        c.setStrokeColor(UIColor(red: 0.4, green: 0.3, blue: 0.18, alpha: 0.5).cgColor)
        c.setLineWidth(8)
        c.stroke(CGRect(x: 6, y: 6, width: s - 12, height: s - 12))
    }

    /// Soft dirt path ribbon with feathered edges — dry ranch path, not wet green.
    static let pathRibbon: UIImage = {
        let size = 512
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            softBlob(c, x: s * 0.5, y: s * 0.5, rx: s * 0.42, ry: s * 0.28,
                     color: UIColor(red: 0.72, green: 0.56, blue: 0.38, alpha: 0.85))
            for _ in 0..<30 {
                softBlob(c, x: CGFloat.random(in: s * 0.2...s * 0.8), y: CGFloat.random(in: s * 0.25...s * 0.75),
                         rx: CGFloat.random(in: 12...40), ry: CGFloat.random(in: 8...24),
                         color: UIColor(red: CGFloat.random(in: 0.55...0.78),
                                        green: CGFloat.random(in: 0.40...0.58),
                                        blue: CGFloat.random(in: 0.24...0.38), alpha: 0.35))
            }
        }
    }()
}
