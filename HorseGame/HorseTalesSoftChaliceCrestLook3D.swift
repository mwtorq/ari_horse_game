import SceneKit
import UIKit

/// Soft HT SoftChaliceCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChaliceCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChhBlooms(on: root)
        addChhStems(on: root)
        addChhLeaves(on: root)
        addChhBees(on: root)
        addChhDew(on: root)
        addChhGrass(on: root)
        addChhButterfly(on: root)
        addChhStone(on: root)
        addChhSoil(on: root)
        addChhCloth(on: root)
        addChhBase(on: root)
        addChhShadow(on: root)
        polishSoftChaliceCrestMaterials(on: root)
    }

    private static func addChhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChaliceCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChhStems(on root: SCNNode) {
        if root.childNode(withName: "htChhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChaliceCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChaliceCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChhBees(on root: SCNNode) {
        if root.childNode(withName: "htChhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChaliceCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChhDew(on root: SCNNode) {
        if root.childNode(withName: "htChhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChaliceCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChhGrass(on root: SCNNode) {
        if root.childNode(withName: "htChhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChaliceCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChaliceCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChhStone(on root: SCNNode) {
        if root.childNode(withName: "htChhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChaliceCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChhSoil(on root: SCNNode) {
        if root.childNode(withName: "htChhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaliceCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChhCloth(on root: SCNNode) {
        if root.childNode(withName: "htChhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaliceCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChhBase(on root: SCNNode) {
        if root.childNode(withName: "htChhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaliceCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChhShadow(on root: SCNNode) {
        if root.childNode(withName: "htChhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChhShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaliceCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChaliceCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
