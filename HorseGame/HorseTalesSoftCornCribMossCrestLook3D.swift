import SceneKit
import UIKit

/// Soft HT SoftCornCribMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornCribMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJtjBlooms(on: root)
        addJtjStems(on: root)
        addJtjLeaves(on: root)
        addJtjBees(on: root)
        addJtjDew(on: root)
        addJtjGrass(on: root)
        addJtjButterfly(on: root)
        addJtjStone(on: root)
        addJtjSoil(on: root)
        addJtjCloth(on: root)
        addJtjBase(on: root)
        addJtjShadow(on: root)
        polishSoftCornCribMossCrestMaterials(on: root)
    }

    private static func addJtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornCribMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtjStems(on root: SCNNode) {
        if root.childNode(withName: "htJtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornCribMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornCribMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJtjBees(on root: SCNNode) {
        if root.childNode(withName: "htJtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornCribMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtjDew(on root: SCNNode) {
        if root.childNode(withName: "htJtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornCribMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htJtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornCribMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornCribMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtjStone(on root: SCNNode) {
        if root.childNode(withName: "htJtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornCribMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htJtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornCribMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htJtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornCribMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtjBase(on root: SCNNode) {
        if root.childNode(withName: "htJtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornCribMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htJtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornCribMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornCribMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
