import SceneKit
import UIKit

/// Soft HT SpiderWeb accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSpiderWebLook3D {

    static func applyAll(on root: SCNNode) {
        addSpwBlooms(on: root)
        addSpwStems(on: root)
        addSpwLeaves(on: root)
        addSpwBees(on: root)
        addSpwDew(on: root)
        addSpwGrass(on: root)
        addSpwButterfly(on: root)
        addSpwStone(on: root)
        addSpwSoil(on: root)
        addSpwCloth(on: root)
        addSpwBase(on: root)
        addSpwShadow(on: root)
        polishSpiderWebMaterials(on: root)
    }

    private static func addSpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.spiderWebBloom(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i % 4) * 0.12, 0.3, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpwStems(on root: SCNNode) {
        if root.childNode(withName: "htSpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.spiderWebStem(index: i)
            st.position = SCNVector3(p.x + 0.85 + Float(i % 4) * 0.12, 0.15, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.spiderWebLeaf(index: i)
            l.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.32999999999999996, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpwBees(on root: SCNNode) {
        if root.childNode(withName: "htSpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.spiderWebBee(index: i)
            b.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.4, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpwDew(on root: SCNNode) {
        if root.childNode(withName: "htSpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.spiderWebDew(index: i)
            d.position = SCNVector3(p.x + 0.9 + Float(i) * 0.08, 0.18, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.spiderWebGrass(index: i)
            g.position = SCNVector3(p.x + 0.75 + Float(i) * 0.1, 0.32, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.spiderWebButterfly(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.2, 0.46, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpwStone(on root: SCNNode) {
        if root.childNode(withName: "htSpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.spiderWebStone(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.spiderWebSoil()
        so.position = SCNVector3(p.x + 1.0, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.spiderWebCloth()
        c.position = SCNVector3(p.x + 1.0, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSpwBase(on root: SCNNode) {
        if root.childNode(withName: "htSpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.spiderWebBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpwShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.spiderWebShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSpiderWebMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
