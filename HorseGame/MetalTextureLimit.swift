import CoreGraphics
import UIKit

#if canImport(SceneKit)
import SceneKit
#endif

/// Global Metal 2D texture / render-target size guard.
///
/// iOS Simulator advertises Apple2 limits (max 8192 on a side). Exceeding that
/// aborts with `MTLTextureDescriptor has width/height greater than … 8192`.
enum MetalTextureLimit {
    /// Hard ceiling for any 2D texture or render target on either side.
    static let maxSide: CGFloat = 8192

    /// Clamp a point-size so the larger side is ≤ `maxSide`, keeping aspect ratio.
    static func clampSize(_ size: CGSize) -> CGSize {
        let w = max(size.width, 1)
        let h = max(size.height, 1)
        let longest = max(w, h)
        guard longest > maxSide else {
            return CGSize(width: w, height: h)
        }
        let scale = maxSide / longest
        return CGSize(
            width: max(1, (w * scale).rounded(.down)),
            height: max(1, (h * scale).rounded(.down))
        )
    }

    /// Clamp an integer square edge (procedural atlases).
    static func clampSide(_ side: Int) -> Int {
        max(1, min(side, Int(maxSide)))
    }

    /// Logical renderer size that stays ≤ `maxSide` after `format.scale`.
    static func clampRendererSize(_ size: CGSize, scale: CGFloat) -> CGSize {
        let s = max(scale, 1)
        let pixel = CGSize(width: size.width * s, height: size.height * s)
        let clampedPixel = clampSize(pixel)
        return CGSize(width: clampedPixel.width / s, height: clampedPixel.height / s)
    }

    /// Downscale a loaded UIImage if either pixel side exceeds `maxSide`.
    static func clampImage(_ image: UIImage) -> UIImage {
        let pixelW = image.size.width * image.scale
        let pixelH = image.size.height * image.scale
        let clamped = clampSize(CGSize(width: pixelW, height: pixelH))
        if abs(clamped.width - pixelW) < 0.5, abs(clamped.height - pixelH) < 0.5 {
            return image
        }
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let outSize = CGSize(width: clamped.width, height: clamped.height)
        return UIGraphicsImageRenderer(size: outSize, format: format).image { _ in
            image.draw(in: CGRect(origin: .zero, size: outSize))
        }
    }

    /// Safe shadow-map size (never above `maxSide`; default preference 2048).
    static func shadowMapSize(_ preferred: CGFloat = 2048) -> CGSize {
        let side = min(max(preferred, 256), maxSide)
        return CGSize(width: side, height: side)
    }

#if canImport(SceneKit)
    /// Apply sim-safe shadow settings on a directional/spot light.
    /// Prefer forward shadows — deferred over large AABBs has requested illegal sizes on sim.
    static func configureSafeShadows(
        on light: SCNLight?,
        preferredMap: CGFloat = 2048,
        allowShadows: Bool = true
    ) {
        guard let light else { return }
        light.castsShadow = allowShadows
        guard allowShadows else { return }
        light.shadowMode = .forward
        light.shadowMapSize = shadowMapSize(preferredMap)
        light.shadowSampleCount = min(light.shadowSampleCount == 0 ? 8 : light.shadowSampleCount, 16)
    }
#endif
}
