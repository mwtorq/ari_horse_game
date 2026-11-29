import SceneKit
import UIKit

/// Soft HT SoftHardpanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardpanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXieBlooms(on: root)
        addXieStems(on: root)
        addXieLeaves(on: root)
        addXieBees(on: root)
        addXieDew(on: root)
        addXieGrass(on: root)
        addXieButterfly(on: root)
        addXieStone(on: root)
        addXieSoil(on: root)
        addXieCloth(on: root)
        addXieBase(on: root)
        addXieShadow(on: root)
        polishSoftHardpanMossCrestMaterials(on: root)
    }

    private static func addXieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardpanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXieStems(on root: SCNNode) {
        if root.childNode(withName: "htXieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardpanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardpanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXieBees(on root: SCNNode) {
        if root.childNode(withName: "htXieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardpanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXieDew(on root: SCNNode) {
        if root.childNode(withName: "htXieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardpanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXieGrass(on root: SCNNode) {
        if root.childNode(withName: "htXieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardpanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardpanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXieStone(on root: SCNNode) {
        if root.childNode(withName: "htXieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardpanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXieSoil(on root: SCNNode) {
        if root.childNode(withName: "htXieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHardpanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXieCloth(on root: SCNNode) {
        if root.childNode(withName: "htXieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHardpanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXieBase(on root: SCNNode) {
        if root.childNode(withName: "htXieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHardpanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXieShadow(on root: SCNNode) {
        if root.childNode(withName: "htXieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXieShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHardpanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardpanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
