import SpriteKit
import UIKit

/// High-res soft-brush primitives for painterly atlases (Horse Tales materials).
/// Prefer radial washes + feathered strokes — never hard 1px pixel speckles.
enum PainterlyBrush {
    static let atlasScale: CGFloat = 4

    static func makeRenderer(size: CGSize) -> UIGraphicsImageRenderer {
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = atlasScale
        format.preferredRange = .standard
        return UIGraphicsImageRenderer(size: size, format: format)
    }

    static func softBlob(_ cg: CGContext, center: CGPoint, rx: CGFloat, ry: CGFloat, color: UIColor) {
        let colors = [color.cgColor, color.withAlphaComponent(0).cgColor] as CFArray
        let locs: [CGFloat] = [0, 1]
        guard let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: locs) else { return }
        cg.saveGState()
        cg.addEllipse(in: CGRect(x: center.x - rx, y: center.y - ry, width: rx * 2, height: ry * 2))
        cg.clip()
        cg.drawRadialGradient(
            g,
            startCenter: center,
            startRadius: 0,
            endCenter: center,
            endRadius: max(rx, ry),
            options: []
        )
        cg.restoreGState()
    }

    static func softStroke(_ cg: CGContext, from: CGPoint, to: CGPoint, width: CGFloat, color: UIColor) {
        let dx = to.x - from.x
        let dy = to.y - from.y
        let len = max(1, hypot(dx, dy))
        let steps = max(8, Int(len / 2.5))
        let baseA = color.cgColor.alpha
        for i in 0...steps {
            let t = CGFloat(i) / CGFloat(steps)
            let p = CGPoint(x: from.x + dx * t, y: from.y + dy * t)
            let fade = 1 - abs(t - 0.5) * 0.4
            softBlob(cg, center: p, rx: width * 0.55, ry: width * 0.75, color: color.withAlphaComponent(baseA * fade))
        }
    }

    static func filledSoftPath(_ cg: CGContext, path: CGPath, color: UIColor, feather: CGFloat = 3) {
        cg.setAllowsAntialiasing(true)
        cg.setShouldAntialias(true)
        cg.saveGState()
        cg.setShadow(offset: .zero, blur: feather, color: color.withAlphaComponent(0.4).cgColor)
        cg.setFillColor(color.cgColor)
        cg.addPath(path)
        cg.fillPath()
        cg.restoreGState()
        cg.setFillColor(color.cgColor)
        cg.addPath(path)
        cg.fillPath()
    }

    static func layeredWash(_ cg: CGContext, rect: CGRect, base: UIColor, highlight: UIColor, shade: UIColor) {
        cg.setFillColor(base.cgColor)
        cg.fillEllipse(in: rect)
        softBlob(
            cg,
            center: CGPoint(x: rect.midX - rect.width * 0.12, y: rect.midY - rect.height * 0.18),
            rx: rect.width * 0.32,
            ry: rect.height * 0.22,
            color: highlight.withAlphaComponent(0.48)
        )
        softBlob(
            cg,
            center: CGPoint(x: rect.midX + rect.width * 0.08, y: rect.midY + rect.height * 0.22),
            rx: rect.width * 0.38,
            ry: rect.height * 0.28,
            color: shade.withAlphaComponent(0.38)
        )
    }

    static func bake(size: CGSize, draw: (CGContext, CGSize) -> Void) -> SKTexture {
        let image = makeRenderer(size: size).image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            cg.interpolationQuality = .high
            draw(cg, size)
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        tex.usesMipmaps = true
        return tex
    }
}
