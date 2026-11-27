import SpriteKit
import UIKit

/// High-res painterly materials. Always linear + mipmaps — never nearest (kills Minecraft look).
enum TextureFactory {
    private static var cache: [String: SKTexture] = [:]

    static func softRect(color: SKColor, size: CGSize, corner: CGFloat = 8, key: String) -> SKTexture {
        let cacheKey = "\(key)-wash6"
        if let hit = cache[cacheKey] { return hit }
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            let rect = CGRect(origin: .zero, size: sz).insetBy(dx: 1.5, dy: 1.5)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: corner)
            cg.setFillColor(color.cgColor)
            cg.addPath(path.cgPath)
            cg.fillPath()
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.32, y: sz.height * 0.28),
                rx: sz.width * 0.38,
                ry: sz.height * 0.24,
                color: UIColor.white.withAlphaComponent(0.24)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.58, y: sz.height * 0.70),
                rx: sz.width * 0.42,
                ry: sz.height * 0.26,
                color: UIColor(red: 0.12, green: 0.18, blue: 0.16, alpha: 0.18)
            )
            // Soft edge vignette so rects never read as hard cards
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.5, y: sz.height * 0.5),
                rx: sz.width * 0.55,
                ry: sz.height * 0.55,
                color: UIColor(red: 0.10, green: 0.16, blue: 0.14, alpha: 0.06)
            )
        }
        cache[cacheKey] = tex
        return tex
    }

    static func circle(color: SKColor, diameter: CGFloat, key: String) -> SKTexture {
        let cacheKey = "\(key)-v6"
        if let hit = cache[cacheKey] { return hit }
        let size = CGSize(width: diameter, height: diameter)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            let rect = CGRect(origin: .zero, size: sz).insetBy(dx: 1, dy: 1)
            let base = UIColor(cgColor: color.cgColor)
            PainterlyBrush.layeredWash(
                cg,
                rect: rect,
                base: base,
                highlight: UIColor.white,
                shade: UIColor(red: 0.08, green: 0.18, blue: 0.28, alpha: 1)
            )
            // Soft specular skim (pond / well water)
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.38, y: sz.height * 0.32),
                rx: sz.width * 0.28,
                ry: sz.height * 0.14,
                color: UIColor.white.withAlphaComponent(0.28)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.62, y: sz.height * 0.62),
                rx: sz.width * 0.22,
                ry: sz.height * 0.16,
                color: UIColor(red: 0.12, green: 0.28, blue: 0.38, alpha: 0.22)
            )
        }
        cache[cacheKey] = tex
        return tex
    }

    static func softShadow(size: CGSize = CGSize(width: 200, height: 48)) -> SKTexture {
        let key = "soft-shadow-v9-\(Int(size.width))x\(Int(size.height))"
        if let hit = cache[key] { return hit }
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            // Soft elongated contact shadow (never stamp) — cool sage + faint cool rim
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.48, y: sz.height * 0.52),
                rx: sz.width * 0.52,
                ry: sz.height * 0.42,
                color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.36)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.64, y: sz.height * 0.48),
                rx: sz.width * 0.34,
                ry: sz.height * 0.28,
                color: UIColor(red: 0.08, green: 0.14, blue: 0.18, alpha: 0.24)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.32, y: sz.height * 0.50),
                rx: sz.width * 0.26,
                ry: sz.height * 0.24,
                color: UIColor(red: 0.12, green: 0.16, blue: 0.14, alpha: 0.18)
            )
            // Soft outer feather wash + trailing lobe (gallop stretch cue)
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.50, y: sz.height * 0.56),
                rx: sz.width * 0.44,
                ry: sz.height * 0.22,
                color: UIColor(red: 0.10, green: 0.16, blue: 0.18, alpha: 0.11)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.72, y: sz.height * 0.54),
                rx: sz.width * 0.18,
                ry: sz.height * 0.16,
                color: UIColor(red: 0.08, green: 0.14, blue: 0.18, alpha: 0.08)
            )
        }
        cache[key] = tex
        return tex
    }

    /// Large seamless meadow atlas — match web `materials.ts` grass (ochre/sage/cream, never flat lime).
    static func meadowAtlas(seed: UInt64 = 42) -> SKTexture {
        let key = "meadow-atlas-v12-\(seed)"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: 768, height: 768)
        var rng = SeededRNG(seed: seed)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            // Ochre ranch base (browser RANCH.meadow / #a89858)
            cg.setFillColor(UIColor(red: 0.65, green: 0.59, blue: 0.34, alpha: 1).cgColor)
            cg.fill(CGRect(origin: .zero, size: sz))

            func wrapBlob(x: CGFloat, y: CGFloat, rx: CGFloat, ry: CGFloat, color: UIColor) {
                PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y), rx: rx, ry: ry, color: color)
                if x < rx { PainterlyBrush.softBlob(cg, center: CGPoint(x: x + sz.width, y: y), rx: rx, ry: ry, color: color) }
                if x > sz.width - rx { PainterlyBrush.softBlob(cg, center: CGPoint(x: x - sz.width, y: y), rx: rx, ry: ry, color: color) }
                if y < ry { PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y + sz.height), rx: rx, ry: ry, color: color) }
                if y > sz.height - ry { PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y - sz.height), rx: rx, ry: ry, color: color) }
            }

            // Gold / ochre value drifts
            for _ in 0..<62 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 52 + CGFloat(rng.nextUnit()) * 68,
                    ry: 44 + CGFloat(rng.nextUnit()) * 56,
                    color: UIColor(red: 0.75 + rng.nextUnit() * 0.15, green: 0.58 + rng.nextUnit() * 0.15, blue: 0.28 + rng.nextUnit() * 0.12, alpha: 0.14 + rng.nextUnit() * 0.08)
                )
            }
            // Cool sage hollows
            for _ in 0..<50 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 44 + CGFloat(rng.nextUnit()) * 56,
                    ry: 36 + CGFloat(rng.nextUnit()) * 50,
                    color: UIColor(red: 0.38 + rng.nextUnit() * 0.12, green: 0.48 + rng.nextUnit() * 0.12, blue: 0.28 + rng.nextUnit() * 0.08, alpha: 0.12 + rng.nextUnit() * 0.08)
                )
            }
            // Cream sun-warmed patches (blatant painterly)
            for _ in 0..<48 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 55 + CGFloat(rng.nextUnit()) * 75,
                    ry: 46 + CGFloat(rng.nextUnit()) * 64,
                    color: UIColor(red: 0.88 + rng.nextUnit() * 0.08, green: 0.78 + rng.nextUnit() * 0.10, blue: 0.45 + rng.nextUnit() * 0.15, alpha: 0.10 + rng.nextUnit() * 0.08)
                )
            }
            // Mid soft variation
            for _ in 0..<145 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 12 + CGFloat(rng.nextUnit()) * 24,
                    ry: 10 + CGFloat(rng.nextUnit()) * 18,
                    color: UIColor(red: 0.50 + rng.nextUnit() * 0.15, green: 0.58 + rng.nextUnit() * 0.12, blue: 0.28 + rng.nextUnit() * 0.10, alpha: 0.08 + rng.nextUnit() * 0.06)
                )
            }
            // Dense faint blade strokes — meadow grain, not noise
            for _ in 0..<580 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let len = 6 + CGFloat(rng.nextUnit()) * 16
                let lean = CGFloat(rng.nextUnit()) * 8 - 4.0
                let dark = rng.nextUnit() < 0.5
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: x, y: y),
                    to: CGPoint(x: x + lean, y: y - len),
                    width: 0.9 + CGFloat(rng.nextUnit()) * 1.5,
                    color: dark
                        ? UIColor(red: 0.22, green: 0.32, blue: 0.16, alpha: 0.09 + rng.nextUnit() * 0.08)
                        : UIColor(red: 0.74, green: 0.68, blue: 0.32, alpha: 0.08 + rng.nextUnit() * 0.07)
                )
            }
            // Soft taller seed-head blades (Horse Tales meadow silhouette)
            for _ in 0..<58 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let len = 14 + CGFloat(rng.nextUnit()) * 18
                let lean = CGFloat(rng.nextUnit()) * 6 - 3.0
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: x, y: y),
                    to: CGPoint(x: x + lean, y: y - len),
                    width: 1.2 + CGFloat(rng.nextUnit()) * 1.0,
                    color: UIColor(red: 0.40, green: 0.48, blue: 0.24, alpha: 0.10 + rng.nextUnit() * 0.06)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: x + lean, y: y - len),
                    rx: 2.0 + CGFloat(rng.nextUnit()) * 1.5,
                    ry: 1.5 + CGFloat(rng.nextUnit()) * 1.2,
                    color: UIColor(red: 0.72, green: 0.62, blue: 0.30, alpha: 0.18 + rng.nextUnit() * 0.10)
                )
            }
            // Soft shadow swales (Horse Tales ground depth)
            for _ in 0..<26 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 70 + CGFloat(rng.nextUnit()) * 90,
                    ry: 28 + CGFloat(rng.nextUnit()) * 36,
                    color: UIColor(red: 0.28, green: 0.32, blue: 0.20, alpha: 0.06 + rng.nextUnit() * 0.05)
                )
            }
            // Clover / buttercup flecks (cream + soft gold — no pink)
            for _ in 0..<140 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let roll = rng.nextUnit()
                let color: UIColor
                if roll < 0.42 {
                    color = UIColor(red: 1.0, green: 0.98, blue: 0.86, alpha: 0.30 + rng.nextUnit() * 0.14)
                } else if roll < 0.78 {
                    color = UIColor(red: 0.90, green: 0.72, blue: 0.32, alpha: 0.24 + rng.nextUnit() * 0.12)
                } else {
                    color = UIColor(red: 0.78, green: 0.55, blue: 0.28, alpha: 0.20 + rng.nextUnit() * 0.10) // soft ochre bloom
                }
                wrapBlob(
                    x: x, y: y,
                    rx: 1.8 + CGFloat(rng.nextUnit()) * 2.6,
                    ry: 1.6 + CGFloat(rng.nextUnit()) * 2.4,
                    color: color
                )
            }
            // Soft worn dirt patches (path-adjacent ranch feel)
            for _ in 0..<22 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 28 + CGFloat(rng.nextUnit()) * 40,
                    ry: 14 + CGFloat(rng.nextUnit()) * 22,
                    color: UIColor(red: 0.58, green: 0.48, blue: 0.32, alpha: 0.07 + rng.nextUnit() * 0.05)
                )
            }
            // Soft moss freckles near cool hollows
            for _ in 0..<34 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 8 + CGFloat(rng.nextUnit()) * 14,
                    ry: 6 + CGFloat(rng.nextUnit()) * 10,
                    color: UIColor(red: 0.32, green: 0.46, blue: 0.28, alpha: 0.08 + rng.nextUnit() * 0.06)
                )
            }
            // Soft pebble scatter for ranch grit
            for _ in 0..<30 {
                wrapBlob(
                    x: CGFloat(rng.nextUnit()) * sz.width,
                    y: CGFloat(rng.nextUnit()) * sz.height,
                    rx: 2.0 + CGFloat(rng.nextUnit()) * 2.5,
                    ry: 1.6 + CGFloat(rng.nextUnit()) * 2.0,
                    color: UIColor(red: 0.55, green: 0.48, blue: 0.38, alpha: 0.16 + rng.nextUnit() * 0.10)
                )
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
        let key = "path-v12-\(Int(length))x\(Int(width))"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: length, height: width)
        var rng = SeededRNG(seed: 77)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            let rect = CGRect(origin: .zero, size: sz).insetBy(dx: 1, dy: 1)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: width * 0.42)
            // Web dirt base #b48a5c
            cg.setFillColor(UIColor(red: 0.72, green: 0.55, blue: 0.36, alpha: 1).cgColor)
            cg.addPath(path.cgPath)
            cg.fillPath()
            // Soft twin wheel / hoof ruts
            PainterlyBrush.softStroke(
                cg,
                from: CGPoint(x: sz.width * 0.05, y: sz.height * 0.38),
                to: CGPoint(x: sz.width * 0.95, y: sz.height * 0.36),
                width: sz.height * 0.19,
                color: UIColor(red: 0.48, green: 0.34, blue: 0.22, alpha: 0.36)
            )
            PainterlyBrush.softStroke(
                cg,
                from: CGPoint(x: sz.width * 0.05, y: sz.height * 0.64),
                to: CGPoint(x: sz.width * 0.95, y: sz.height * 0.66),
                width: sz.height * 0.17,
                color: UIColor(red: 0.48, green: 0.34, blue: 0.22, alpha: 0.32)
            )
            // Soft secondary hoof prints along ruts
            for i in 0..<10 {
                let t = CGFloat(i) / 10
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: sz.width * (0.10 + t * 0.80), y: sz.height * 0.37),
                    rx: sz.height * 0.06,
                    ry: sz.height * 0.04,
                    color: UIColor(red: 0.40, green: 0.28, blue: 0.18, alpha: 0.24)
                )
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: sz.width * (0.14 + t * 0.80), y: sz.height * 0.65),
                    rx: sz.height * 0.055,
                    ry: sz.height * 0.038,
                    color: UIColor(red: 0.40, green: 0.28, blue: 0.18, alpha: 0.22)
                )
            }
            // Soft center crown highlight between ruts
            PainterlyBrush.softStroke(
                cg,
                from: CGPoint(x: sz.width * 0.08, y: sz.height * 0.50),
                to: CGPoint(x: sz.width * 0.92, y: sz.height * 0.50),
                width: sz.height * 0.11,
                color: UIColor(red: 0.84, green: 0.70, blue: 0.48, alpha: 0.20)
            )
            // Soft path edge grass kiss
            PainterlyBrush.softStroke(
                cg,
                from: CGPoint(x: sz.width * 0.04, y: sz.height * 0.12),
                to: CGPoint(x: sz.width * 0.96, y: sz.height * 0.10),
                width: sz.height * 0.08,
                color: UIColor(red: 0.48, green: 0.58, blue: 0.32, alpha: 0.18)
            )
            PainterlyBrush.softStroke(
                cg,
                from: CGPoint(x: sz.width * 0.04, y: sz.height * 0.90),
                to: CGPoint(x: sz.width * 0.96, y: sz.height * 0.92),
                width: sz.height * 0.08,
                color: UIColor(red: 0.48, green: 0.58, blue: 0.32, alpha: 0.16)
            )
            // Soft edge grass tufts
            for _ in 0..<20 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let top = rng.nextUnit() < 0.5
                let y = top ? sz.height * 0.08 : sz.height * 0.92
                let lean = CGFloat(rng.nextUnit()) * 4 - 2
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: x, y: y),
                    to: CGPoint(x: x + lean, y: y + (top ? sz.height * 0.12 : -sz.height * 0.12)),
                    width: 1.4,
                    color: UIColor(red: 0.42, green: 0.55, blue: 0.28, alpha: 0.30)
                )
            }
            // Ochre / cream dust blooms (materials.ts dirt)
            for _ in 0..<22 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: CGFloat(rng.nextUnit()) * sz.width, y: CGFloat(rng.nextUnit()) * sz.height),
                    rx: sz.width * (0.16 + rng.nextUnit() * 0.22),
                    ry: sz.height * (0.20 + rng.nextUnit() * 0.22),
                    color: UIColor(red: 0.82 + rng.nextUnit() * 0.1, green: 0.65 + rng.nextUnit() * 0.1, blue: 0.40 + rng.nextUnit() * 0.08, alpha: 0.14 + rng.nextUnit() * 0.08)
                )
            }
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.30, y: sz.height * 0.32),
                rx: sz.width * 0.38,
                ry: sz.height * 0.30,
                color: UIColor(red: 0.90, green: 0.80, blue: 0.62, alpha: 0.20)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.62, y: sz.height * 0.68),
                rx: sz.width * 0.42,
                ry: sz.height * 0.24,
                color: UIColor(red: 0.45, green: 0.32, blue: 0.20, alpha: 0.32)
            )
            // Soft grit flecks + pebble dots
            for _ in 0..<42 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: CGFloat(rng.nextUnit()) * sz.width, y: CGFloat(rng.nextUnit()) * sz.height),
                    rx: 2.0 + CGFloat(rng.nextUnit()) * 2.8,
                    ry: 1.6 + CGFloat(rng.nextUnit()) * 2.2,
                    color: UIColor(red: 0.65, green: 0.55, blue: 0.42, alpha: 0.38)
                )
            }
            for _ in 0..<16 {
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: CGFloat(rng.nextUnit()) * sz.width, y: CGFloat(rng.nextUnit()) * sz.height),
                    rx: 3.2 + CGFloat(rng.nextUnit()) * 2.0,
                    ry: 2.4 + CGFloat(rng.nextUnit()) * 1.6,
                    color: UIColor(red: 0.50, green: 0.42, blue: 0.34, alpha: 0.42)
                )
            }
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
