import UIKit
import SceneKit

/// Ranch neutrals — Horse Tales Emerald Valley soft painterly look. No pink theme.
enum RanchPalette {
    // Vibrant HT meadow greens (box-art saturated — not muddy olive)
    static let sage = UIColor(red: 0.42, green: 0.62, blue: 0.36, alpha: 1)
    static let sageDeep = UIColor(red: 0.28, green: 0.48, blue: 0.26, alpha: 1)
    static let meadow = UIColor(red: 0.48, green: 0.72, blue: 0.30, alpha: 1)
    static let meadowLit = UIColor(red: 0.58, green: 0.80, blue: 0.34, alpha: 1)
    static let ochre = UIColor(red: 0.78, green: 0.66, blue: 0.42, alpha: 1)
    static let cream = UIColor(red: 0.95, green: 0.92, blue: 0.86, alpha: 1)
    static let terracotta = UIColor(red: 0.72, green: 0.22, blue: 0.16, alpha: 1) // classic HT barn red
    static let wood = UIColor(red: 0.52, green: 0.38, blue: 0.24, alpha: 1)
    static let woodLight = UIColor(red: 0.70, green: 0.54, blue: 0.36, alpha: 1)
    static let dirt = UIColor(red: 0.74, green: 0.58, blue: 0.40, alpha: 1)
    static let sand = UIColor(red: 0.90, green: 0.82, blue: 0.64, alpha: 1)
    static let bark = UIColor(red: 0.44, green: 0.32, blue: 0.22, alpha: 1)
    static let stone = UIColor(red: 0.58, green: 0.56, blue: 0.54, alpha: 1)
    // Bright HT sky blues
    static let skyTop = UIColor(red: 0.32, green: 0.62, blue: 0.92, alpha: 1)
    static let skyMid = UIColor(red: 0.52, green: 0.74, blue: 0.94, alpha: 1)
    static let skyHorizon = UIColor(red: 0.82, green: 0.92, blue: 0.98, alpha: 1)
    static let water = UIColor(red: 0.26, green: 0.62, blue: 0.88, alpha: 0.88)
    static let hudInk = UIColor(red: 0.12, green: 0.18, blue: 0.16, alpha: 1)
    static let accent = UIColor(red: 0.16, green: 0.52, blue: 0.40, alpha: 1)

    // HT lighting tokens (used by HorseTalesLook3D)
    static let htSunKey = UIColor(red: 1.0, green: 0.94, blue: 0.82, alpha: 1)
    static let htCoolShadow = UIColor(red: 0.16, green: 0.28, blue: 0.42, alpha: 0.20)
    static let htSkyFill = UIColor(red: 0.78, green: 0.88, blue: 0.98, alpha: 1)
    static let htRim = UIColor(red: 0.72, green: 0.86, blue: 1.0, alpha: 1)
    static let htMeadowBounce = UIColor(red: 0.55, green: 0.78, blue: 0.42, alpha: 1)
    static let htWarmBounce = UIColor(red: 1.0, green: 0.90, blue: 0.70, alpha: 1)
    static let htHaze = UIColor(red: 0.78, green: 0.88, blue: 0.82, alpha: 1)
    static let htGrassMultiply = UIColor(red: 0.78, green: 0.96, blue: 0.58, alpha: 1)
    static let htFoliageMultiply = UIColor(red: 0.72, green: 0.92, blue: 0.52, alpha: 1)

    static func coat(_ coat: MorganCoat) -> (body: UIColor, mane: UIColor, socks: Bool) {
        switch coat {
        case .tan:
            return (UIColor(red: 0.82, green: 0.66, blue: 0.42, alpha: 1),
                    UIColor(red: 0.92, green: 0.84, blue: 0.62, alpha: 1), false)
        case .black:
            return (UIColor(red: 0.14, green: 0.13, blue: 0.14, alpha: 1),
                    UIColor(red: 0.08, green: 0.07, blue: 0.08, alpha: 1), false)
        case .brown:
            return (UIColor(red: 0.46, green: 0.28, blue: 0.16, alpha: 1),
                    UIColor(red: 0.12, green: 0.09, blue: 0.07, alpha: 1), false)
        case .white:
            return (UIColor(red: 0.94, green: 0.92, blue: 0.88, alpha: 1),
                    UIColor(red: 0.96, green: 0.95, blue: 0.93, alpha: 1), true)
        case .bay:
            return (UIColor(red: 0.58, green: 0.30, blue: 0.16, alpha: 1),
                    UIColor(red: 0.08, green: 0.07, blue: 0.07, alpha: 1), true)
        case .chestnut:
            return (UIColor(red: 0.76, green: 0.40, blue: 0.22, alpha: 1),
                    UIColor(red: 0.52, green: 0.26, blue: 0.12, alpha: 1), false)
        case .palomino:
            return (UIColor(red: 0.90, green: 0.74, blue: 0.42, alpha: 1),
                    UIColor(red: 0.96, green: 0.92, blue: 0.80, alpha: 1), true)
        }
    }

