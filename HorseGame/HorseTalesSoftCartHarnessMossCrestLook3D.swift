import SceneKit
import UIKit

/// Soft HT SoftCartHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCartHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYWBlooms(on: root)
        addBYWStems(on: root)
        addBYWLeaves(on: root)
        addBYWBees(on: root)
        addBYWDew(on: root)
        addBYWGrass(on: root)
        addBYWButterfly(on: root)
        addBYWStone(on: root)
        addBYWSoil(on: root)
        addBYWCloth(on: root)
        addBYWBase(on: root)
        addBYWShadow(on: root)
        polishSoftCartHarnessMossCrestMaterials(on: root)
    }

    private static func addBYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCartHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYWStems(on root: SCNNode) {
        if root.childNode(withName: "htBYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCartHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCartHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYWBees(on root: SCNNode) {
        if root.childNode(withName: "htBYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCartHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYWDew(on root: SCNNode) {
        if root.childNode(withName: "htBYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCartHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCartHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCartHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYWStone(on root: SCNNode) {
        if root.childNode(withName: "htBYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCartHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCartHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCartHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYWBase(on root: SCNNode) {
        if root.childNode(withName: "htBYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCartHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCartHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCartHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
