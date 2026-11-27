import SpriteKit
import UIKit

/// High-res painterly materials. Always linear + mipmaps — never nearest (kills Minecraft look).
enum TextureFactory {
    private static var cache: [String: SKTexture] = [:]

    static func softRect(color: SKColor, size: CGSize, corner: CGFloat = 8, key: String) -> SKTexture {
        if let hit = cache[key] { return hit }
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            let rect = CGRect(origin: .zero, size: sz).insetBy(dx: 1.5, dy: 1.5)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: corner)
            cg.setFillColor(color.cgColor)
            cg.addPath(path.cgPath)
            cg.fillPath()
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.35, y: sz.height * 0.28),
                rx: sz.width * 0.35,
                ry: sz.height * 0.22,
                color: UIColor.white.withAlphaComponent(0.22)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.55, y: sz.height * 0.72),
                rx: sz.width * 0.4,
                ry: sz.height * 0.25,
                color: UIColor(red: 0.12, green: 0.18, blue: 0.16, alpha: 0.16)
            )
        }
        cache[key] = tex
        return tex
    }

    static func circle(color: SKColor, diameter: CGFloat, key: String) -> SKTexture {
        if let hit = cache[key] { return hit }
        let size = CGSize(width: diameter, height: diameter)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            let rect = CGRect(origin: .zero, size: sz).insetBy(dx: 1, dy: 1)
            PainterlyBrush.layeredWash(
                cg,
                rect: rect,
                base: UIColor(cgColor: color.cgColor),
                highlight: UIColor.white,
                shade: UIColor(red: 0.1, green: 0.16, blue: 0.2, alpha: 1)
            )
        }
        cache[key] = tex
        return tex
    }

    static func softShadow(size: CGSize = CGSize(width: 200, height: 48)) -> SKTexture {
        let key = "soft-shadow-v5-\(Int(size.width))x\(Int(size.height))"
        if let hit = cache[key] { return hit }
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width / 2, y: sz.height / 2),
                rx: sz.width * 0.48,
                ry: sz.height * 0.42,
                color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.42)
            )
        }
        cache[key] = tex
        return tex
    }

    /// Large seamless meadow atlas (browser-grade soft materials). Seeded washes, no pixel grid.
    static func meadowAtlas(seed: UInt64 = 42) -> SKTexture {
        let key = "meadow-atlas-v5-\(seed)"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: 512, height: 512)
        var rng = SeededRNG(seed: seed)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            // Base sage meadow wash
            let baseColors = [
                UIColor(red: 0.48, green: 0.68, blue: 0.40, alpha: 1).cgColor,
                UIColor(red: 0.40, green: 0.62, blue: 0.36, alpha: 1).cgColor,
                UIColor(red: 0.52, green: 0.72, blue: 0.42, alpha: 1).cgColor
            ] as CFArray
            let locs: [CGFloat] = [0, 0.55, 1]
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: baseColors, locations: locs) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 0, y: sz.height), options: [])
            }
            // Soft overlapping meadow blobs (tiling-friendly centers)
            for _ in 0..<55 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let rx = 36 + CGFloat(rng.nextUnit()) * 70
                let ry = 24 + CGFloat(rng.nextUnit()) * 50
                let greens: [UIColor] = [
                    UIColor(red: 0.34, green: 0.58, blue: 0.32, alpha: 0.35),
                    UIColor(red: 0.44, green: 0.70, blue: 0.38, alpha: 0.30),
                    UIColor(red: 0.28, green: 0.50, blue: 0.28, alpha: 0.28),
                    UIColor(red: 0.55, green: 0.72, blue: 0.40, alpha: 0.22)
                ]
                PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y), rx: rx, ry: ry, color: greens[Int(rng.next() % 4)])
                // wrap stubs for seam softness
                if x < rx { PainterlyBrush.softBlob(cg, center: CGPoint(x: x + sz.width, y: y), rx: rx, ry: ry, color: greens[0]) }
                if x > sz.width - rx { PainterlyBrush.softBlob(cg, center: CGPoint(x: x - sz.width, y: y), rx: rx, ry: ry, color: greens[1]) }
            }
            // Soft blade strokes (painterly, not Minecraft sticks)
            for _ in 0..<90 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let h = 10 + CGFloat(rng.nextUnit()) * 18
                let lean = CGFloat(rng.nextUnit()) * 6 - 3
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: x, y: y),
                    to: CGPoint(x: x + lean, y: y - h),
                    width: 1.8 + CGFloat(rng.nextUnit()) * 1.6,
                    color: UIColor(red: 0.22, green: 0.42, blue: 0.24, alpha: 0.28 + rng.nextUnit() * 0.25)
                )
            }
            // Cream / soft-blue wildflowers (ranch neutrals — never pink)
            for _ in 0..<14 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let cream = rng.nextUnit() > 0.45
                let col = cream
                    ? UIColor(red: 0.92, green: 0.90, blue: 0.78, alpha: 0.55)
                    : UIColor(red: 0.62, green: 0.74, blue: 0.86, alpha: 0.45)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y), rx: 2.8, ry: 2.4, color: col)
            }
        }
        cache[key] = tex
        return tex
    }

    /// Legacy name used by older call sites — redirects to soft meadow atlas tile.
    static func grassTile(seed: UInt64) -> SKTexture {
        meadowAtlas(seed: seed)
    }

    static func softPath(length: CGFloat = 160, width: CGFloat = 40) -> SKTexture {
        let key = "path-v5-\(Int(length))x\(Int(width))"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: length, height: width)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            let rect = CGRect(origin: .zero, size: sz).insetBy(dx: 1, dy: 1)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: width * 0.42)
            cg.setFillColor(UIColor(cgColor: Theme.path.cgColor).cgColor)
            cg.addPath(path.cgPath)
            cg.fillPath()
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.35, y: sz.height * 0.35),
                rx: sz.width * 0.35,
                ry: sz.height * 0.28,
                color: UIColor.white.withAlphaComponent(0.14)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.55, y: sz.height * 0.7),
                rx: sz.width * 0.4,
                ry: sz.height * 0.22,
                color: UIColor(cgColor: Theme.pathShade.cgColor).withAlphaComponent(0.35)
            )
        }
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
