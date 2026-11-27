import SpriteKit
import UIKit

/// Horse Tales Emerald Valley–inspired ranch neutrals (sage, cream, warm wood).
/// Soft lighting, saturated greens / sky blues — never pink theme.
enum Theme {
    static let skyTop = SKColor(red: 0.46, green: 0.72, blue: 0.94, alpha: 1)
    static let skyMid = SKColor(red: 0.66, green: 0.84, blue: 0.96, alpha: 1)
    // Cream-ochre horizon haze (web ranch neutrals)
    static let skyBottom = SKColor(red: 0.90, green: 0.85, blue: 0.68, alpha: 1)
    // Match web RANCH palette (ochre meadow / sage — never flat lime)
    static let grassLight = SKColor(red: 0.66, green: 0.68, blue: 0.38, alpha: 1)
    static let grassMid = SKColor(red: 0.55, green: 0.58, blue: 0.32, alpha: 1)
    static let grassDark = SKColor(red: 0.38, green: 0.45, blue: 0.30, alpha: 1)
    static let path = SKColor(red: 0.72, green: 0.58, blue: 0.38, alpha: 1)
    static let pathShade = SKColor(red: 0.58, green: 0.44, blue: 0.28, alpha: 1)
    static let barnRed = SKColor(red: 0.68, green: 0.30, blue: 0.24, alpha: 1)
    static let barnTrim = SKColor(red: 0.93, green: 0.90, blue: 0.82, alpha: 1)
    static let fence = SKColor(red: 0.58, green: 0.44, blue: 0.30, alpha: 1)
    static let water = SKColor(red: 0.30, green: 0.58, blue: 0.76, alpha: 0.88)
    static let waterHighlight = SKColor(red: 0.55, green: 0.78, blue: 0.90, alpha: 0.55)
    static let hudInk = SKColor(red: 0.14, green: 0.20, blue: 0.18, alpha: 1)
    static let hudPanel = SKColor(red: 0.96, green: 0.94, blue: 0.88, alpha: 0.90)
    static let accent = SKColor(red: 0.22, green: 0.48, blue: 0.38, alpha: 1)
    static let shadowCool = SKColor(red: 0.18, green: 0.28, blue: 0.26, alpha: 0.22)
    static let rimLight = SKColor(red: 1.0, green: 0.98, blue: 0.92, alpha: 0.28)

    static let skinLight = SKColor(red: 0.95, green: 0.82, blue: 0.72, alpha: 1)
    static let skinMedium = SKColor(red: 0.72, green: 0.52, blue: 0.38, alpha: 1)
    static let skinDark = SKColor(red: 0.35, green: 0.22, blue: 0.16, alpha: 1)
    static let hairBrown = SKColor(red: 0.35, green: 0.23, blue: 0.14, alpha: 1)
    static let hairBlack = SKColor(red: 0.10, green: 0.08, blue: 0.06, alpha: 1)
    static let hairBlonde = SKColor(red: 0.85, green: 0.72, blue: 0.47, alpha: 1)
    static let hairAuburn = SKColor(red: 0.58, green: 0.28, blue: 0.16, alpha: 1)
    static let hairGray = SKColor(red: 0.62, green: 0.62, blue: 0.64, alpha: 1)
    static let shirtRedPlaid = SKColor(red: 0.68, green: 0.24, blue: 0.22, alpha: 1)
    static let pantsJods = SKColor(red: 0.74, green: 0.66, blue: 0.48, alpha: 1)
    static let boots = SKColor(red: 0.40, green: 0.26, blue: 0.16, alpha: 1)
    static let helmet = SKColor(red: 0.16, green: 0.22, blue: 0.34, alpha: 1)

    static func horseCoat(_ coat: MorganCoat) -> (body: SKColor, mane: SKColor, socks: Bool) {
        switch coat {
        case .tan:
            return (SKColor(red: 0.78, green: 0.62, blue: 0.42, alpha: 1),
                    SKColor(red: 0.88, green: 0.78, blue: 0.55, alpha: 1), false)
        case .black:
            return (SKColor(red: 0.14, green: 0.13, blue: 0.14, alpha: 1),
                    SKColor(red: 0.08, green: 0.07, blue: 0.08, alpha: 1), false)
        case .brown:
            return (SKColor(red: 0.44, green: 0.28, blue: 0.18, alpha: 1),
                    SKColor(red: 0.12, green: 0.09, blue: 0.07, alpha: 1), false)
        case .white:
            return (SKColor(red: 0.93, green: 0.91, blue: 0.87, alpha: 1),
                    SKColor(red: 0.96, green: 0.95, blue: 0.93, alpha: 1), true)
        case .bay:
            return (SKColor(red: 0.56, green: 0.30, blue: 0.18, alpha: 1),
                    SKColor(red: 0.08, green: 0.07, blue: 0.07, alpha: 1), true)
        case .chestnut:
            return (SKColor(red: 0.72, green: 0.40, blue: 0.24, alpha: 1),
                    SKColor(red: 0.52, green: 0.28, blue: 0.14, alpha: 1), false)
        case .palomino:
            return (SKColor(red: 0.88, green: 0.74, blue: 0.44, alpha: 1),
                    SKColor(red: 0.95, green: 0.90, blue: 0.78, alpha: 1), true)
        }
    }
}
