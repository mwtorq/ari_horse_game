import SpriteKit
import UIKit

/// Soft anti-aliased painterly textures (Metal-friendly, cached once).
/// Always uses linear filtering — never nearest (avoids Minecraft blockiness).
enum TextureFactory {
    private static var cache: [String: SKTexture] = [:]

    static func softRect(color: SKColor, size: CGSize, corner: CGFloat = 8, key: String) -> SKTexture {
        if let hit = cache[key] { return hit }
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 3
        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        let image = renderer.image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            let rect = CGRect(origin: .zero, size: size).insetBy(dx: 1.5, dy: 1.5)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: corner)
            color.setFill()
            path.fill()
            // Soft cool rim highlight (no harsh outlines).
            cg.setFillColor(UIColor.white.withAlphaComponent(0.20).cgColor)
            let highlight = UIBezierPath(
                roundedRect: CGRect(x: 2, y: 2, width: size.width * 0.55, height: size.height * 0.32),
                cornerRadius: corner * 0.6
            )
            highlight.fill()
            // Soft lower shade for depth
            cg.setFillColor(UIColor(red: 0.12, green: 0.18, blue: 0.16, alpha: 0.12).cgColor)
            let shade = UIBezierPath(
                roundedRect: CGRect(
                    x: size.width * 0.08,
                    y: size.height * 0.62,
                    width: size.width * 0.84,
                    height: size.height * 0.28
                ),
                cornerRadius: corner * 0.5
            )
            shade.fill()
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    static func circle(color: SKColor, diameter: CGFloat, key: String) -> SKTexture {
        if let hit = cache[key] { return hit }
        let size = CGSize(width: diameter, height: diameter)
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 3
        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        let image = renderer.image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            let rect = CGRect(origin: .zero, size: size).insetBy(dx: 1, dy: 1)
            color.setFill()
            UIBezierPath(ovalIn: rect).fill()
            UIColor.white.withAlphaComponent(0.24).setFill()
            UIBezierPath(ovalIn: rect.insetBy(dx: diameter * 0.18, dy: diameter * 0.28)
                .offsetBy(dx: -diameter * 0.08, dy: -diameter * 0.1)).fill()
            UIColor(red: 0.1, green: 0.16, blue: 0.2, alpha: 0.14).setFill()
            UIBezierPath(ovalIn: rect.insetBy(dx: diameter * 0.12, dy: diameter * 0.45)
                .offsetBy(dx: diameter * 0.04, dy: diameter * 0.22)).fill()
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    /// Soft elliptical ground shadow for depth under horses / props.
    static func softShadow(size: CGSize = CGSize(width: 160, height: 36)) -> SKTexture {
        let key = "soft-shadow-v4-\(Int(size.width))x\(Int(size.height))"
        if let hit = cache[key] { return hit }
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 3
        let image = UIGraphicsImageRenderer(size: size, format: format).image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            let colors = [
                UIColor(red: 0.12, green: 0.22, blue: 0.18, alpha: 0.32).cgColor,
                UIColor(red: 0.12, green: 0.22, blue: 0.18, alpha: 0.0).cgColor
            ] as CFArray
            let locs: [CGFloat] = [0, 1]
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: locs) {
                let center = CGPoint(x: size.width / 2, y: size.height / 2)
                cg.drawRadialGradient(
                    g,
                    startCenter: center,
                    startRadius: 0,
                    endCenter: center,
                    endRadius: max(size.width, size.height) * 0.5,
                    options: []
                )
            }
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    /// Painterly meadow grass — soft blobs + blades, always linear-filtered.
    static func grassTile(seed: UInt64) -> SKTexture {
        let key = "grass-v4-\(seed)"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: 160, height: 160)
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = true
        format.scale = 3
        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        var rng = SeededRNG(seed: seed)
        let image = renderer.image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            Theme.grassLight.setFill()
            UIBezierPath(rect: CGRect(origin: .zero, size: size)).fill()
            // Soft meadow patches (not pixel blocks)
            for _ in 0..<18 {
                let x = CGFloat(rng.nextUnit()) * size.width
                let y = CGFloat(rng.nextUnit()) * size.height
                let w = 28 + CGFloat(rng.nextUnit()) * 42
                let h = 18 + CGFloat(rng.nextUnit()) * 28
                Theme.grassMid.withAlphaComponent(0.22 + rng.nextUnit() * 0.28).setFill()
                UIBezierPath(ovalIn: CGRect(x: x, y: y, width: w, height: h)).fill()
            }
            for _ in 0..<10 {
                let x = CGFloat(rng.nextUnit()) * size.width
                let y = CGFloat(rng.nextUnit()) * size.height
                let w = 20 + CGFloat(rng.nextUnit()) * 36
                let h = 14 + CGFloat(rng.nextUnit()) * 22
                Theme.grassDark.withAlphaComponent(0.12 + rng.nextUnit() * 0.18).setFill()
                UIBezierPath(ovalIn: CGRect(x: x, y: y, width: w, height: h)).fill()
            }
            // Soft blade strokes
            for _ in 0..<36 {
                let x = CGFloat(rng.nextUnit()) * size.width
                let y = CGFloat(rng.nextUnit()) * size.height
                let h = 8 + CGFloat(rng.nextUnit()) * 14
                let path = UIBezierPath()
                path.move(to: CGPoint(x: x, y: y + h))
                path.addQuadCurve(
                    to: CGPoint(x: x + CGFloat(rng.nextUnit()) * 4 - 1, y: y),
                    controlPoint: CGPoint(x: x + 3, y: y + h * 0.45)
                )
                path.addQuadCurve(
                    to: CGPoint(x: x + 2.2, y: y + h),
                    controlPoint: CGPoint(x: x + 4, y: y + h * 0.5)
                )
                path.close()
                Theme.grassDark.withAlphaComponent(0.28 + rng.nextUnit() * 0.35).setFill()
                path.fill()
            }
            // Occasional sage wildflower (ranch neutrals — cream / soft blue, not pink)
            for _ in 0..<4 {
                let x = CGFloat(rng.nextUnit()) * size.width
                let y = CGFloat(rng.nextUnit()) * size.height
                let flower = rng.nextUnit() > 0.5
                    ? UIColor(red: 0.92, green: 0.90, blue: 0.78, alpha: 0.7)
                    : UIColor(red: 0.62, green: 0.74, blue: 0.86, alpha: 0.55)
                flower.setFill()
                UIBezierPath(ovalIn: CGRect(x: x, y: y, width: 3.5, height: 3.5)).fill()
            }
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    static func softPath(length: CGFloat = 128, width: CGFloat = 36) -> SKTexture {
        let key = "path-v4-\(Int(length))x\(Int(width))"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: length, height: width)
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 3
        let image = UIGraphicsImageRenderer(size: size, format: format).image { ctx in
            let cg = ctx.cgContext
            cg.setAllowsAntialiasing(true)
            cg.setShouldAntialias(true)
            let rect = CGRect(origin: .zero, size: size).insetBy(dx: 1, dy: 1)
            Theme.path.setFill()
            UIBezierPath(roundedRect: rect, cornerRadius: width * 0.4).fill()
            Theme.pathShade.withAlphaComponent(0.28).setFill()
            UIBezierPath(roundedRect: CGRect(x: 4, y: width * 0.55, width: length - 8, height: width * 0.28), cornerRadius: 6).fill()
            UIColor.white.withAlphaComponent(0.12).setFill()
            UIBezierPath(roundedRect: CGRect(x: 6, y: 4, width: length * 0.5, height: width * 0.28), cornerRadius: 5).fill()
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }
}

private struct SeededRNG {
    private var state: UInt64
    init(seed: UInt64) { state = seed == 0 ? 0xA5A5_5A5A : seed }
    mutating func next() -> UInt64 {
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return state
    }
    mutating func nextUnit() -> CGFloat {
        CGFloat(next() % 10_000) / 10_000
    }
}
