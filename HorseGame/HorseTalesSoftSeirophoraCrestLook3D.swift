import SceneKit
import UIKit

/// Soft HT SoftSeirophoraCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeirophoraCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFgwBlooms(on: root)
        addFgwStems(on: root)
        addFgwLeaves(on: root)
        addFgwBees(on: root)
        addFgwDew(on: root)
        addFgwGrass(on: root)
        addFgwButterfly(on: root)
        addFgwStone(on: root)
        addFgwSoil(on: root)
        addFgwCloth(on: root)
        addFgwBase(on: root)
        addFgwShadow(on: root)
        polishSoftSeirophoraCrestMaterials(on: root)
    }

    private static func addFgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeirophoraCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFgwStems(on root: SCNNode) {
        if root.childNode(withName: "htFgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeirophoraCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeirophoraCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFgwBees(on root: SCNNode) {
        if root.childNode(withName: "htFgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeirophoraCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFgwDew(on root: SCNNode) {
        if root.childNode(withName: "htFgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeirophoraCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htFgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeirophoraCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeirophoraCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFgwStone(on root: SCNNode) {
        if root.childNode(withName: "htFgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeirophoraCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htFgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeirophoraCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htFgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeirophoraCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFgwBase(on root: SCNNode) {
        if root.childNode(withName: "htFgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeirophoraCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htFgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeirophoraCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeirophoraCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
