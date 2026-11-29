import SceneKit
import UIKit

/// Soft HT trail / path accents — dirt ribbons, hoof prints, wayfinding stones, culverts.
/// Sibling post-build only; never owns RanchSCNWorld densify path meshes or #43 biome configs.
enum HorseTalesTrailLook3D {

    static func applyAll(on root: SCNNode) {
        addHouseBarnPathRibbons(on: root)
        addHoofPrintStamps(on: root)
        addWayfindingStones(on: root)
        addTrailCulvert(on: root)
        addMeadowSpurPath(on: root)
        addBeachBoardwalkPlanks(on: root)
        addForestNeedlePath(on: root)
        polishPathMaterials(on: root)
    }

    // MARK: - House→barn path

    /// Soft dirt path ribbons house→barn — dry ranch path, feathered edges.
    private static func addHouseBarnPathRibbons(on root: SCNNode) {
        if root.childNode(withName: "htHouseBarnPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHouseBarnPath"
        let a = WorldCoords3D.place(.house)
        let b = WorldCoords3D.place(.barn)
        let mat = pathMaterial()
        for i in 0..<12 {
            let t = 0.08 + Float(i) * 0.075
            let card = SCNNode(geometry: SCNPlane(width: 2.4, height: 1.5))
            card.geometry?.firstMaterial = mat
            card.eulerAngles.x = -.pi / 2
            card.position = SCNVector3(
                a.x + (b.x - a.x) * t,
                0.02,
                a.z + (b.z - a.z) * t
            )
            card.eulerAngles.y = atan2(b.x - a.x, b.z - a.z)
            card.castsShadow = false
            card.name = "htPathRibbon-\(i)"
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Hoof prints

    /// Soft hoof-print stamps along pasture approach — HT trail life.
    private static func addHoofPrintStamps(on root: SCNNode) {
        if root.childNode(withName: "htHoofPrints", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoofPrints"
        let a = WorldCoords3D.place(.pasture)
        let b = WorldCoords3D.place(.barn)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.hoofPrint
        mat.transparency = 0.55
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<14 {
            let t = 0.1 + Float(i) * 0.06
            let print = SCNNode(geometry: SCNPlane(width: 0.28, height: 0.32))
            print.geometry?.firstMaterial = mat
            print.eulerAngles.x = -.pi / 2
            let side: Float = i % 2 == 0 ? -0.25 : 0.25
            print.position = SCNVector3(
                a.x + (b.x - a.x) * t + side,
                0.025,
                a.z + (b.z - a.z) * t
            )
            print.eulerAngles.y = atan2(b.x - a.x, b.z - a.z) + Float(i % 3) * 0.05
            print.castsShadow = false
            group.addChildNode(print)
        }
        root.addChildNode(group)
    }

    // MARK: - Wayfinding stones

    /// Soft chunky wayfinding stones at trail forks — never Minecraft cubes.
    private static func addWayfindingStones(on root: SCNNode) {
        if root.childNode(withName: "htWayStones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWayStones"
        let hubs: [WorldPlace] = [.townPlaza, .well, .wildMeadow, .orchard]
        for (i, place) in hubs.enumerated() {
            let p = WorldCoords3D.place(place)
            let cairn = GeometryKit3D.waystoneCairn()
            cairn.position = SCNVector3(p.x + 1.5, 0, p.z - 1.2)
            cairn.eulerAngles.y = Float(i) * 0.7
            group.addChildNode(cairn)
        }
        root.addChildNode(group)
    }

    // MARK: - Culvert

    /// Soft trail culvert under house→barn mid-path — ranch drainage charm.
    private static func addTrailCulvert(on root: SCNNode) {
        if root.childNode(withName: "htTrailCulvert", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailCulvert"
        let a = WorldCoords3D.place(.house)
        let b = WorldCoords3D.place(.barn)
        let t: Float = 0.42
        let culvert = GeometryKit3D.trailCulvert()
        culvert.position = SCNVector3(
            a.x + (b.x - a.x) * t,
            0,
            a.z + (b.z - a.z) * t
        )
        culvert.eulerAngles.y = atan2(b.x - a.x, b.z - a.z) + .pi / 2
        group.addChildNode(culvert)
        root.addChildNode(group)
    }

    // MARK: - Meadow spur

    /// Soft spur path meadow→forest edge.
    private static func addMeadowSpurPath(on root: SCNNode) {
        if root.childNode(withName: "htMeadowSpur", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowSpur"
        let a = WorldCoords3D.place(.wildMeadow)
        let b = WorldCoords3D.place(.forest)
        let mat = pathMaterial()
        for i in 0..<8 {
            let t = 0.1 + Float(i) * 0.1
            let card = SCNNode(geometry: SCNPlane(width: 1.8, height: 1.2))
            card.geometry?.firstMaterial = mat
            card.eulerAngles.x = -.pi / 2
            card.position = SCNVector3(
                a.x + (b.x - a.x) * t,
                0.02,
                a.z + (b.z - a.z) * t
            )
            card.eulerAngles.y = atan2(b.x - a.x, b.z - a.z)
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Beach boardwalk

    /// Soft boardwalk planks at beach approach — dry wood, not plastic.
    private static func addBeachBoardwalkPlanks(on root: SCNNode) {
        if root.childNode(withName: "htBeachBoardwalk", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeachBoardwalk"
        let p = WorldCoords3D.place(.beach)
        let mat = Materials3D.wood(UIColor(red: 0.62, green: 0.52, blue: 0.36, alpha: 1))
        for i in 0..<10 {
            let plank = GeometryKit3D.boardwalkPlank(material: mat)
            plank.position = SCNVector3(p.x - 4.0 + Float(i) * 0.85, 0.06, p.z + 0.5)
            plank.eulerAngles.y = 0.05 * Float(i % 3 - 1)
            group.addChildNode(plank)
        }
        root.addChildNode(group)
    }

    // MARK: - Forest needle path

    /// Soft needle-carpet path stamps in forest — dry brown, never green wet.
    private static func addForestNeedlePath(on root: SCNNode) {
        if root.childNode(withName: "htNeedlePath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htNeedlePath"
        let p = WorldCoords3D.place(.forest)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.needlePath
        mat.roughness.contents = NSNumber(value: 0.96)
        mat.metalness.contents = NSNumber(value: 0.0)
        for i in 0..<7 {
            let card = SCNNode(geometry: SCNPlane(width: 2.0, height: 1.4))
            card.geometry?.firstMaterial = mat
            card.eulerAngles.x = -.pi / 2
            card.position = SCNVector3(
                p.x + Float(i) * 1.6 - 4.5,
                0.03,
                p.z + sin(Float(i)) * 0.8
            )
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft path material polish — dry dirt, feathered AO, ban pond-green.
    private static func polishPathMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("path") || name.contains("trail") || name.contains("road")
                || name.contains("boardwalk") || name.contains("hoof") else { return }
            for mat in geo.materials {
                mat.lightingModel = .lambert
                mat.roughness.contents = NSNumber(value: 0.95)
                mat.metalness.contents = NSNumber(value: 0.0)
                if mat.multiply.contents == nil {
                    mat.multiply.contents = UIColor(red: 0.92, green: 0.88, blue: 0.80, alpha: 1)
                }
            }
        }
    }

    private static func pathMaterial() -> SCNMaterial {
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.pathRibbon
        m.roughness.contents = NSNumber(value: 0.96)
        m.metalness.contents = NSNumber(value: 0.0)
        m.writesToDepthBuffer = false
        m.transparency = 0.85
        return m
    }
}
