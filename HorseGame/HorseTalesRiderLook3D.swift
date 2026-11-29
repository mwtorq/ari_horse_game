import SceneKit
import UIKit

/// Ride-and-Rescue rider look polish — fabric/boots/helmet/skin without rewriting Rider3DNode densify.
enum HorseTalesRiderLook3D {

    static func apply(on rider: SCNNode, look: PlayerLook) {
        // Authored USDZ/OBJ already carries albedo — fabricNoise/leather polish
        // turned the Avatar bake into a bark-textured skeleton in sim ranch shots.
        if rider.childNode(withName: "authoredRider", recursively: false) != nil
            || rider.childNode(withName: "rider", recursively: false) != nil {
            ensureHelmetAccent(on: rider, look: look)
            ensureSeatGapFill(on: rider)
            return
        }
        polishSkin(on: rider, tone: look.skin)
        polishClothes(on: rider, look: look)
        polishHair(on: rider, look: look)
        polishBoots(on: rider)
        ensureHelmetAccent(on: rider, look: look)
        ensureSeatGapFill(on: rider)
    }

    private static func polishSkin(on rider: SCNNode, tone: SkinTone) {
        let skin = RanchPalette.skin(tone)
        rider.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("skin") || name.contains("head") || name.contains("face")
                || name.contains("hand") || name.contains("arm") || name.contains("neck") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                if mat.diffuse.contents is UIColor || mat.diffuse.contents == nil {
                    mat.diffuse.contents = skin
                } else {
                    mat.multiply.contents = skin.withAlphaComponent(0.35)
                }
                mat.roughness.contents = NSNumber(value: 0.55)
                mat.metalness.contents = NSNumber(value: 0.0)
                mat.fresnelExponent = 0.4
            }
        }
    }

    private static func polishClothes(on rider: SCNNode, look: PlayerLook) {
        let shirt: UIColor = {
            switch look.shirt {
            case .redPlaid: return UIColor(red: 0.62, green: 0.22, blue: 0.20, alpha: 1)
            case .bluePlaid: return UIColor(red: 0.22, green: 0.38, blue: 0.58, alpha: 1)
            case .rearingTee, .meadowTee: return UIColor(red: 0.88, green: 0.85, blue: 0.76, alpha: 1)
            case .horseSweater: return UIColor(red: 0.48, green: 0.40, blue: 0.32, alpha: 1)
            case .navyQuilt, .showJacket: return UIColor(red: 0.14, green: 0.20, blue: 0.36, alpha: 1)
            }
        }()
        let pants: UIColor = {
            switch look.pants {
            case .westernJeans, .jeanShorts: return UIColor(red: 0.26, green: 0.36, blue: 0.52, alpha: 1)
            case .englishJods, .showBreeches: return UIColor(red: 0.78, green: 0.68, blue: 0.48, alpha: 1)
            case .workKhaki: return UIColor(red: 0.55, green: 0.48, blue: 0.32, alpha: 1)
            }
        }()

        rider.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                if name.contains("shirt") || name.contains("jacket") || name.contains("torso") || name.contains("top") {
                    mat.lightingModel = .physicallyBased
                    switch look.shirt {
                    case .redPlaid:
                        mat.diffuse.contents = TextureFactory3D.plaid(
                            base: shirt,
                            stripe: UIColor(red: 0.88, green: 0.80, blue: 0.72, alpha: 1)
                        )
                        mat.multiply.contents = shirt
                    case .bluePlaid:
                        mat.diffuse.contents = TextureFactory3D.plaid(
                            base: shirt,
                            stripe: UIColor(red: 0.82, green: 0.88, blue: 0.94, alpha: 1)
                        )
                        mat.multiply.contents = shirt
                    case .navyQuilt, .showJacket:
                        mat.diffuse.contents = TextureFactory3D.saddlePadQuilt
                        mat.multiply.contents = shirt
                    default:
                        mat.diffuse.contents = TextureFactory3D.fabricNoise(base: shirt)
                        mat.multiply.contents = shirt
                    }
                    mat.roughness.contents = NSNumber(value: 0.78)
                    mat.metalness.contents = NSNumber(value: 0.0)
                }
                if name.contains("pants") || name.contains("jean") || name.contains("jod") || name.contains("breech") || name.contains("leg") {
                    mat.diffuse.contents = TextureFactory3D.fabricNoise(base: pants)
                    mat.multiply.contents = pants
                    mat.roughness.contents = NSNumber(value: 0.82)
                    mat.metalness.contents = NSNumber(value: 0.0)
                }
            }
        }
    }

    private static func polishHair(on rider: SCNNode, look: PlayerLook) {
        let hair = RanchPalette.hair(look.hairColor)
        rider.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("hair") || name.contains("fringe") || name.contains("pony") || name.contains("braid") || name.contains("bun") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .lambert
                mat.diffuse.contents = TextureFactory3D.maneStrand
                mat.multiply.contents = hair
                mat.roughness.contents = NSNumber(value: 0.8)
                mat.isDoubleSided = true
                mat.metalness.contents = NSNumber(value: 0.0)
            }
        }
    }

    private static func polishBoots(on rider: SCNNode) {
        rider.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("boot") || name.contains("shoe") || name.contains("foot") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.diffuse.contents = TextureFactory3D.leather
                mat.multiply.contents = UIColor(red: 0.30, green: 0.18, blue: 0.10, alpha: 1)
                mat.roughness.contents = NSNumber(value: 0.68)
                mat.metalness.contents = NSNumber(value: 0.04)
            }
        }
    }

    /// Soft helmet shell when show/ride look needs it — ranch navy, not pink.
    private static func ensureHelmetAccent(on rider: SCNNode, look: PlayerLook) {
        if rider.childNode(withName: "htHelmetAccent", recursively: true) != nil { return }
        // Only for show jacket / navy quilt storyboard read
        guard look.shirt == .showJacket || look.shirt == .navyQuilt else { return }
        let mat = Materials3D.satin(UIColor(red: 0.12, green: 0.16, blue: 0.28, alpha: 1), roughness: 0.45, metalness: 0.08)
        let shell = SCNNode(geometry: SCNSphere(radius: 0.11))
        (shell.geometry as? SCNSphere)?.segmentCount = 20
        shell.geometry?.firstMaterial = mat
        shell.scale = SCNVector3(1.05, 0.72, 1.1)
        shell.name = "htHelmetAccent"
        let (bmin, bmax) = rider.boundingBox
        // Keep helmet on the head — ignore runaway rider BB.
        let headY = min(1.55, max(0.95, bmin.y + (bmax.y - bmin.y) * 0.92))
        shell.position = SCNVector3(
            min(0.3, max(-0.2, (bmin.x + bmax.x) * 0.5 + (bmax.x - bmin.x) * 0.08)),
            headY,
            0
        )
        shell.castsShadow = true
        rider.addChildNode(shell)
    }

    /// Tiny soft seat pad under rider — reduces float/clip read without densify seat rewrite.
    private static func ensureSeatGapFill(on rider: SCNNode) {
        if rider.childNode(withName: "htSeatGapFill", recursively: false) != nil { return }
        let pad = SCNNode(geometry: SCNBox(width: 0.28, height: 0.04, length: 0.22, chamferRadius: 0.015))
        pad.geometry?.firstMaterial = Materials3D.saddlePad()
        pad.position = SCNVector3(0, 0.02, 0)
        pad.name = "htSeatGapFill"
        pad.castsShadow = false
        rider.addChildNode(pad)
    }
}
