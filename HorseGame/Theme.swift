import SpriteKit
import UIKit

/// Emerald Valley–inspired palette — kept in sync with RanchPalette (3D source of truth).
enum Theme {
    static let skyTop = RanchPalette.skyTop
    static let skyBottom = RanchPalette.skyHorizon
    static let grassLight = RanchPalette.meadowLit
    static let grassDark = RanchPalette.sageDeep
    static let path = RanchPalette.dirt
    static let barnRed = RanchPalette.terracotta
    static let barnTrim = RanchPalette.cream
    static let fence = RanchPalette.wood
    static let water = RanchPalette.water
    static let hudInk = RanchPalette.hudInk
    static let hudPanel = RanchPalette.cream.withAlphaComponent(0.88)
    static let accent = RanchPalette.accent

    static let skinLight = RanchPalette.skin(.light)
    static let skinMedium = RanchPalette.skin(.medium)
    static let skinDark = RanchPalette.skin(.dark)
    static let hairBrown = RanchPalette.hair(.brown)
    static let hairBlack = RanchPalette.hair(.black)
    static let hairBlonde = RanchPalette.hair(.blonde)
    static let hairAuburn = RanchPalette.hair(.auburn)
    static let hairGray = RanchPalette.hair(.gray)
    static let shirtRedPlaid = SKColor(red: 0.72, green: 0.22, blue: 0.22, alpha: 1)
    static let pantsJods = SKColor(red: 0.78, green: 0.68, blue: 0.48, alpha: 1)
    static let boots = SKColor(red: 0.42, green: 0.26, blue: 0.16, alpha: 1)
    static let helmet = SKColor(red: 0.14, green: 0.20, blue: 0.36, alpha: 1)

    static func horseCoat(_ coat: MorganCoat) -> (body: SKColor, mane: SKColor, socks: Bool) {
        let c = RanchPalette.coat(coat)
        return (c.body, c.mane, c.socks)
    }
}
