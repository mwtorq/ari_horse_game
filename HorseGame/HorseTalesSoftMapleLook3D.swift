import SceneKit
import UIKit

/// Soft HT SoftMaple accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMapleLook3D {

    static func applyAll(on root: SCNNode) {
        addSmpBlooms(on: root)
        addSmpStems(on: root)
        addSmpLeaves(on: root)
        addSmpBees(on: root)
        addSmpDew(on: root)
        addSmpGrass(on: root)
        addSmpButterfly(on: root)
        addSmpStone(on: root)
        addSmpSoil(on: root)
        addSmpCloth(on: root)
        addSmpBase(on: root)
        addSmpShadow(on: root)
        polishSoftMapleMaterials(on: root)
    }

    private static func addSmpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMapleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmpStems(on root: SCNNode) {
        if root.childNode(withName: "htSmpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMapleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMapleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmpBees(on root: SCNNode) {
        if root.childNode(withName: "htSmpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMapleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmpDew(on root: SCNNode) {
        if root.childNode(withName: "htSmpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMapleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMapleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMapleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmpStone(on root: SCNNode) {
        if root.childNode(withName: "htSmpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMapleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softMapleSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSmpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softMapleCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSmpBase(on root: SCNNode) {
        if root.childNode(withName: "htSmpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softMapleBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSmpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmpShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softMapleShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftMapleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
