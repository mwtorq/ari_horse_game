import SceneKit
import UIKit

/// Soft HT SoftHickory accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHickoryLook3D {

    static func applyAll(on root: SCNNode) {
        addHicBlooms(on: root)
        addHicStems(on: root)
        addHicLeaves(on: root)
        addHicBees(on: root)
        addHicDew(on: root)
        addHicGrass(on: root)
        addHicButterfly(on: root)
        addHicStone(on: root)
        addHicSoil(on: root)
        addHicCloth(on: root)
        addHicBase(on: root)
        addHicShadow(on: root)
        polishSoftHickoryMaterials(on: root)
    }

    private static func addHicBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHicBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHickoryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHicStems(on root: SCNNode) {
        if root.childNode(withName: "htHicStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHickoryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHicLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHicLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHickoryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHicBees(on root: SCNNode) {
        if root.childNode(withName: "htHicBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHickoryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHicDew(on root: SCNNode) {
        if root.childNode(withName: "htHicDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHickoryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHicGrass(on root: SCNNode) {
        if root.childNode(withName: "htHicGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHickoryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHicButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHicButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHickoryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHicStone(on root: SCNNode) {
        if root.childNode(withName: "htHicStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHickoryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHicSoil(on root: SCNNode) {
        if root.childNode(withName: "htHicSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softHickorySoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addHicCloth(on root: SCNNode) {
        if root.childNode(withName: "htHicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softHickoryCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHicBase(on root: SCNNode) {
        if root.childNode(withName: "htHicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softHickoryBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHicShadow(on root: SCNNode) {
        if root.childNode(withName: "htHicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHicShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softHickoryShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftHickoryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
