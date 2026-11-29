import SceneKit
import UIKit

/// Soft HT HeronPerch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHeronPerchLook3D {

    static func applyAll(on root: SCNNode) {
        addHrnBlooms(on: root)
        addHrnStems(on: root)
        addHrnLeaves(on: root)
        addHrnBees(on: root)
        addHrnDew(on: root)
        addHrnGrass(on: root)
        addHrnButterfly(on: root)
        addHrnStone(on: root)
        addHrnSoil(on: root)
        addHrnCloth(on: root)
        addHrnBase(on: root)
        addHrnShadow(on: root)
        polishHeronPerchMaterials(on: root)
    }

    private static func addHrnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHrnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.heronPerchBloom(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.45, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrnStems(on root: SCNNode) {
        if root.childNode(withName: "htHrnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.heronPerchStem(index: i)
            st.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.22, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHrnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.heronPerchLeaf(index: i)
            l.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.48, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHrnBees(on root: SCNNode) {
        if root.childNode(withName: "htHrnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.heronPerchBee(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i) * 0.12, 0.55, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrnDew(on root: SCNNode) {
        if root.childNode(withName: "htHrnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.heronPerchDew(index: i)
            d.position = SCNVector3(p.x + 1.05 + Float(i) * 0.08, 0.25, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHrnGrass(on root: SCNNode) {
        if root.childNode(withName: "htHrnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.heronPerchGrass(index: i)
            g.position = SCNVector3(p.x + 0.9 + Float(i) * 0.1, 0.47000000000000003, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHrnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHrnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.heronPerchButterfly(index: i)
            b.position = SCNVector3(p.x + 1.15 + Float(i) * 0.2, 0.6100000000000001, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrnStone(on root: SCNNode) {
        if root.childNode(withName: "htHrnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.heronPerchStone(index: i)
            st.position = SCNVector3(p.x + 0.85 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrnSoil(on root: SCNNode) {
        if root.childNode(withName: "htHrnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.heronPerchSoil()
        so.position = SCNVector3(p.x + 1.15, 0.03, p.z + -0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addHrnCloth(on root: SCNNode) {
        if root.childNode(withName: "htHrnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.heronPerchCloth()
        c.position = SCNVector3(p.x + 1.15, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHrnBase(on root: SCNNode) {
        if root.childNode(withName: "htHrnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.heronPerchBase()
        b.position = SCNVector3(p.x + 1.15, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHrnShadow(on root: SCNNode) {
        if root.childNode(withName: "htHrnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrnShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.heronPerchShadow()
        sh.position = SCNVector3(p.x + 1.15, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHeronPerchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
