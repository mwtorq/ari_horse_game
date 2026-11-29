import SceneKit
import UIKit

/// Soft HT SoftBirch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirchLook3D {

    static func applyAll(on root: SCNNode) {
        addSbiBlooms(on: root)
        addSbiStems(on: root)
        addSbiLeaves(on: root)
        addSbiBees(on: root)
        addSbiDew(on: root)
        addSbiGrass(on: root)
        addSbiButterfly(on: root)
        addSbiStone(on: root)
        addSbiSoil(on: root)
        addSbiCloth(on: root)
        addSbiBase(on: root)
        addSbiShadow(on: root)
        polishSoftBirchMaterials(on: root)
    }

    private static func addSbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirchBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.4, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbiStems(on root: SCNNode) {
        if root.childNode(withName: "htSbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirchStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.2, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirchLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.43, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbiBees(on root: SCNNode) {
        if root.childNode(withName: "htSbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirchBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.5, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbiDew(on root: SCNNode) {
        if root.childNode(withName: "htSbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirchDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.22, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirchGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.42, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirchButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.56, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbiStone(on root: SCNNode) {
        if root.childNode(withName: "htSbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirchStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softBirchSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softBirchCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSbiBase(on root: SCNNode) {
        if root.childNode(withName: "htSbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softBirchBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbiShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softBirchShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftBirchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
