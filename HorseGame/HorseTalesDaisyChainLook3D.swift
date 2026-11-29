import SceneKit
import UIKit

/// Soft HT DaisyChain accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDaisyChainLook3D {

    static func applyAll(on root: SCNNode) {
        addDchBlooms(on: root)
        addDchStems(on: root)
        addDchLeaves(on: root)
        addDchBees(on: root)
        addDchDew(on: root)
        addDchGrass(on: root)
        addDchButterfly(on: root)
        addDchStone(on: root)
        addDchSoil(on: root)
        addDchCloth(on: root)
        addDchBase(on: root)
        addDchShadow(on: root)
        polishDaisyChainMaterials(on: root)
    }

    private static func addDchBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDchBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.daisyChainBloom(index: i)
            b.position = SCNVector3(p.x + 0.25 + Float(i % 4) * 0.12, 0.12, p.z + 0.75 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDchStems(on root: SCNNode) {
        if root.childNode(withName: "htDchStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.daisyChainStem(index: i)
            st.position = SCNVector3(p.x + 0.25 + Float(i % 4) * 0.12, 0.06, p.z + 0.75 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDchLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDchLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.daisyChainLeaf(index: i)
            l.position = SCNVector3(p.x + 0.2 + Float(i) * 0.12, 0.15, p.z + 0.7)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDchBees(on root: SCNNode) {
        if root.childNode(withName: "htDchBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.daisyChainBee(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i) * 0.12, 0.22, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDchDew(on root: SCNNode) {
        if root.childNode(withName: "htDchDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.daisyChainDew(index: i)
            d.position = SCNVector3(p.x + 0.3 + Float(i) * 0.08, 0.08, p.z + 0.8)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDchGrass(on root: SCNNode) {
        if root.childNode(withName: "htDchGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.daisyChainGrass(index: i)
            g.position = SCNVector3(p.x + 0.15 + Float(i) * 0.1, 0.13999999999999999, p.z + 0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDchButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDchButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.daisyChainButterfly(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.2, 0.28, p.z + 0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDchStone(on root: SCNNode) {
        if root.childNode(withName: "htDchStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.daisyChainStone(index: i)
            st.position = SCNVector3(p.x + 0.1 + Float(i) * 0.18, 0.05, p.z + 0.9)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDchSoil(on root: SCNNode) {
        if root.childNode(withName: "htDchSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.daisyChainSoil()
        so.position = SCNVector3(p.x + 0.4, 0.03, p.z + 0.8)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDchCloth(on root: SCNNode) {
        if root.childNode(withName: "htDchCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.daisyChainCloth()
        c.position = SCNVector3(p.x + 0.4, 0.04, p.z + 0.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDchBase(on root: SCNNode) {
        if root.childNode(withName: "htDchBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.daisyChainBase()
        b.position = SCNVector3(p.x + 0.4, 0.01, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDchShadow(on root: SCNNode) {
        if root.childNode(withName: "htDchShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDchShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.daisyChainShadow()
        sh.position = SCNVector3(p.x + 0.4, 0.005, p.z + 0.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDaisyChainMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
