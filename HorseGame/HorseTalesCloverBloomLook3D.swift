import SceneKit
import UIKit

/// Soft HT CloverBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCloverBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addClbBlooms(on: root)
        addClbStems(on: root)
        addClbLeaves(on: root)
        addClbBees(on: root)
        addClbDew(on: root)
        addClbGrass(on: root)
        addClbButterfly(on: root)
        addClbStone(on: root)
        addClbSoil(on: root)
        addClbCloth(on: root)
        addClbBase(on: root)
        addClbShadow(on: root)
        polishCloverBloomMaterials(on: root)
    }

    private static func addClbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.cloverBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.08, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClbStems(on root: SCNNode) {
        if root.childNode(withName: "htClbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.cloverBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.04, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.cloverBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.11, p.z + 0.35000000000000003)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClbBees(on root: SCNNode) {
        if root.childNode(withName: "htClbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.cloverBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.16, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClbDew(on root: SCNNode) {
        if root.childNode(withName: "htClbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.cloverBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.05, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClbGrass(on root: SCNNode) {
        if root.childNode(withName: "htClbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.cloverBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.1, p.z + 0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.cloverBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.22, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClbStone(on root: SCNNode) {
        if root.childNode(withName: "htClbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.cloverBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClbSoil(on root: SCNNode) {
        if root.childNode(withName: "htClbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.cloverBloomSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addClbCloth(on root: SCNNode) {
        if root.childNode(withName: "htClbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.cloverBloomCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addClbBase(on root: SCNNode) {
        if root.childNode(withName: "htClbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.cloverBloomBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addClbShadow(on root: SCNNode) {
        if root.childNode(withName: "htClbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClbShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.cloverBloomShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCloverBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
