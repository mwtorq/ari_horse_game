import SceneKit
import UIKit

/// Complementary HT env accents owned by the art-match track.
/// Does not edit RanchSCNWorld densify geometry — adds sibling accent nodes only.
enum HorseTalesEnvAccents3D {

    static func applyAll(on root: SCNNode) {
        addArenaDustRings(on: root)
        addWashRackMats(on: root)
        addOrchardFallenFruit(on: root)
        addBeachDriftFoam(on: root)
        addForestNeedleCarpet(on: root)
        addGardenSoilBeds(on: root)
        addRaceRailSoftAO(on: root)
        addHousePorchShade(on: root)
    }

    /// Soft dirt rings at show arenas — dry ochre, never green water.
    private static func addArenaDustRings(on root: SCNNode) {
        if root.childNode(withName: "htArenaDust", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaDust"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.dirtStamp
        mat.transparent.contents = TextureFactory3D.dirtStamp
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        let arenas: [WorldPlace] = [.jumpArena, .dressageArena, .barrelArena, .raceTrack]
        for place in arenas {
            let p = WorldCoords3D.place(place)
            for i in 0..<6 {
                let a = Float(i) / 6 * .pi * 2
                let r: Float = place == .raceTrack ? 6.5 : 4.2
                let stamp = SCNNode(geometry: SCNPlane(width: 2.8, height: 1.8))
                stamp.geometry?.firstMaterial = mat
                stamp.eulerAngles.x = -.pi / 2
                stamp.position = SCNVector3(p.x + cos(a) * r, 0.02, p.z + sin(a) * r * 0.7)
                stamp.renderingOrder = -1
                group.addChildNode(stamp)
            }
        }
        root.addChildNode(group)
    }

    /// Rubber wash mats — ranch neutrals.
    private static func addWashRackMats(on root: SCNNode) {
        if root.childNode(withName: "htWashMats", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashMats"
        let p = WorldCoords3D.place(.washRack)
        let mat = Materials3D.matte(UIColor(red: 0.22, green: 0.24, blue: 0.26, alpha: 1), roughness: 0.95)
        for i in 0..<3 {
            let matNode = SCNNode(geometry: SCNBox(width: 1.1, height: 0.04, length: 0.7, chamferRadius: 0.02))
            matNode.geometry?.firstMaterial = mat
            matNode.position = SCNVector3(p.x + Float(i) * 1.2 - 1.2, 0.03, p.z)
            matNode.castsShadow = false
            group.addChildNode(matNode)
        }
        root.addChildNode(group)
    }

    /// Soft fallen apples near orchard — charming HT prop accents.
    private static func addOrchardFallenFruit(on root: SCNNode) {
        if root.childNode(withName: "htOrchardFruit", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardFruit"
        let p = WorldCoords3D.place(.orchard)
        let apple = Materials3D.satin(UIColor(red: 0.72, green: 0.18, blue: 0.14, alpha: 1), roughness: 0.55)
        let offsets: [(Float, Float)] = [
            (1.2, 0.4), (-0.8, 1.1), (0.3, -1.4), (2.1, -0.6), (-1.6, -0.2),
            (1.8, 1.5), (-2.0, 0.8), (0.6, 2.0), (-0.4, -2.1), (2.4, 0.9),
        ]
        for (dx, dz) in offsets {
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.07))
            (fruit.geometry as? SCNSphere)?.segmentCount = 12
            fruit.geometry?.firstMaterial = apple
            fruit.position = SCNVector3(p.x + dx, 0.07, p.z + dz)
            fruit.castsShadow = true
            group.addChildNode(fruit)
        }
        root.addChildNode(group)
    }

    /// Soft beach foam cards — bright HT water edge, contained to beach only.
    private static func addBeachDriftFoam(on root: SCNNode) {
        if root.childNode(withName: "htBeachFoam", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeachFoam"
        let p = WorldCoords3D.place(.beach)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.waterFoam
        mat.transparent.contents = TextureFactory3D.waterFoam
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        for i in 0..<10 {
            let card = SCNNode(geometry: SCNPlane(width: 1.4, height: 0.55))
            card.geometry?.firstMaterial = mat
            card.eulerAngles.x = -.pi / 2
            card.position = SCNVector3(p.x + Float(i) * 0.9 - 4.0, 0.03, p.z + 2.2 + Float(i % 3) * 0.15)
            card.renderingOrder = 2
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    /// Soft needle carpet under forest hub — dry brown, not pond green.
    private static func addForestNeedleCarpet(on root: SCNNode) {
        if root.childNode(withName: "htNeedleCarpet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htNeedleCarpet"
        let p = WorldCoords3D.place(.forest)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.needleCarpet
        mat.transparent.contents = TextureFactory3D.needleCarpet
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let stamp = SCNNode(geometry: SCNPlane(width: 2.6, height: 2.0))
            stamp.geometry?.firstMaterial = mat
            stamp.eulerAngles.x = -.pi / 2
            stamp.position = SCNVector3(p.x + cos(a) * 3.2, 0.015, p.z + sin(a) * 3.2)
            stamp.renderingOrder = -1
            group.addChildNode(stamp)
        }
        root.addChildNode(group)
    }

    /// Garden soil beds — dry dirt, raised edges.
    private static func addGardenSoilBeds(on root: SCNNode) {
        if root.childNode(withName: "htGardenBeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGardenBeds"
        let p = WorldCoords3D.place(.gardenPlots)
        let soil = Materials3D.dirt()
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for row in 0..<2 {
            for col in 0..<3 {
                let bed = SCNNode(geometry: SCNBox(width: 1.6, height: 0.12, length: 0.9, chamferRadius: 0.03))
                bed.geometry?.firstMaterial = soil
                bed.position = SCNVector3(
                    p.x + Float(col) * 1.9 - 1.9,
                    0.08,
                    p.z + Float(row) * 1.2 - 0.6
                )
                bed.castsShadow = true
                // Soft wood edge frame
                let frame = SCNNode(geometry: SCNBox(width: 1.7, height: 0.08, length: 1.0, chamferRadius: 0.02))
                frame.geometry?.firstMaterial = wood
                frame.position = SCNVector3(0, -0.02, 0)
                bed.addChildNode(frame)
                group.addChildNode(bed)
            }
        }
        root.addChildNode(group)
    }

    /// Soft AO under race rails — cool HT shadow, not green blob.
    private static func addRaceRailSoftAO(on root: SCNNode) {
        if root.childNode(withName: "htRaceRailAO", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceRailAO"
        let p = WorldCoords3D.place(.raceTrack)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.htSoftContactAO
        mat.transparent.contents = TextureFactory3D.htSoftContactAO
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        for i in 0..<12 {
            let a = Float(i) / 12 * .pi * 2
            let stamp = SCNNode(geometry: SCNPlane(width: 1.8, height: 0.7))
            stamp.geometry?.firstMaterial = mat
            stamp.eulerAngles.x = -.pi / 2
            stamp.position = SCNVector3(p.x + cos(a) * 8.5, 0.012, p.z + sin(a) * 4.5)
            stamp.renderingOrder = -2
            group.addChildNode(stamp)
        }
        root.addChildNode(group)
    }

    /// Soft porch shade plane at house — cool HT shadow.
    private static func addHousePorchShade(on root: SCNNode) {
        if root.childNode(withName: "htPorchShade", recursively: false) != nil { return }
        let p = WorldCoords3D.place(.house)
        let shade = SCNNode(geometry: SCNPlane(width: 3.2, height: 2.0))
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = UIColor(red: 0.12, green: 0.18, blue: 0.28, alpha: 0.22)
        mat.transparent.contents = UIColor(white: 0, alpha: 0.22)
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        shade.geometry?.firstMaterial = mat
        shade.eulerAngles.x = -.pi / 2
        shade.position = SCNVector3(p.x + 0.6, 0.02, p.z + 1.4)
        shade.name = "htPorchShade"
        shade.renderingOrder = -1
        root.addChildNode(shade)
    }
}
