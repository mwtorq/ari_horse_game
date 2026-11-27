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
        let key = "soft-shadow-v6-\(Int(size.width))x\(Int(size.height))"
        if let hit = cache[key] { return hit }
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            // Dual-lobe cool contact shadow (softer, less circular stamp)
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.48, y: sz.height * 0.52),
                rx: sz.width * 0.46,
                ry: sz.height * 0.40,
                color: UIColor(red: 0.10, green: 0.18, blue: 0.16, alpha: 0.38)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.58, y: sz.height * 0.48),
                rx: sz.width * 0.28,
                ry: sz.height * 0.28,
                color: UIColor(red: 0.08, green: 0.14, blue: 0.18, alpha: 0.18)
            )
        }
        cache[key] = tex
        return tex
    }

    /// Large seamless meadow atlas — Horse Tales sun-kissed sage/chartreuse clumps (browser+).
    static func meadowAtlas(seed: UInt64 = 42) -> SKTexture {
        let key = "meadow-atlas-v6-\(seed)"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: 768, height: 768)
        var rng = SeededRNG(seed: seed)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            // Warm sun-kissed base (Horse Tales hilltop chartreuse → moss shadow)
            let baseColors = [
                UIColor(red: 0.52, green: 0.70, blue: 0.38, alpha: 1).cgColor,
                UIColor(red: 0.42, green: 0.64, blue: 0.36, alpha: 1).cgColor,
                UIColor(red: 0.32, green: 0.52, blue: 0.30, alpha: 1).cgColor
            ] as CFArray
            if let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: baseColors, locations: [0, 0.45, 1]) {
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: sz.width * 0.15, y: sz.height), options: [])
            }
            // Large soft foliage clumps (matte painterly, never pixel speckles)
            let greens: [UIColor] = [
                UIColor(red: 0.36, green: 0.60, blue: 0.32, alpha: 0.38),
                UIColor(red: 0.48, green: 0.72, blue: 0.36, alpha: 0.32),
                UIColor(red: 0.28, green: 0.48, blue: 0.28, alpha: 0.34),
                UIColor(red: 0.58, green: 0.74, blue: 0.40, alpha: 0.26),
                UIColor(red: 0.40, green: 0.58, blue: 0.34, alpha: 0.30)
            ]
            for _ in 0..<85 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let rx = 42 + CGFloat(rng.nextUnit()) * 95
                let ry = 28 + CGFloat(rng.nextUnit()) * 70
                let col = greens[Int(rng.next() % UInt64(greens.count))]
                PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y), rx: rx, ry: ry, color: col)
                if x < rx { PainterlyBrush.softBlob(cg, center: CGPoint(x: x + sz.width, y: y), rx: rx, ry: ry, color: col) }
                if x > sz.width - rx { PainterlyBrush.softBlob(cg, center: CGPoint(x: x - sz.width, y: y), rx: rx, ry: ry, color: col) }
                if y < ry { PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y + sz.height), rx: rx, ry: ry, color: col) }
                if y > sz.height - ry { PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y - sz.height), rx: rx, ry: ry, color: col) }
            }
            // Soft blade washes
            for _ in 0..<140 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let h = 12 + CGFloat(rng.nextUnit()) * 22
                let lean = CGFloat(rng.nextUnit()) * 8 - 4
                PainterlyBrush.softStroke(
                    cg,
                    from: CGPoint(x: x, y: y),
                    to: CGPoint(x: x + lean, y: y - h),
                    width: 2.0 + CGFloat(rng.nextUnit()) * 2.2,
                    color: UIColor(red: 0.20, green: 0.40, blue: 0.22, alpha: 0.22 + rng.nextUnit() * 0.28)
                )
            }
            // Sun flecks + cream/blue wildflowers (ranch neutrals)
            for _ in 0..<22 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                PainterlyBrush.softBlob(
                    cg,
                    center: CGPoint(x: x, y: y),
                    rx: 18 + CGFloat(rng.nextUnit()) * 28,
                    ry: 10 + CGFloat(rng.nextUnit()) * 16,
                    color: UIColor(red: 0.95, green: 0.92, blue: 0.70, alpha: 0.08 + rng.nextUnit() * 0.08)
                )
            }
            for _ in 0..<22 {
                let x = CGFloat(rng.nextUnit()) * sz.width
                let y = CGFloat(rng.nextUnit()) * sz.height
                let cream = rng.nextUnit() > 0.4
                let col = cream
                    ? UIColor(red: 0.93, green: 0.90, blue: 0.78, alpha: 0.58)
                    : UIColor(red: 0.60, green: 0.74, blue: 0.86, alpha: 0.48)
                PainterlyBrush.softBlob(cg, center: CGPoint(x: x, y: y), rx: 3.2, ry: 2.6, color: col)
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
        let key = "path-v6-\(Int(length))x\(Int(width))"
        if let hit = cache[key] { return hit }
        let size = CGSize(width: length, height: width)
        let tex = PainterlyBrush.bake(size: size) { cg, sz in
            let rect = CGRect(origin: .zero, size: sz).insetBy(dx: 1, dy: 1)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: width * 0.42)
            cg.setFillColor(UIColor(cgColor: Theme.path.cgColor).cgColor)
            cg.addPath(path.cgPath)
            cg.fillPath()
            // Soft packed-dirt variation (never hard edge stripes)
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.30, y: sz.height * 0.32),
                rx: sz.width * 0.38,
                ry: sz.height * 0.30,
                color: UIColor.white.withAlphaComponent(0.16)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.62, y: sz.height * 0.68),
                rx: sz.width * 0.42,
                ry: sz.height * 0.24,
                color: UIColor(cgColor: Theme.pathShade.cgColor).withAlphaComponent(0.38)
            )
            PainterlyBrush.softBlob(
                cg,
                center: CGPoint(x: sz.width * 0.48, y: sz.height * 0.50),
                rx: sz.width * 0.22,
                ry: sz.height * 0.18,
                color: UIColor(red: 0.82, green: 0.72, blue: 0.52, alpha: 0.18)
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
