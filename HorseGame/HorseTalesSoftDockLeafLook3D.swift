import SceneKit
import UIKit

/// Soft HT SoftDockLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDockLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addDklBlooms(on: root)
        addDklStems(on: root)
        addDklLeaves(on: root)
        addDklBees(on: root)
        addDklDew(on: root)
        addDklGrass(on: root)
        addDklButterfly(on: root)
        addDklStone(on: root)
        addDklSoil(on: root)
        addDklCloth(on: root)
        addDklBase(on: root)
        addDklShadow(on: root)
        polishSoftDockLeafMaterials(on: root)
    }

    private static func addDklBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDklBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDockLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDklStems(on root: SCNNode) {
        if root.childNode(withName: "htDklStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDockLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDklLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDklLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDockLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDklBees(on root: SCNNode) {
        if root.childNode(withName: "htDklBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDockLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDklDew(on root: SCNNode) {
        if root.childNode(withName: "htDklDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDockLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDklGrass(on root: SCNNode) {
        if root.childNode(withName: "htDklGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDockLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDklButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDklButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDockLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDklStone(on root: SCNNode) {
        if root.childNode(withName: "htDklStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDockLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDklSoil(on root: SCNNode) {
        if root.childNode(withName: "htDklSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDklCloth(on root: SCNNode) {
        if root.childNode(withName: "htDklCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDklBase(on root: SCNNode) {
        if root.childNode(withName: "htDklBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDklShadow(on root: SCNNode) {
        if root.childNode(withName: "htDklShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDklShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDockLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
