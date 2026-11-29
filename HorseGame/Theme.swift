import SpriteKit
import UIKit

/// Emerald Valley–inspired palette — kept in sync with RanchPalette (3D source of truth).
enum Theme {
    static let skyTop = SKColor(RanchPalette.skyTop)
    static let skyBottom = SKColor(RanchPalette.skyHorizon)
    static let grassLight = SKColor(RanchPalette.meadowLit)
    static let grassDark = SKColor(RanchPalette.sageDeep)
    static let path = SKColor(RanchPalette.dirt)
    static let barnRed = SKColor(RanchPalette.terracotta)
    static let barnTrim = SKColor(RanchPalette.cream)
    static let fence = SKColor(RanchPalette.wood)
    static let water = SKColor(RanchPalette.water)
    static let hudInk = SKColor(RanchPalette.hudInk)
    static let hudPanel = SKColor(RanchPalette.cream).withAlphaComponent(0.88)
    static let accent = SKColor(RanchPalette.accent)

    static let skinLight = SKColor(RanchPalette.skin(.light))
    static let skinMedium = SKColor(RanchPalette.skin(.medium))
    static let skinDark = SKColor(RanchPalette.skin(.dark))
    static let hairBrown = SKColor(RanchPalette.hair(.brown))
    static let hairBlack = SKColor(RanchPalette.hair(.black))
    static let hairBlonde = SKColor(RanchPalette.hair(.blonde))
    static let hairAuburn = SKColor(RanchPalette.hair(.auburn))
    static let hairGray = SKColor(RanchPalette.hair(.gray))
    static let shirtRedPlaid = SKColor(red: 0.72, green: 0.22, blue: 0.22, alpha: 1)
    static let pantsJods = SKColor(red: 0.78, green: 0.68, blue: 0.48, alpha: 1)
    static let boots = SKColor(red: 0.42, green: 0.26, blue: 0.16, alpha: 1)
    static let helmet = SKColor(red: 0.14, green: 0.20, blue: 0.36, alpha: 1)

    static func horseCoat(_ coat: MorganCoat) -> (body: SKColor, mane: SKColor, socks: Bool) {
        let c = RanchPalette.coat(coat)
        return (SKColor(c.body), SKColor(c.mane), c.socks)
    }
}
