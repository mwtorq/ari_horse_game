import SceneKit
import UIKit

/// Soft HT SoftHulledBarleyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHulledBarleyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShhBlooms(on: root)
        addShhStems(on: root)
        addShhLeaves(on: root)
        addShhBees(on: root)
        addShhDew(on: root)
        addShhGrass(on: root)
        addShhButterfly(on: root)
        addShhStone(on: root)
        addShhSoil(on: root)
        addShhCloth(on: root)
        addShhBase(on: root)
        addShhShadow(on: root)
        polishSoftHulledBarleyCrestMaterials(on: root)
    }

    private static func addShhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHulledBarleyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShhStems(on root: SCNNode) {
        if root.childNode(withName: "htShhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHulledBarleyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHulledBarleyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShhBees(on root: SCNNode) {
        if root.childNode(withName: "htShhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHulledBarleyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShhDew(on root: SCNNode) {
        if root.childNode(withName: "htShhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHulledBarleyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShhGrass(on root: SCNNode) {
        if root.childNode(withName: "htShhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHulledBarleyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHulledBarleyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShhStone(on root: SCNNode) {
        if root.childNode(withName: "htShhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHulledBarleyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShhSoil(on root: SCNNode) {
        if root.childNode(withName: "htShhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHulledBarleyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShhCloth(on root: SCNNode) {
        if root.childNode(withName: "htShhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHulledBarleyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShhBase(on root: SCNNode) {
        if root.childNode(withName: "htShhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHulledBarleyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShhShadow(on root: SCNNode) {
        if root.childNode(withName: "htShhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShhShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHulledBarleyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHulledBarleyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
