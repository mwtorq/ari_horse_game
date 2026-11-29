import SceneKit
import UIKit

/// Soft HT corncrib accents near barn — slatted crib, cob piles, husk bins, scoop, ladder.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCorncribLook3D {

    static func applyAll(on root: SCNNode) {
        addSlattedCrib(on: root)
        addCobPiles(on: root)
        addHuskBins(on: root)
        addGrainScoop(on: root)
        addCribLadder(on: root)
        addMeshScreens(on: root)
        addShellingBench(on: root)
        addBushelBaskets(on: root)
        addCornStalkBundle(on: root)
        addRatGuard(on: root)
        addVentCupola(on: root)
        addCobCart(on: root)
        polishCorncribMaterials(on: root)
    }

    // MARK: - Slatted crib

    /// Soft raised slatted corncrib.
    private static func addSlattedCrib(on root: SCNNode) {
        if root.childNode(withName: "htCorncrib", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCorncrib"
        let p = WorldCoords3D.place(.barn)
        let crib = GeometryKit3D.slattedCorncrib()
        crib.position = SCNVector3(p.x + 9.0, 0, p.z + 6.0)
        group.addChildNode(crib)
        root.addChildNode(group)
    }

    // MARK: - Cob piles

    /// Soft ear / cob piles beside crib.
    private static func addCobPiles(on root: SCNNode) {
        if root.childNode(withName: "htCobPiles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCobPiles"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let pile = GeometryKit3D.cornCobPile(index: i)
            pile.position = SCNVector3(p.x + 7.5 + Float(i) * 0.7, 0, p.z + 4.5)
            group.addChildNode(pile)
        }
        root.addChildNode(group)
    }

    // MARK: - Husk bins

    /// Soft husk / chaff bins.
    private static func addHuskBins(on root: SCNNode) {
        if root.childNode(withName: "htHuskBins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHuskBins"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let bin = GeometryKit3D.huskBin(index: i)
            bin.position = SCNVector3(p.x + 10.5 + Float(i) * 0.85, 0, p.z + 4.0)
            group.addChildNode(bin)
        }
        root.addChildNode(group)
    }

    // MARK: - Scoop

    /// Soft grain scoop leaning on crib.
    private static func addGrainScoop(on root: SCNNode) {
        if root.childNode(withName: "htGrainScoop", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainScoop"
        let p = WorldCoords3D.place(.barn)
        let scoop = GeometryKit3D.grainScoop()
        scoop.position = SCNVector3(p.x + 8.2, 0.2, p.z + 5.2)
        scoop.eulerAngles.z = -0.4
        group.addChildNode(scoop)
        root.addChildNode(group)
    }

    // MARK: - Ladder

    /// Soft crib access ladder.
    private static func addCribLadder(on root: SCNNode) {
        if root.childNode(withName: "htCribLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCribLadder"
        let p = WorldCoords3D.place(.barn)
        let ladder = GeometryKit3D.cribLadder()
        ladder.position = SCNVector3(p.x + 8.3, 0, p.z + 6.0)
        ladder.eulerAngles.x = -0.15
        group.addChildNode(ladder)
        root.addChildNode(group)
    }

    // MARK: - Mesh screens

    /// Soft ventilated mesh panels.
    private static func addMeshScreens(on root: SCNNode) {
        if root.childNode(withName: "htMeshScreens", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeshScreens"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let panel = GeometryKit3D.cribMeshPanel()
            panel.position = SCNVector3(p.x + 9.0 + Float(i) * 1.2, 1.4, p.z + 7.1)
            group.addChildNode(panel)
        }
        root.addChildNode(group)
    }

    // MARK: - Shelling bench

    /// Soft corn-shelling bench.
    private static func addShellingBench(on root: SCNNode) {
        if root.childNode(withName: "htShellingBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShellingBench"
        let p = WorldCoords3D.place(.barn)
        let bench = GeometryKit3D.shellingBench()
        bench.position = SCNVector3(p.x + 7.0, 0, p.z + 5.5)
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    // MARK: - Bushel baskets

    /// Soft bushel baskets of shelled corn.
    private static func addBushelBaskets(on root: SCNNode) {
        if root.childNode(withName: "htBushelBaskets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBushelBaskets"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let basket = GeometryKit3D.bushelBasket(index: i)
            basket.position = SCNVector3(p.x + 6.5 + Float(i) * 0.55, 0, p.z + 4.8)
            group.addChildNode(basket)
        }
        root.addChildNode(group)
    }

    // MARK: - Stalk bundles

    /// Soft tied corn-stalk bundles.
    private static func addCornStalkBundle(on root: SCNNode) {
        if root.childNode(withName: "htCornStalks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCornStalks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let bundle = GeometryKit3D.cornStalkBundle(index: i)
            bundle.position = SCNVector3(p.x + 11.0 + Float(i) * 0.5, 0, p.z + 6.5)
            group.addChildNode(bundle)
        }
        root.addChildNode(group)
    }

    // MARK: - Rat guard

    /// Soft metal rat-guard collar on crib posts.
    private static func addRatGuard(on root: SCNNode) {
        if root.childNode(withName: "htRatGuard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRatGuard"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let collar = GeometryKit3D.cribRatGuard()
            let ox: Float = (i % 2 == 0) ? -1.1 : 1.1
            let oz: Float = (i < 2) ? -0.9 : 0.9
            collar.position = SCNVector3(p.x + 9.0 + ox, 0.55, p.z + 6.0 + oz)
            group.addChildNode(collar)
        }
        root.addChildNode(group)
    }

    // MARK: - Vent cupola

    /// Soft roof vent cupola accent.
    private static func addVentCupola(on root: SCNNode) {
        if root.childNode(withName: "htCribCupola", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCribCupola"
        let p = WorldCoords3D.place(.barn)
        let cupola = GeometryKit3D.cribVentCupola()
        cupola.position = SCNVector3(p.x + 9.0, 3.2, p.z + 6.0)
        group.addChildNode(cupola)
        root.addChildNode(group)
    }

    // MARK: - Cob cart

    /// Soft hand cart of cobs.
    private static func addCobCart(on root: SCNNode) {
        if root.childNode(withName: "htCobCart", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCobCart"
        let p = WorldCoords3D.place(.barn)
        let cart = GeometryKit3D.cobHandCart()
        cart.position = SCNVector3(p.x + 6.0, 0, p.z + 6.8)
        group.addChildNode(cart)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft weathered wood + warm corn gold — ranch neutrals, no chrome.
    private static func polishCorncribMaterials(on root: SCNNode) {
        let names = [
            "htCorncrib", "htCobPiles", "htHuskBins", "htGrainScoop",
            "htCribLadder", "htMeshScreens", "htShellingBench", "htBushelBaskets",
            "htCornStalks", "htRatGuard", "htCribCupola", "htCobCart",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("cob") || n.contains("corn") || n.contains("husk") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("mesh") || n.contains("guard") {
                        mat.roughness.contents = NSNumber(value: 0.7)
                        mat.metalness.contents = NSNumber(value: 0.15)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
