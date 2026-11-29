import SceneKit
import UIKit

/// Soft HT SoftEasterBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasterBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHcjBlooms(on: root)
        addHcjStems(on: root)
        addHcjLeaves(on: root)
        addHcjBees(on: root)
        addHcjDew(on: root)
        addHcjGrass(on: root)
        addHcjButterfly(on: root)
        addHcjStone(on: root)
        addHcjSoil(on: root)
        addHcjCloth(on: root)
        addHcjBase(on: root)
        addHcjShadow(on: root)
        polishSoftEasterBasketMossCrestMaterials(on: root)
    }

    private static func addHcjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHcjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasterBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHcjStems(on root: SCNNode) {
        if root.childNode(withName: "htHcjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasterBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHcjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHcjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasterBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHcjBees(on root: SCNNode) {
        if root.childNode(withName: "htHcjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasterBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHcjDew(on root: SCNNode) {
        if root.childNode(withName: "htHcjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasterBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHcjGrass(on root: SCNNode) {
        if root.childNode(withName: "htHcjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasterBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHcjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHcjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasterBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHcjStone(on root: SCNNode) {
        if root.childNode(withName: "htHcjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasterBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHcjSoil(on root: SCNNode) {
        if root.childNode(withName: "htHcjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasterBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHcjCloth(on root: SCNNode) {
        if root.childNode(withName: "htHcjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasterBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHcjBase(on root: SCNNode) {
        if root.childNode(withName: "htHcjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasterBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHcjShadow(on root: SCNNode) {
        if root.childNode(withName: "htHcjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEasterBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasterBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
