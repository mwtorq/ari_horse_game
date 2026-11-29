import SceneKit
import UIKit

/// Soft HT town plaza accents — fountain rim, market stalls, lamp posts, benches, sign posts.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTownLook3D {

    static func applyAll(on root: SCNNode) {
        addPlazaFountainRim(on: root)
        addMarketStallAwnings(on: root)
        addTownLampPosts(on: root)
        addPlazaBenchRing(on: root)
        addTownSignPosts(on: root)
        addCobbleRingAccents(on: root)
        addTownPlanterBoxes(on: root)
        polishTownMaterials(on: root)
    }

    // MARK: - Fountain

    /// Soft plaza fountain rim + contained bright water — never green ground.
    private static func addPlazaFountainRim(on root: SCNNode) {
        if root.childNode(withName: "htPlazaFountain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPlazaFountain"
        let p = WorldCoords3D.place(.townPlaza)
        let fountain = GeometryKit3D.plazaFountain()
        fountain.position = SCNVector3(p.x, 0, p.z)
        group.addChildNode(fountain)
        root.addChildNode(group)
    }

    // MARK: - Market stalls

    /// Soft market stall frames near shops — ranch wood + fabric.
    private static func addMarketStallAwnings(on root: SCNNode) {
        if root.childNode(withName: "htMarketStalls", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMarketStalls"
        let places: [(WorldPlace, UIColor)] = [
            (.maryTreats, UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 1)),
            (.garyTack, UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 1)),
            (.frankGarden, UIColor(red: 0.32, green: 0.48, blue: 0.30, alpha: 1)),
        ]
        for (place, color) in places {
            let p = WorldCoords3D.place(place)
            let stall = GeometryKit3D.marketStall(awningColor: color)
            stall.position = SCNVector3(p.x + 2.2, 0, p.z + 1.5)
            group.addChildNode(stall)
        }
        root.addChildNode(group)
    }

    // MARK: - Lamps

    /// Soft town lamp posts — warm glow omnis, ranch neutrals.
    private static func addTownLampPosts(on root: SCNNode) {
        if root.childNode(withName: "htTownLamps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTownLamps"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let lamp = GeometryKit3D.townLampPost()
            lamp.position = SCNVector3(p.x + cos(a) * 6.5, 0, p.z + sin(a) * 6.5)
            group.addChildNode(lamp)
        }
        root.addChildNode(group)
    }

    // MARK: - Benches

    /// Soft plaza bench ring.
    private static func addPlazaBenchRing(on root: SCNNode) {
        if root.childNode(withName: "htPlazaBenches", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPlazaBenches"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let a = Float(i) / 4 * .pi * 2 + 0.4
            let bench = GeometryKit3D.picnicBench()
            bench.position = SCNVector3(p.x + cos(a) * 4.0, 0, p.z + sin(a) * 4.0)
            bench.eulerAngles.y = a + .pi / 2
            group.addChildNode(bench)
        }
        root.addChildNode(group)
    }

    // MARK: - Sign posts

    /// Soft wayfinding sign posts at plaza exits.
    private static func addTownSignPosts(on root: SCNNode) {
        if root.childNode(withName: "htTownSigns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTownSigns"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let a = Float(i) / 4 * .pi * 2
            let sign = GeometryKit3D.trailMarker(labelIndex: i)
            sign.position = SCNVector3(p.x + cos(a) * 8.0, 0, p.z + sin(a) * 8.0)
            sign.eulerAngles.y = a
            group.addChildNode(sign)
        }
        root.addChildNode(group)
    }

    // MARK: - Cobbles

    /// Soft cobble ring stamps around fountain.
    private static func addCobbleRingAccents(on root: SCNNode) {
        if root.childNode(withName: "htCobbleRing", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCobbleRing"
        let p = WorldCoords3D.place(.townPlaza)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.cobbleStone
        mat.roughness.contents = NSNumber(value: 0.9)
        for i in 0..<12 {
            let a = Float(i) / 12 * .pi * 2
            let stone = SCNNode(geometry: SCNPlane(width: 1.2, height: 0.9))
            stone.geometry?.firstMaterial = mat
            stone.eulerAngles.x = -.pi / 2
            stone.position = SCNVector3(p.x + cos(a) * 2.8, 0.02, p.z + sin(a) * 2.8)
            stone.eulerAngles.y = a
            stone.castsShadow = false
            group.addChildNode(stone)
        }
        root.addChildNode(group)
    }

    // MARK: - Planters

    /// Soft town planter boxes with flower tufts.
    private static func addTownPlanterBoxes(on root: SCNNode) {
        if root.childNode(withName: "htTownPlanters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTownPlanters"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2 + 0.2
            let box = GeometryKit3D.windowBox(width: 0.9)
            box.position = SCNVector3(p.x + cos(a) * 5.2, 0.1, p.z + sin(a) * 5.2)
            group.addChildNode(box)
            let flower = GeometryKit3D.flowerTuft(scale: 0.9)
            flower.position = SCNVector3(p.x + cos(a) * 5.2, 0.28, p.z + sin(a) * 5.2)
            group.addChildNode(flower)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishTownMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("plaza") || name.contains("town") || name.contains("market")
                || name.contains("fountain") || name.contains("cobble") || name.contains("lamp")
                || name.contains("stall") else { return }
            for mat in geo.materials {
                if name.contains("water") || name.contains("fountain") && name.contains("fill") {
                    mat.roughness.contents = NSNumber(value: 0.18)
                    mat.metalness.contents = NSNumber(value: 0.35)
                    mat.multiply.contents = UIColor(red: 0.7, green: 0.88, blue: 1.0, alpha: 1)
                } else if name.contains("cobble") {
                    mat.lightingModel = .lambert
                    mat.roughness.contents = NSNumber(value: 0.92)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
