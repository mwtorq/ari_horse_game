import SceneKit
import UIKit

/// Soft HT SoftHieroglyphCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHieroglyphCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHieBlooms(on: root)
        addHieStems(on: root)
        addHieLeaves(on: root)
        addHieBees(on: root)
        addHieDew(on: root)
        addHieGrass(on: root)
        addHieButterfly(on: root)
        addHieStone(on: root)
        addHieSoil(on: root)
        addHieCloth(on: root)
        addHieBase(on: root)
        addHieShadow(on: root)
        polishSoftHieroglyphCrestMaterials(on: root)
    }

    private static func addHieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHieroglyphCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHieStems(on root: SCNNode) {
        if root.childNode(withName: "htHieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHieroglyphCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHieroglyphCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHieBees(on root: SCNNode) {
        if root.childNode(withName: "htHieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHieroglyphCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHieDew(on root: SCNNode) {
        if root.childNode(withName: "htHieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHieroglyphCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHieGrass(on root: SCNNode) {
        if root.childNode(withName: "htHieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHieroglyphCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHieroglyphCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHieStone(on root: SCNNode) {
        if root.childNode(withName: "htHieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHieroglyphCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHieSoil(on root: SCNNode) {
        if root.childNode(withName: "htHieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHieroglyphCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHieCloth(on root: SCNNode) {
        if root.childNode(withName: "htHieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHieroglyphCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHieBase(on root: SCNNode) {
        if root.childNode(withName: "htHieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHieroglyphCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHieShadow(on root: SCNNode) {
        if root.childNode(withName: "htHieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHieShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHieroglyphCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHieroglyphCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
