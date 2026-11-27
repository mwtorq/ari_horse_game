import UIKit
import SceneKit

/// Procedural painterly textures — Horse Tales soft washes, no pink.
enum TextureFactory3D {
    static func image(size: Int = 512, draw: (CGContext, CGFloat) -> Void) -> UIImage {
        let s = CGFloat(size)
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

    static let grass: UIImage = image(size: 768) { c, s in
        c.setFillColor(UIColor(red: 0.40, green: 0.56, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        // Soft painted meadow washes — greens + brown noise (never voxel tiles)
        for _ in 0..<180 {
            let x = CGFloat.random(in: 0...s)
            let y = CGFloat.random(in: 0...s)
            let col = UIColor(
                red: CGFloat.random(in: 0.28...0.58),
                green: CGFloat.random(in: 0.48...0.76),
                blue: CGFloat.random(in: 0.16...0.36),
                alpha: CGFloat.random(in: 0.20...0.48)
            )
            softBlob(c, x: x, y: y, rx: CGFloat.random(in: 18...60), ry: CGFloat.random(in: 12...42), color: col)
        }
        for _ in 0..<55 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 22...55), ry: CGFloat.random(in: 14...34),
                     color: UIColor(red: 0.58, green: 0.50, blue: 0.28, alpha: 0.16))
        }
        // Soft fine grain — not hard blade rectangles
        for _ in 0..<500 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 2...6), ry: CGFloat.random(in: 1...4),
                     color: UIColor(
                        red: CGFloat.random(in: 0.25...0.50),
                        green: CGFloat.random(in: 0.45...0.70),
                        blue: CGFloat.random(in: 0.14...0.30),
                        alpha: 0.22
                     ))
        }
    }

    /// Soft alpha grass clump billboard — organic silhouette (HARD BAN: solid prism blades).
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
            for _ in 0..<26 {
                let lean = CGFloat.random(in: -0.5...0.5)
                let h = s * CGFloat.random(in: 0.35...0.9)
                let w = CGFloat.random(in: 3...8)
                let x0 = cx + CGFloat.random(in: -s * 0.28...s * 0.28)
                c.saveGState()
                c.translateBy(x: x0, y: baseY)
                c.rotate(by: lean)
                let r = CGFloat.random(in: 0.28...0.50)
                let g = CGFloat.random(in: 0.45...0.70)
                let b = CGFloat.random(in: 0.14...0.28)
                let colors = [
                    UIColor(red: r, green: g, blue: b, alpha: 0).cgColor,
                    UIColor(red: r, green: g, blue: b, alpha: 0.7).cgColor,
                    UIColor(red: r, green: g, blue: b, alpha: 0).cgColor,
                ] as CFArray
                let space = CGColorSpaceCreateDeviceRGB()
                if let grad = CGGradient(colorsSpace: space, colors: colors, locations: [0, 0.45, 1]) {
                    c.addEllipse(in: CGRect(x: -w * 0.5, y: -h, width: w, height: h))
                    c.clip()
                    c.drawLinearGradient(grad, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: -h), options: [])
                }
                c.restoreGState()
            }
            softBlob(c, x: cx, y: baseY - 8, rx: s * 0.32, ry: s * 0.12,
                     color: UIColor(red: 0.35, green: 0.50, blue: 0.22, alpha: 0.35))
        }
    }()

    static let dirt: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.72, green: 0.58, blue: 0.40, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for _ in 0..<120 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 10...40), ry: CGFloat.random(in: 8...28),
                     color: UIColor(red: CGFloat.random(in: 0.55...0.78), green: CGFloat.random(in: 0.42...0.62),
                                    blue: CGFloat.random(in: 0.28...0.45), alpha: 0.35))
        }
    }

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
        c.setFillColor(UIColor(red: 0.72, green: 0.38, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let boardW = s / 12
        for i in 0..<12 {
            let x = CGFloat(i) * boardW
            c.setFillColor(UIColor(red: 0.68 + CGFloat(i % 3) * 0.04, green: 0.32 + CGFloat(i % 2) * 0.03, blue: 0.22, alpha: 1).cgColor)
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

    static let sky: UIImage = image(size: 512) { c, s in
        let space = CGColorSpaceCreateDeviceRGB()
        // Softer Horse Tales sky — deeper blue aloft, warm haze at horizon (not blown white)
        let top = UIColor(red: 0.28, green: 0.52, blue: 0.82, alpha: 1).cgColor
        let mid = UIColor(red: 0.48, green: 0.70, blue: 0.90, alpha: 1).cgColor
        let bot = UIColor(red: 0.86, green: 0.82, blue: 0.72, alpha: 1).cgColor
        if let g = CGGradient(colorsSpace: space, colors: [top, mid, bot] as CFArray, locations: [0, 0.42, 1]) {
            c.drawLinearGradient(g, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: s), options: [])
        }
        for _ in 0..<12 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: s * 0.08...s * 0.42),
                     rx: CGFloat.random(in: 40...95), ry: CGFloat.random(in: 16...36),
                     color: UIColor(red: 0.92, green: 0.94, blue: 0.96, alpha: 0.38))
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
        image(size: 256) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            base.getRed(&r, green: &g, blue: &b, alpha: &a)
            for _ in 0..<80 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 8...28), ry: CGFloat.random(in: 6...20),
                         color: UIColor(red: max(0, r - 0.08), green: max(0, g - 0.06), blue: max(0, b - 0.04), alpha: 0.25))
            }
            for _ in 0..<40 {
                softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                         rx: CGFloat.random(in: 6...18), ry: CGFloat.random(in: 5...14),
                         color: UIColor(red: min(1, r + 0.1), green: min(1, g + 0.08), blue: min(1, b + 0.05), alpha: 0.2))
            }
        }
    }
}
