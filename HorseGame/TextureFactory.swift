import SpriteKit
import UIKit

/// Generates and caches soft painterly textures once (Metal-friendly, no per-frame drawing).
enum TextureFactory {
    private static var cache: [String: SKTexture] = [:]

    static func softRect(color: SKColor, size: CGSize, corner: CGFloat = 8, key: String) -> SKTexture {
        if let hit = cache[key] { return hit }
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 2
        let drawSize = MetalTextureLimit.clampRendererSize(size, scale: format.scale)
        let renderer = UIGraphicsImageRenderer(size: drawSize, format: format)
        let image = renderer.image { ctx in
            let cg = ctx.cgContext
            let rect = CGRect(origin: .zero, size: drawSize).insetBy(dx: 1, dy: 1)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: corner)
            color.setFill()
            path.fill()
            // Soft cool highlight (no harsh outlines).
            cg.setFillColor(UIColor.white.withAlphaComponent(0.18).cgColor)
            let highlight = UIBezierPath(
                roundedRect: CGRect(x: 2, y: 2, width: drawSize.width * 0.55, height: drawSize.height * 0.35),
                cornerRadius: corner * 0.6
            )
            highlight.fill()
        }
        let tex = SKTexture(image: MetalTextureLimit.clampImage(image))
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    static func circle(color: SKColor, diameter: CGFloat, key: String) -> SKTexture {
        if let hit = cache[key] { return hit }
        let size = CGSize(width: diameter, height: diameter)
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = false
        format.scale = 2
        let drawSize = MetalTextureLimit.clampRendererSize(size, scale: format.scale)
        let renderer = UIGraphicsImageRenderer(size: drawSize, format: format)
        let image = renderer.image { _ in
            let rect = CGRect(origin: .zero, size: drawSize).insetBy(dx: 1, dy: 1)
            color.setFill()
            UIBezierPath(ovalIn: rect).fill()
            UIColor.white.withAlphaComponent(0.22).setFill()
            UIBezierPath(ovalIn: rect.insetBy(dx: drawSize.width * 0.18, dy: drawSize.height * 0.28)
                .offsetBy(dx: -drawSize.width * 0.08, dy: -drawSize.height * 0.1)).fill()
        }
        let tex = SKTexture(image: MetalTextureLimit.clampImage(image))
        tex.filteringMode = .linear
        cache[key] = tex
        return tex
    }

    static func grassTile(seed: UInt64) -> SKTexture {
        let key = "grass-\(seed)"
        if let hit = cache[key] { return hit }
        let size = MetalTextureLimit.clampSize(CGSize(width: 128, height: 128))
        let format = UIGraphicsImageRendererFormat.default()
        format.opaque = true
        format.scale = 1
        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        var rng = SeededRNG(seed: seed)
        let image = renderer.image { _ in
            Theme.grassLight.setFill()
            UIBezierPath(rect: CGRect(origin: .zero, size: size)).fill()
            for _ in 0..<48 {
                let x = CGFloat(rng.nextUnit()) * size.width
                let y = CGFloat(rng.nextUnit()) * size.height
                let w = 2 + CGFloat(rng.nextUnit()) * 3
                let h = 6 + CGFloat(rng.nextUnit()) * 10
                Theme.grassDark.withAlphaComponent(0.35 + rng.nextUnit() * 0.35).setFill()
                UIBezierPath(roundedRect: CGRect(x: x, y: y, width: w, height: h), cornerRadius: 1).fill()
            }
        }
        let tex = SKTexture(image: image)
        tex.filteringMode = SKTextureFilteringMode.nearest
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
