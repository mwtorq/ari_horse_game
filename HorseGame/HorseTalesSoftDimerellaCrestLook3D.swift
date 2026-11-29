import SceneKit
import UIKit

/// Soft HT SoftDimerellaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDimerellaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOnwBlooms(on: root)
        addOnwStems(on: root)
        addOnwLeaves(on: root)
        addOnwBees(on: root)
        addOnwDew(on: root)
        addOnwGrass(on: root)
        addOnwButterfly(on: root)
        addOnwStone(on: root)
        addOnwSoil(on: root)
        addOnwCloth(on: root)
        addOnwBase(on: root)
        addOnwShadow(on: root)
        polishSoftDimerellaCrestMaterials(on: root)
    }

    private static func addOnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDimerellaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnwStems(on root: SCNNode) {
        if root.childNode(withName: "htOnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDimerellaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDimerellaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOnwBees(on root: SCNNode) {
        if root.childNode(withName: "htOnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDimerellaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnwDew(on root: SCNNode) {
        if root.childNode(withName: "htOnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDimerellaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htOnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDimerellaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDimerellaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnwStone(on root: SCNNode) {
        if root.childNode(withName: "htOnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDimerellaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htOnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDimerellaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htOnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDimerellaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnwBase(on root: SCNNode) {
        if root.childNode(withName: "htOnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDimerellaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htOnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDimerellaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDimerellaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