    static func skin(_ tone: SkinTone) -> UIColor {
        switch tone {
        case .light: return UIColor(red: 0.96, green: 0.84, blue: 0.74, alpha: 1)
        case .medium: return UIColor(red: 0.74, green: 0.54, blue: 0.40, alpha: 1)
        case .dark: return UIColor(red: 0.36, green: 0.23, blue: 0.16, alpha: 1)
        }
    }

    static func hair(_ color: HairColor) -> UIColor {
        switch color {
        case .brown: return UIColor(red: 0.36, green: 0.24, blue: 0.14, alpha: 1)
        case .black: return UIColor(red: 0.10, green: 0.08, blue: 0.06, alpha: 1)
        case .blonde: return UIColor(red: 0.88, green: 0.74, blue: 0.48, alpha: 1)
        case .auburn: return UIColor(red: 0.60, green: 0.28, blue: 0.14, alpha: 1)
        case .gray: return UIColor(red: 0.64, green: 0.64, blue: 0.66, alpha: 1)
        }
    }
}

enum Materials3D {
    static func satin(_ color: UIColor, roughness: CGFloat = 0.48, metalness: CGFloat = 0.02, map: UIImage? = nil) -> SCNMaterial {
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
        m.fresnelExponent = 0.5
        m.isDoubleSided = false
        return m
    }

    static func matte(_ color: UIColor, roughness: CGFloat = 0.88, map: UIImage? = nil) -> SCNMaterial {
        satin(color, roughness: roughness, metalness: 0.0, map: map)
    }

    static func grass() -> SCNMaterial {
        let m = matte(RanchPalette.meadow, roughness: 1.0, map: TextureFactory3D.grass)
        m.lightingModel = .lambert
        m.metalness.contents = NSNumber(value: 0.0)
        // Dry emerald multiply — ban pond-green wet gloss (B15)
        m.multiply.contents = TextureFactory3D.dryTurfTint
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        // Tighter tiling so high-res meadow detail reads at ranch distance
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(52, 52, 1)
        return m
    }

    static func stonePaver() -> SCNMaterial {
        let m = matte(RanchPalette.stone, roughness: 0.92, map: TextureFactory3D.stonePavers)
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(4, 4, 1)
        return m
    }

    static func cloudBillboard() -> SCNMaterial {
        let m = SCNMaterial()
        m.lightingModel = .constant
        m.diffuse.contents = TextureFactory3D.softCloud
        m.transparent.contents = TextureFactory3D.softCloud
        m.transparencyMode = .aOne
        m.writesToDepthBuffer = false
        m.isDoubleSided = true
        return m
    }

    static func sand() -> SCNMaterial {
        let m = matte(RanchPalette.sand, roughness: 0.96, map: TextureFactory3D.sand)
        m.lightingModel = .lambert
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(8, 8, 1)
        return m
    }

    static func rope() -> SCNMaterial {
        satin(UIColor(red: 0.72, green: 0.62, blue: 0.42, alpha: 1), roughness: 0.85, metalness: 0.0, map: TextureFactory3D.rope)
    }

    static func needleFloor() -> SCNMaterial {
        let m = matte(UIColor(red: 0.40, green: 0.32, blue: 0.20, alpha: 1), roughness: 0.98, map: TextureFactory3D.needleCarpet)
        m.lightingModel = .lambert
        return m
    }

    static func dirt() -> SCNMaterial {
        let m = matte(RanchPalette.dirt, roughness: 0.94, map: TextureFactory3D.dirt)
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(6, 6, 1)
        return m
    }

    static func wood(_ color: UIColor = RanchPalette.wood) -> SCNMaterial {
        satin(color, roughness: 0.76, metalness: 0.02, map: TextureFactory3D.wood)
    }

    static func barnSiding() -> SCNMaterial {
        satin(RanchPalette.terracotta, roughness: 0.72, metalness: 0.02, map: TextureFactory3D.barnSiding)
    }

