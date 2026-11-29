import SceneKit
import UIKit

/// Soft HT SoftSandhillCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandhillCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShnBlooms(on: root)
        addShnStems(on: root)
        addShnLeaves(on: root)
        addShnBees(on: root)
        addShnDew(on: root)
        addShnGrass(on: root)
        addShnButterfly(on: root)
        addShnStone(on: root)
        addShnSoil(on: root)
        addShnCloth(on: root)
        addShnBase(on: root)
        addShnShadow(on: root)
        polishSoftSandhillCrestMaterials(on: root)
    }

    private static func addShnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandhillCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShnStems(on root: SCNNode) {
        if root.childNode(withName: "htShnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandhillCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandhillCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShnBees(on root: SCNNode) {
        if root.childNode(withName: "htShnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandhillCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShnDew(on root: SCNNode) {
        if root.childNode(withName: "htShnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandhillCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShnGrass(on root: SCNNode) {
        if root.childNode(withName: "htShnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandhillCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandhillCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShnStone(on root: SCNNode) {
        if root.childNode(withName: "htShnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandhillCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShnSoil(on root: SCNNode) {
        if root.childNode(withName: "htShnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandhillCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShnCloth(on root: SCNNode) {
        if root.childNode(withName: "htShnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandhillCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShnBase(on root: SCNNode) {
        if root.childNode(withName: "htShnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandhillCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShnShadow(on root: SCNNode) {
        if root.childNode(withName: "htShnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShnShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandhillCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandhillCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
