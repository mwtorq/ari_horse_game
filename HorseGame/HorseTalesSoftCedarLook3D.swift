import SceneKit
import UIKit

/// Soft HT SoftCedar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCedarLook3D {

    static func applyAll(on root: SCNNode) {
        addScdBlooms(on: root)
        addScdStems(on: root)
        addScdLeaves(on: root)
        addScdBees(on: root)
        addScdDew(on: root)
        addScdGrass(on: root)
        addScdButterfly(on: root)
        addScdStone(on: root)
        addScdSoil(on: root)
        addScdCloth(on: root)
        addScdBase(on: root)
        addScdShadow(on: root)
        polishSoftCedarMaterials(on: root)
    }

    private static func addScdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCedarBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScdStems(on root: SCNNode) {
        if root.childNode(withName: "htScdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCedarStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCedarLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScdBees(on root: SCNNode) {
        if root.childNode(withName: "htScdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCedarBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScdDew(on root: SCNNode) {
        if root.childNode(withName: "htScdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCedarDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScdGrass(on root: SCNNode) {
        if root.childNode(withName: "htScdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCedarGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCedarButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScdStone(on root: SCNNode) {
        if root.childNode(withName: "htScdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCedarStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScdSoil(on root: SCNNode) {
        if root.childNode(withName: "htScdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softCedarSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addScdCloth(on root: SCNNode) {
        if root.childNode(withName: "htScdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softCedarCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addScdBase(on root: SCNNode) {
        if root.childNode(withName: "htScdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softCedarBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addScdShadow(on root: SCNNode) {
        if root.childNode(withName: "htScdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScdShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softCedarShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftCedarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
