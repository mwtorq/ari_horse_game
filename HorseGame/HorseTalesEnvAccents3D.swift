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
        addWellCobbles(on: root)
        addPlazaStoneRing(on: root)
        addTackShopDisplay(on: root)
        addTreatShopBarrels(on: root)
        addMeadowLanternGlow(on: root)
        addLawnSteppingPads(on: root)
        addPastureTroughAndHitch(on: root)
        addBarnHayStack(on: root)
    }

    /// Soft pasture trough + hitch — contained water, ranch wood.
    private static func addPastureTroughAndHitch(on root: SCNNode) {
        if root.childNode(withName: "htPastureTroughHitch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPastureTroughHitch"
        let p = WorldCoords3D.place(.pasture)
        let trough = GeometryKit3D.waterTrough()
        trough.position = SCNVector3(p.x - 3.5, 0, p.z + 2.0)
        group.addChildNode(trough)
        let hitch = GeometryKit3D.hitchRail(width: 2.4)
        hitch.position = SCNVector3(p.x + 4.0, 0, p.z + 3.5)
        group.addChildNode(hitch)
        root.addChildNode(group)
    }

    /// Soft hay bale stack near barn — HT charm prop.
    private static func addBarnHayStack(on root: SCNNode) {
        if root.childNode(withName: "htBarnHay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarnHay"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let bale = GeometryKit3D.hayBale()
            bale.position = SCNVector3(
                p.x + 4.5 + Float(i % 2) * 0.75,
                0.22 + Float(i / 2) * 0.45,
                p.z + Float(i % 3) * 0.55 - 0.55
            )
            bale.eulerAngles.y = Float(i) * 0.3
            group.addChildNode(bale)
        }
        root.addChildNode(group)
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

    /// Dry stone cobbles around well — ranch neutrals, not green water.
    private static func addWellCobbles(on root: SCNNode) {
        if root.childNode(withName: "htWellCobbles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellCobbles"
        let p = WorldCoords3D.place(.well)
        let mat = Materials3D.stonePaver()
        for i in 0..<10 {
            let a = Float(i) / 10 * .pi * 2
            let stone = GeometryKit3D.chunkyRock(radius: 0.22, squashY: 0.35, stretchZ: 1.1, material: mat)
            stone.position = SCNVector3(p.x + cos(a) * 1.6, 0.04, p.z + sin(a) * 1.6)
            stone.eulerAngles.y = a
            group.addChildNode(stone)
        }
        root.addChildNode(group)
    }

    /// Plaza stone ring under town planters — dry pavers.
    private static func addPlazaStoneRing(on root: SCNNode) {
        if root.childNode(withName: "htPlazaStone", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPlazaStone"
        let p = WorldCoords3D.place(.townPlaza)
        let mat = Materials3D.stonePaver()
        for i in 0..<12 {
            let a = Float(i) / 12 * .pi * 2
            let tile = SCNNode(geometry: SCNBox(width: 0.85, height: 0.05, length: 0.55, chamferRadius: 0.02))
            tile.geometry?.firstMaterial = mat
            tile.position = SCNVector3(p.x + cos(a) * 4.2, 0.03, p.z + sin(a) * 4.2)
            tile.eulerAngles.y = a
            tile.castsShadow = false
            group.addChildNode(tile)
        }
        root.addChildNode(group)
    }

    /// Soft tack rail blankets at Gary's — ranch neutrals (navy/tan, never pink).
    private static func addTackShopDisplay(on root: SCNNode) {
        if root.childNode(withName: "htTackDisplay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackDisplay"
        let p = WorldCoords3D.place(.garyTack)
        let pad = Materials3D.saddlePad()
        let leather = Materials3D.leather()
        for i in 0..<3 {
            let blanket = SCNNode(geometry: SCNBox(width: 0.55, height: 0.04, length: 0.7, chamferRadius: 0.015))
            blanket.geometry?.firstMaterial = i == 1 ? leather : pad
            blanket.position = SCNVector3(p.x + Float(i) * 0.7 - 0.7, 0.9, p.z + 0.8)
            blanket.eulerAngles.x = -0.15
            blanket.castsShadow = true
            group.addChildNode(blanket)
        }
        root.addChildNode(group)
    }

    /// Treat shop barrels — wood + rope, charming HT props.
    private static func addTreatShopBarrels(on root: SCNNode) {
        if root.childNode(withName: "htTreatBarrels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTreatBarrels"
        let p = WorldCoords3D.place(.maryTreats)
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rope = Materials3D.rope()
        for i in 0..<4 {
            let barrel = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.55))
            barrel.geometry?.firstMaterial = wood
            barrel.position = SCNVector3(p.x + Float(i % 2) * 0.7 - 0.35, 0.28, p.z + Float(i / 2) * 0.7 - 0.35)
            barrel.castsShadow = true
            let band = SCNNode(geometry: SCNTorus(ringRadius: 0.29, pipeRadius: 0.025))
            band.geometry?.firstMaterial = rope
            band.position.y = 0.05
            barrel.addChildNode(band)
            group.addChildNode(barrel)
        }
        root.addChildNode(group)
    }

    /// Soft warm lantern cards at wild meadow — HT evening cue without plastic HDR.
    private static func addMeadowLanternGlow(on root: SCNNode) {
        if root.childNode(withName: "htMeadowGlow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowGlow"
        let p = WorldCoords3D.place(.wildMeadow)
        let glowMat = SCNMaterial()
        glowMat.lightingModel = .constant
        glowMat.diffuse.contents = UIColor(red: 1.0, green: 0.82, blue: 0.45, alpha: 0.35)
        glowMat.transparent.contents = UIColor(white: 0, alpha: 0.35)
        glowMat.transparencyMode = .aOne
        glowMat.writesToDepthBuffer = false
        for i in 0..<5 {
            let a = Float(i) / 5 * .pi * 2
            let post = GeometryKit3D.softCapsule(radius: 0.04, height: 1.4, material: Materials3D.wood())
            post.position = SCNVector3(p.x + cos(a) * 5.5, 0.7, p.z + sin(a) * 5.5)
            let glow = SCNNode(geometry: SCNPlane(width: 0.8, height: 0.8))
            glow.geometry?.firstMaterial = glowMat
            glow.position = SCNVector3(0, 0.75, 0)
            glow.constraints = [SCNBillboardConstraint()]
            glow.renderingOrder = 4
            post.addChildNode(glow)
            // Soft omni warmth
            let lamp = SCNNode()
            lamp.light = SCNLight()
            lamp.light?.type = .omni
            lamp.light?.color = UIColor(red: 1.0, green: 0.78, blue: 0.48, alpha: 1)
            lamp.light?.intensity = 180
            lamp.light?.attenuationStartDistance = 0.3
            lamp.light?.attenuationEndDistance = 8
            lamp.position = SCNVector3(0, 0.7, 0)
            post.addChildNode(lamp)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    /// Soft lawn stepping pads — stone pavers, dry.
    private static func addLawnSteppingPads(on root: SCNNode) {
        if root.childNode(withName: "htLawnPads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnPads"
        let lawn = WorldCoords3D.place(.lawn)
        let house = WorldCoords3D.place(.house)
        let mat = Materials3D.stonePaver()
        for t in stride(from: Float(0.15), through: 0.9, by: 0.12) {
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.06))
            pad.geometry?.firstMaterial = mat
            pad.position = SCNVector3(
                house.x + (lawn.x - house.x) * t,
                0.03,
                house.z + (lawn.z - house.z) * t
            )
            pad.castsShadow = false
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }
}