    static func shingles() -> SCNMaterial {
        matte(RanchPalette.bark, roughness: 0.86, map: TextureFactory3D.shingles)
    }

    static func water() -> SCNMaterial {
        let m = satin(RanchPalette.water, roughness: 0.16, metalness: 0.38)
        m.transparency = 0.70
        m.writesToDepthBuffer = true
        return m
    }

    static func foliage(_ color: UIColor = RanchPalette.sage) -> SCNMaterial {
        // Photo turf tint — never flat untextured capsule green
        let m = satin(color, roughness: 0.94, metalness: 0.0, map: TextureFactory3D.grass)
        m.lightingModel = .lambert
        m.multiply.contents = RanchPalette.htFoliageMultiply
        m.diffuse.wrapS = .repeat
        m.diffuse.wrapT = .repeat
        m.diffuse.contentsTransform = SCNMatrix4MakeScale(4, 4, 1)
        return m
    }

    /// Storyboard soft matte-satin coat — muscle form, never plastic toy glare.
    static func coatSatin(_ color: UIColor) -> SCNMaterial {
        let m = satin(color, roughness: 0.9, metalness: 0.0, map: TextureFactory3D.coatNoise(base: color))
        m.fresnelExponent = 0.48
        m.lightingModel = .physicallyBased
        m.multiply.contents = UIColor(red: 0.97, green: 0.96, blue: 0.93, alpha: 1)
        return m
    }

    static func hay() -> SCNMaterial {
        matte(UIColor(red: 0.84, green: 0.72, blue: 0.38, alpha: 1), roughness: 0.96, map: TextureFactory3D.hay)
    }

    /// Chunky charming rock — soft cool grey, clean HT silhouette.
    static let rock: SCNMaterial = {
        matte(UIColor(red: 0.58, green: 0.58, blue: 0.56, alpha: 1), roughness: 0.9, map: TextureFactory3D.rock)
    }()

    /// Soft cloud puff for sky accents.
    static func cloud() -> SCNMaterial {
        let m = SCNMaterial()
        m.lightingModel = .constant
        m.diffuse.contents = UIColor(red: 0.96, green: 0.98, blue: 1.0, alpha: 0.88)
        m.transparency = 0.55
        m.writesToDepthBuffer = false
        return m
    }

    static func leather() -> SCNMaterial {
        satin(UIColor(red: 0.34, green: 0.22, blue: 0.12, alpha: 1), roughness: 0.74, metalness: 0.03, map: TextureFactory3D.leather)
    }

    static func saddlePad() -> SCNMaterial {
        matte(UIColor(red: 0.16, green: 0.22, blue: 0.36, alpha: 1), roughness: 0.88, map: TextureFactory3D.saddlePadQuilt)
    }

    static func bark() -> SCNMaterial {
        matte(RanchPalette.bark, roughness: 0.9, map: TextureFactory3D.bark)
    }

    static func fabric(_ color: UIColor) -> SCNMaterial {
        satin(color, roughness: 0.78, metalness: 0.0, map: TextureFactory3D.fabricNoise(base: color))
    }

    static func redPlaid() -> SCNMaterial {
        fabric(UIColor(red: 0.62, green: 0.22, blue: 0.20, alpha: 1)).with {
            $0.diffuse.contents = TextureFactory3D.plaid(
                base: UIColor(red: 0.62, green: 0.22, blue: 0.20, alpha: 1),
                stripe: UIColor(red: 0.85, green: 0.78, blue: 0.70, alpha: 1)
            )
        }
    }

    static func bluePlaid() -> SCNMaterial {
        fabric(UIColor(red: 0.22, green: 0.38, blue: 0.58, alpha: 1)).with {
            $0.diffuse.contents = TextureFactory3D.plaid(
                base: UIColor(red: 0.22, green: 0.38, blue: 0.58, alpha: 1),
                stripe: UIColor(red: 0.82, green: 0.86, blue: 0.92, alpha: 1)
            )
        }
    }

    static func maneHair(_ color: UIColor) -> SCNMaterial {
        let m = matte(color, roughness: 0.82, map: TextureFactory3D.maneStrand)
        m.isDoubleSided = true
        m.lightingModel = .lambert
        return m
    }
}

private extension SCNMaterial {
    func with(_ block: (SCNMaterial) -> Void) -> SCNMaterial {
        block(self)
        return self
    }
}
