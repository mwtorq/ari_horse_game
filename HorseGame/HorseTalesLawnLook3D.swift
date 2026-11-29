import SceneKit
import UIKit

/// Soft HT lawn accents — croquet, picnic, bird bath, hedges, stepping pads, clothesline.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLawnLook3D {

    static func applyAll(on root: SCNNode) {
        addCroquetSet(on: root)
        addPicnicSpot(on: root)
        addBirdBath(on: root)
        addHedgeBorders(on: root)
        addSteppingPads(on: root)
        addClothesline(on: root)
        addWheelbarrowCorner(on: root)
        addLawnLanterns(on: root)
        polishLawnMaterials(on: root)
    }

    // MARK: - Croquet

    /// Soft croquet wickets and mallet stand.
    private static func addCroquetSet(on root: SCNNode) {
        if root.childNode(withName: "htCroquet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCroquet"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let wicket = GeometryKit3D.croquetWicket()
            let a = Float(i) / 6 * .pi * 2
            wicket.position = SCNVector3(p.x + cos(a) * 3.5, 0, p.z + sin(a) * 2.8)
            wicket.eulerAngles.y = a
            group.addChildNode(wicket)
        }
        let stand = GeometryKit3D.malletStand()
        stand.position = SCNVector3(p.x + 4.5, 0, p.z - 1.0)
        group.addChildNode(stand)
        root.addChildNode(group)
    }

    // MARK: - Picnic

    /// Soft picnic blanket + bench.
    private static func addPicnicSpot(on root: SCNNode) {
        if root.childNode(withName: "htLawnPicnic", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnPicnic"
        let p = WorldCoords3D.place(.lawn)
        let blanket = SCNNode(geometry: SCNPlane(width: 2.2, height: 1.6))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.picnicPlaid
        m.roughness.contents = NSNumber(value: 0.92)
        blanket.geometry?.firstMaterial = m
        blanket.eulerAngles.x = -.pi / 2
        blanket.position = SCNVector3(p.x - 3.5, 0.03, p.z + 2.0)
        blanket.castsShadow = false
        blanket.name = "htPicnicBlanket"
        group.addChildNode(blanket)
        let bench = GeometryKit3D.picnicBench()
        bench.position = SCNVector3(p.x - 3.5, 0, p.z + 3.4)
        group.addChildNode(bench)
        let basket = GeometryKit3D.harvestBasket()
        basket.position = SCNVector3(p.x - 2.6, 0, p.z + 2.2)
        group.addChildNode(basket)
        root.addChildNode(group)
    }

    // MARK: - Bird bath

    /// Soft stone bird bath with water disc.
    private static func addBirdBath(on root: SCNNode) {
        if root.childNode(withName: "htBirdBath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBirdBath"
        let p = WorldCoords3D.place(.lawn)
        let bath = GeometryKit3D.birdBath()
        bath.position = SCNVector3(p.x + 1.5, 0, p.z - 3.5)
        group.addChildNode(bath)
        root.addChildNode(group)
    }

    // MARK: - Hedges

    /// Soft hedge borders along lawn edge.
    private static func addHedgeBorders(on root: SCNNode) {
        if root.childNode(withName: "htLawnHedges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnHedges"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let hedge = GeometryKit3D.hedgeSection()
            hedge.position = SCNVector3(p.x - 5.0 + Float(i) * 1.3, 0, p.z + 5.0)
            group.addChildNode(hedge)
        }
        root.addChildNode(group)
    }

    // MARK: - Stepping pads

    /// Soft stone stepping pads across lawn.
    private static func addSteppingPads(on root: SCNNode) {
        if root.childNode(withName: "htLawnSteps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnSteps"
        let p = WorldCoords3D.place(.lawn)
        let mat = Materials3D.matte(
            UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        for i in 0..<7 {
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.05))
            (pad.geometry as? SCNCylinder)?.radialSegmentCount = 12
            pad.geometry?.firstMaterial = mat
            pad.position = SCNVector3(p.x - 1.0 + Float(i) * 0.7, 0.025, p.z - 0.5 + Float(i % 2) * 0.25)
            pad.castsShadow = false
            pad.name = "htLawnPad-\(i)"
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    // MARK: - Clothesline

    /// Soft clothesline with fabric cards.
    private static func addClothesline(on root: SCNNode) {
        if root.childNode(withName: "htClothesline", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htClothesline"
        let p = WorldCoords3D.place(.lawn)
        let line = GeometryKit3D.clothesline()
        line.position = SCNVector3(p.x + 6.0, 0, p.z + 1.5)
        group.addChildNode(line)
        root.addChildNode(group)
    }

    // MARK: - Wheelbarrow

    /// Soft wheelbarrow corner prop.
    private static func addWheelbarrowCorner(on root: SCNNode) {
        if root.childNode(withName: "htLawnBarro", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnBarro"
        let p = WorldCoords3D.place(.lawn)
        let barro = GeometryKit3D.wheelbarrow()
        barro.position = SCNVector3(p.x - 5.5, 0, p.z - 2.0)
        group.addChildNode(barro)
        root.addChildNode(group)
    }

    // MARK: - Lanterns

    /// Soft path lanterns at lawn corners.
    private static func addLawnLanterns(on root: SCNNode) {
        if root.childNode(withName: "htLawnLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnLanterns"
        let p = WorldCoords3D.place(.lawn)
        let offsets: [(Float, Float)] = [(5.5, 4.5), (-5.5, 4.5), (5.5, -4.5), (-5.5, -4.5)]
        for (dx, dz) in offsets {
            let lantern = GeometryKit3D.ranchLantern()
            lantern.position = SCNVector3(p.x + dx, 0.9, p.z + dz)
            group.addChildNode(lantern)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry turf props — fabric + stone, no chrome.
    private static func polishLawnMaterials(on root: SCNNode) {
        let names = [
            "htCroquet", "htLawnPicnic", "htBirdBath", "htLawnHedges",
            "htLawnSteps", "htClothesline", "htLawnBarro", "htLawnLanterns",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("fabric") || n.contains("blanket") || n.contains("cloth") {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("stone") || n.contains("bath") || n.contains("pad") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
