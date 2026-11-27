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
        c.setFillColor(UIColor(red: 0.42, green: 0.62, blue: 0.28, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        // Soft meadow washes
        for _ in 0..<90 {
            let x = CGFloat.random(in: 0...s)
            let y = CGFloat.random(in: 0...s)
            let col = UIColor(
                red: CGFloat.random(in: 0.35...0.55),
                green: CGFloat.random(in: 0.55...0.75),
                blue: CGFloat.random(in: 0.20...0.38),
                alpha: CGFloat.random(in: 0.18...0.45)
            )
            softBlob(c, x: x, y: y, rx: CGFloat.random(in: 18...55), ry: CGFloat.random(in: 12...40), color: col)
        }
        // Blade strokes
        c.setLineCap(.round)
        for _ in 0..<400 {
            let x = CGFloat.random(in: 0...s)
            let y = CGFloat.random(in: 0...s)
            c.setStrokeColor(UIColor(
                red: CGFloat.random(in: 0.28...0.50),
                green: CGFloat.random(in: 0.48...0.72),
                blue: CGFloat.random(in: 0.16...0.32),
                alpha: 0.55
            ).cgColor)
            c.setLineWidth(CGFloat.random(in: 0.8...2.2))
            c.move(to: CGPoint(x: x, y: y))
            c.addQuadCurve(to: CGPoint(x: x + CGFloat.random(in: -4...4), y: y - CGFloat.random(in: 8...22)),
                           control: CGPoint(x: x + CGFloat.random(in: -6...6), y: y - 6))
            c.strokePath()
        }
    }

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
        c.setFillColor(UIColor(red: 0.55, green: 0.38, blue: 0.24, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        for i in 0..<28 {
            let y = CGFloat(i) * (s / 28) + CGFloat.random(in: -2...2)
            c.setStrokeColor(UIColor(red: 0.42, green: 0.28, blue: 0.16, alpha: 0.45).cgColor)
            c.setLineWidth(CGFloat.random(in: 1.5...4))
            c.move(to: CGPoint(x: 0, y: y))
            c.addCurve(to: CGPoint(x: s, y: y + CGFloat.random(in: -6...6)),
                       control1: CGPoint(x: s * 0.33, y: y + CGFloat.random(in: -8...8)),
                       control2: CGPoint(x: s * 0.66, y: y + CGFloat.random(in: -8...8)))
            c.strokePath()
        }
        for _ in 0..<40 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: 0...s),
                     rx: CGFloat.random(in: 6...20), ry: CGFloat.random(in: 4...12),
                     color: UIColor(white: CGFloat.random(in: 0.1...0.3), alpha: 0.12))
        }
    }

    static let barnSiding: UIImage = image(size: 512) { c, s in
        c.setFillColor(UIColor(red: 0.62, green: 0.28, blue: 0.22, alpha: 1).cgColor)
        c.fill(CGRect(x: 0, y: 0, width: s, height: s))
        let boardW = s / 10
        for i in 0..<10 {
            let x = CGFloat(i) * boardW
            c.setFillColor(UIColor(red: 0.58 + CGFloat(i % 3) * 0.03, green: 0.24, blue: 0.18, alpha: 1).cgColor)
            c.fill(CGRect(x: x + 1, y: 0, width: boardW - 2, height: s))
            c.setStrokeColor(UIColor(red: 0.40, green: 0.16, blue: 0.12, alpha: 0.55).cgColor)
            c.setLineWidth(2)
            c.move(to: CGPoint(x: x, y: 0))
            c.addLine(to: CGPoint(x: x, y: s))
            c.strokePath()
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
        let top = UIColor(red: 0.42, green: 0.70, blue: 0.95, alpha: 1).cgColor
        let mid = UIColor(red: 0.62, green: 0.84, blue: 0.98, alpha: 1).cgColor
        let bot = UIColor(red: 0.88, green: 0.93, blue: 0.98, alpha: 1).cgColor
        if let g = CGGradient(colorsSpace: space, colors: [top, mid, bot] as CFArray, locations: [0, 0.45, 1]) {
            c.drawLinearGradient(g, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: s), options: [])
        }
        // Soft clouds
        for _ in 0..<12 {
            softBlob(c, x: CGFloat.random(in: 0...s), y: CGFloat.random(in: s * 0.05...s * 0.45),
                     rx: CGFloat.random(in: 40...100), ry: CGFloat.random(in: 18...40),
                     color: UIColor(white: 1, alpha: 0.55))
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
