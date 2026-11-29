import SceneKit
import UIKit

/// Soft HT Ironweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIronweedLook3D {

    static func applyAll(on root: SCNNode) {
        addIrwBlooms(on: root)
        addIrwStems(on: root)
        addIrwLeaves(on: root)
        addIrwBees(on: root)
        addIrwDew(on: root)
        addIrwGrass(on: root)
        addIrwButterfly(on: root)
        addIrwStone(on: root)
        addIrwSoil(on: root)
        addIrwCloth(on: root)
        addIrwBase(on: root)
        addIrwShadow(on: root)
        polishIronweedMaterials(on: root)
    }

    private static func addIrwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIrwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.ironweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.22, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrwStems(on root: SCNNode) {
        if root.childNode(withName: "htIrwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.ironweedStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.11, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIrwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.ironweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.25, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIrwBees(on root: SCNNode) {
        if root.childNode(withName: "htIrwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.ironweedBee(index: i)
            b.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.32, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrwDew(on root: SCNNode) {
        if root.childNode(withName: "htIrwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.ironweedDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.12, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIrwGrass(on root: SCNNode) {
        if root.childNode(withName: "htIrwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.ironweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.24, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIrwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIrwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.ironweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.38, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrwStone(on root: SCNNode) {
        if root.childNode(withName: "htIrwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.ironweedStone(index: i)
            st.position = SCNVector3(p.x + -0.7 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrwSoil(on root: SCNNode) {
        if root.childNode(withName: "htIrwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.ironweedSoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addIrwCloth(on root: SCNNode) {
        if root.childNode(withName: "htIrwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.ironweedCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addIrwBase(on root: SCNNode) {
        if root.childNode(withName: "htIrwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.ironweedBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addIrwShadow(on root: SCNNode) {
        if root.childNode(withName: "htIrwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.ironweedShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishIronweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
