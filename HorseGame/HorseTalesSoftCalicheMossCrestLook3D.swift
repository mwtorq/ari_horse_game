import SceneKit
import UIKit

/// Soft HT SoftCalicheMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalicheMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWieBlooms(on: root)
        addWieStems(on: root)
        addWieLeaves(on: root)
        addWieBees(on: root)
        addWieDew(on: root)
        addWieGrass(on: root)
        addWieButterfly(on: root)
        addWieStone(on: root)
        addWieSoil(on: root)
        addWieCloth(on: root)
        addWieBase(on: root)
        addWieShadow(on: root)
        polishSoftCalicheMossCrestMaterials(on: root)
    }

    private static func addWieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalicheMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWieStems(on root: SCNNode) {
        if root.childNode(withName: "htWieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalicheMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalicheMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWieBees(on root: SCNNode) {
        if root.childNode(withName: "htWieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalicheMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWieDew(on root: SCNNode) {
        if root.childNode(withName: "htWieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalicheMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWieGrass(on root: SCNNode) {
        if root.childNode(withName: "htWieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalicheMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalicheMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWieStone(on root: SCNNode) {
        if root.childNode(withName: "htWieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalicheMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWieSoil(on root: SCNNode) {
        if root.childNode(withName: "htWieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalicheMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWieCloth(on root: SCNNode) {
        if root.childNode(withName: "htWieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalicheMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWieBase(on root: SCNNode) {
        if root.childNode(withName: "htWieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalicheMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWieShadow(on root: SCNNode) {
        if root.childNode(withName: "htWieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWieShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalicheMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalicheMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
