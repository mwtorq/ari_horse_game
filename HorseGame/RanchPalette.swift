import UIKit
import SceneKit

/// Ranch neutrals — Horse Tales soft painterly look. No pink theme.
enum RanchPalette {
    static let sage = UIColor(red: 0.48, green: 0.58, blue: 0.44, alpha: 1)
    static let sageDeep = UIColor(red: 0.35, green: 0.43, blue: 0.32, alpha: 1)
    static let meadow = UIColor(red: 0.55, green: 0.68, blue: 0.32, alpha: 1)
    static let ochre = UIColor(red: 0.77, green: 0.65, blue: 0.45, alpha: 1)
    static let cream = UIColor(red: 0.94, green: 0.90, blue: 0.83, alpha: 1)
    static let terracotta = UIColor(red: 0.72, green: 0.22, blue: 0.16, alpha: 1) // classic HT barn red (world-map-render)
    static let wood = UIColor(red: 0.50, green: 0.38, blue: 0.25, alpha: 1)
    static let woodLight = UIColor(red: 0.69, green: 0.52, blue: 0.35, alpha: 1)
    static let dirt = UIColor(red: 0.73, green: 0.58, blue: 0.41, alpha: 1)
    static let sand = UIColor(red: 0.88, green: 0.81, blue: 0.64, alpha: 1)
    static let bark = UIColor(red: 0.43, green: 0.31, blue: 0.22, alpha: 1)
    static let stone = UIColor(red: 0.58, green: 0.56, blue: 0.54, alpha: 1)
    static let skyTop = UIColor(red: 0.42, green: 0.70, blue: 0.95, alpha: 1)
    static let skyHorizon = UIColor(red: 0.78, green: 0.90, blue: 0.98, alpha: 1)
    static let water = UIColor(red: 0.28, green: 0.58, blue: 0.78, alpha: 0.88)
    static let hudInk = UIColor(red: 0.12, green: 0.18, blue: 0.16, alpha: 1)
    static let accent = UIColor(red: 0.18, green: 0.48, blue: 0.38, alpha: 1)

    static func coat(_ coat: MorganCoat) -> (body: UIColor, mane: UIColor, socks: Bool) {
        switch coat {
        case .tan:
            return (UIColor(red: 0.78, green: 0.62, blue: 0.42, alpha: 1),
                    UIColor(red: 0.88, green: 0.78, blue: 0.55, alpha: 1), false)
        case .black:
            return (UIColor(red: 0.12, green: 0.11, blue: 0.12, alpha: 1),
                    UIColor(red: 0.08, green: 0.07, blue: 0.08, alpha: 1), false)
        case .brown:
            return (UIColor(red: 0.42, green: 0.26, blue: 0.16, alpha: 1),
                    UIColor(red: 0.10, green: 0.08, blue: 0.07, alpha: 1), false)
        case .white:
            return (UIColor(red: 0.92, green: 0.90, blue: 0.86, alpha: 1),
                    UIColor(red: 0.95, green: 0.94, blue: 0.92, alpha: 1), true)
        case .bay:
            return (UIColor(red: 0.55, green: 0.28, blue: 0.16, alpha: 1),
                    UIColor(red: 0.08, green: 0.07, blue: 0.07, alpha: 1), true)
        case .chestnut:
            return (UIColor(red: 0.72, green: 0.38, blue: 0.22, alpha: 1),
                    UIColor(red: 0.55, green: 0.28, blue: 0.14, alpha: 1), false)
        case .palomino:
            return (UIColor(red: 0.88, green: 0.72, blue: 0.42, alpha: 1),
                    UIColor(red: 0.95, green: 0.90, blue: 0.78, alpha: 1), true)
        }
    }

    static func skin(_ tone: SkinTone) -> UIColor {
        switch tone {
        case .light: return UIColor(red: 0.95, green: 0.82, blue: 0.72, alpha: 1)
        case .medium: return UIColor(red: 0.72, green: 0.52, blue: 0.38, alpha: 1)
        case .dark: return UIColor(red: 0.35, green: 0.22, blue: 0.16, alpha: 1)
        }
    }

    static func hair(_ color: HairColor) -> UIColor {
        switch color {
        case .brown: return UIColor(red: 0.35, green: 0.23, blue: 0.14, alpha: 1)
        case .black: return UIColor(red: 0.10, green: 0.08, blue: 0.06, alpha: 1)
        case .blonde: return UIColor(red: 0.85, green: 0.72, blue: 0.47, alpha: 1)
        case .auburn: return UIColor(red: 0.58, green: 0.28, blue: 0.16, alpha: 1)
        case .gray: return UIColor(red: 0.62, green: 0.62, blue: 0.64, alpha: 1)
        }
    }
}

enum Materials3D {
    static func satin(_ color: UIColor, roughness: CGFloat = 0.42, metalness: CGFloat = 0.04, map: UIImage? = nil) -> SCNMaterial {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        if let map {
            m.diffuse.contents = map
            m.multiply.contents = color
        } else {
            m.diffuse.contents = color
        }
        m.roughness.contents = roughness
        m.metalness.contents = metalness
        m.isDoubleSided = false
        return m
    }

    static func matte(_ color: UIColor, roughness: CGFloat = 0.82, map: UIImage? = nil) -> SCNMaterial {
        satin(color, roughness: roughness, metalness: 0.0, map: map)
    }

    static func grass() -> SCNMaterial {
        let m = matte(RanchPalette.meadow, roughness: 1.0, map: TextureFactory3D.grass)
        m.lightingModel = .lambert
        m.metalness.contents = NSNumber(value: 0.0)
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        // Tighter tiling so high-res meadow detail reads at ranch distance
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(48, 48, 1)
        return m
    }

    static func dirt() -> SCNMaterial {
        let m = matte(RanchPalette.dirt, roughness: 0.9, map: TextureFactory3D.dirt)
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(6, 6, 1)
        return m
    }

    static func wood(_ color: UIColor = RanchPalette.wood) -> SCNMaterial {
        satin(color, roughness: 0.72, metalness: 0.02, map: TextureFactory3D.wood)
    }

    static func barnSiding() -> SCNMaterial {
        satin(RanchPalette.terracotta, roughness: 0.68, metalness: 0.02, map: TextureFactory3D.barnSiding)
    }

    static func shingles() -> SCNMaterial {
        matte(RanchPalette.bark, roughness: 0.8, map: TextureFactory3D.shingles)
    }

    static func water() -> SCNMaterial {
        let m = satin(RanchPalette.water, roughness: 0.12, metalness: 0.45)
        m.transparency = 0.68
        m.writesToDepthBuffer = true
        return m
    }

    static func foliage(_ color: UIColor = RanchPalette.sage) -> SCNMaterial {
        // Photo turf tint — never flat untextured capsule green
        let m = satin(color, roughness: 0.92, metalness: 0.0, map: TextureFactory3D.grass)
        m.lightingModel = .lambert
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(4, 4, 1)
        return m
    }

    /// Storyboard soft matte-satin coat — muscle form, never plastic toy glare.
    static func coatSatin(_ color: UIColor) -> SCNMaterial {
        let m = satin(color, roughness: 0.9, metalness: 0.0, map: TextureFactory3D.coatNoise(base: color))
        m.fresnelExponent = 0.55
        m.lightingModel = .physicallyBased
        return m
    }

    static func hay() -> SCNMaterial {
        matte(UIColor(red: 0.82, green: 0.70, blue: 0.38, alpha: 1), roughness: 0.95, map: TextureFactory3D.hay)
    }
}
