import SceneKit
import UIKit

/// Soft HT SoftSafflowerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafflowerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQhhBlooms(on: root)
        addQhhStems(on: root)
        addQhhLeaves(on: root)
        addQhhBees(on: root)
        addQhhDew(on: root)
        addQhhGrass(on: root)
        addQhhButterfly(on: root)
        addQhhStone(on: root)
        addQhhSoil(on: root)
        addQhhCloth(on: root)
        addQhhBase(on: root)
        addQhhShadow(on: root)
        polishSoftSafflowerCrestMaterials(on: root)
    }

    private static func addQhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafflowerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQhhStems(on root: SCNNode) {
        if root.childNode(withName: "htQhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafflowerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafflowerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQhhBees(on root: SCNNode) {
        if root.childNode(withName: "htQhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafflowerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQhhDew(on root: SCNNode) {
        if root.childNode(withName: "htQhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafflowerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htQhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafflowerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafflowerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQhhStone(on root: SCNNode) {
        if root.childNode(withName: "htQhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafflowerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htQhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafflowerCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htQhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafflowerCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQhhBase(on root: SCNNode) {
        if root.childNode(withName: "htQhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafflowerCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htQhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhhShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafflowerCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafflowerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
