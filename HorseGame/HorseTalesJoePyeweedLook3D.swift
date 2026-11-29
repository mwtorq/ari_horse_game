import SceneKit
import UIKit

/// Soft HT JoePyeweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesJoePyeweedLook3D {

    static func applyAll(on root: SCNNode) {
        addJpwBlooms(on: root)
        addJpwStems(on: root)
        addJpwLeaves(on: root)
        addJpwBees(on: root)
        addJpwDew(on: root)
        addJpwGrass(on: root)
        addJpwButterfly(on: root)
        addJpwStone(on: root)
        addJpwSoil(on: root)
        addJpwCloth(on: root)
        addJpwBase(on: root)
        addJpwShadow(on: root)
        polishJoePyeweedMaterials(on: root)
    }

    private static func addJpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.joePyeweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.26, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpwStems(on root: SCNNode) {
        if root.childNode(withName: "htJpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.joePyeweedStem(index: i)
            st.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.13, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.joePyeweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.29, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJpwBees(on root: SCNNode) {
        if root.childNode(withName: "htJpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.joePyeweedBee(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i) * 0.12, 0.36, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpwDew(on root: SCNNode) {
        if root.childNode(withName: "htJpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.joePyeweedDew(index: i)
            d.position = SCNVector3(p.x + -0.35 + Float(i) * 0.08, 0.14, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htJpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.joePyeweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.5 + Float(i) * 0.1, 0.28, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.joePyeweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.2, 0.42, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpwStone(on root: SCNNode) {
        if root.childNode(withName: "htJpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.joePyeweedStone(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htJpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.joePyeweedSoil()
        so.position = SCNVector3(p.x + -0.25, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addJpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htJpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.joePyeweedCloth()
        c.position = SCNVector3(p.x + -0.25, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addJpwBase(on root: SCNNode) {
        if root.childNode(withName: "htJpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.joePyeweedBase()
        b.position = SCNVector3(p.x + -0.25, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addJpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htJpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.joePyeweedShadow()
        sh.position = SCNVector3(p.x + -0.25, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishJoePyeweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
