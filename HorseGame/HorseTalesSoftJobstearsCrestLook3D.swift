import SceneKit
import UIKit

/// Soft HT SoftJobstearsCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJobstearsCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMhhBlooms(on: root)
        addMhhStems(on: root)
        addMhhLeaves(on: root)
        addMhhBees(on: root)
        addMhhDew(on: root)
        addMhhGrass(on: root)
        addMhhButterfly(on: root)
        addMhhStone(on: root)
        addMhhSoil(on: root)
        addMhhCloth(on: root)
        addMhhBase(on: root)
        addMhhShadow(on: root)
        polishSoftJobstearsCrestMaterials(on: root)
    }

    private static func addMhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJobstearsCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhhStems(on root: SCNNode) {
        if root.childNode(withName: "htMhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJobstearsCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJobstearsCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMhhBees(on root: SCNNode) {
        if root.childNode(withName: "htMhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJobstearsCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhhDew(on root: SCNNode) {
        if root.childNode(withName: "htMhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJobstearsCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htMhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJobstearsCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJobstearsCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhhStone(on root: SCNNode) {
        if root.childNode(withName: "htMhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJobstearsCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htMhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htMhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhhBase(on root: SCNNode) {
        if root.childNode(withName: "htMhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htMhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhhShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJobstearsCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJobstearsCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
