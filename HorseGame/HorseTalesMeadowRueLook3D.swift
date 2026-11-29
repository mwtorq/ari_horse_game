import SceneKit
import UIKit

/// Soft HT MeadowRue accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMeadowRueLook3D {

    static func applyAll(on root: SCNNode) {
        addMruBlooms(on: root)
        addMruStems(on: root)
        addMruLeaves(on: root)
        addMruBees(on: root)
        addMruDew(on: root)
        addMruGrass(on: root)
        addMruButterfly(on: root)
        addMruStone(on: root)
        addMruSoil(on: root)
        addMruCloth(on: root)
        addMruBase(on: root)
        addMruShadow(on: root)
        polishMeadowRueMaterials(on: root)
    }

    private static func addMruBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMruBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.meadowRueBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.2, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMruStems(on root: SCNNode) {
        if root.childNode(withName: "htMruStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.meadowRueStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMruLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMruLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.meadowRueLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.23, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMruBees(on root: SCNNode) {
        if root.childNode(withName: "htMruBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.meadowRueBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.3, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMruDew(on root: SCNNode) {
        if root.childNode(withName: "htMruDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.meadowRueDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.11, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMruGrass(on root: SCNNode) {
        if root.childNode(withName: "htMruGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.meadowRueGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.22, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMruButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMruButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.meadowRueButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.36, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMruStone(on root: SCNNode) {
        if root.childNode(withName: "htMruStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.meadowRueStone(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMruSoil(on root: SCNNode) {
        if root.childNode(withName: "htMruSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.meadowRueSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMruCloth(on root: SCNNode) {
        if root.childNode(withName: "htMruCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.meadowRueCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMruBase(on root: SCNNode) {
        if root.childNode(withName: "htMruBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.meadowRueBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMruShadow(on root: SCNNode) {
        if root.childNode(withName: "htMruShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMruShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.meadowRueShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMeadowRueMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
