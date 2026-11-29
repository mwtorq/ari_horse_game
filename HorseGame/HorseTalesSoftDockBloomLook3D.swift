import SceneKit
import UIKit

/// Soft HT SoftDockBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDockBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addDkbBlooms(on: root)
        addDkbStems(on: root)
        addDkbLeaves(on: root)
        addDkbBees(on: root)
        addDkbDew(on: root)
        addDkbGrass(on: root)
        addDkbButterfly(on: root)
        addDkbStone(on: root)
        addDkbSoil(on: root)
        addDkbCloth(on: root)
        addDkbBase(on: root)
        addDkbShadow(on: root)
        polishSoftDockBloomMaterials(on: root)
    }

    private static func addDkbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDkbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDockBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkbStems(on root: SCNNode) {
        if root.childNode(withName: "htDkbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDockBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDkbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDockBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDkbBees(on root: SCNNode) {
        if root.childNode(withName: "htDkbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDockBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkbDew(on root: SCNNode) {
        if root.childNode(withName: "htDkbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDockBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDkbGrass(on root: SCNNode) {
        if root.childNode(withName: "htDkbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDockBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDkbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDkbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDockBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkbStone(on root: SCNNode) {
        if root.childNode(withName: "htDkbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDockBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkbSoil(on root: SCNNode) {
        if root.childNode(withName: "htDkbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkbCloth(on root: SCNNode) {
        if root.childNode(withName: "htDkbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkbBase(on root: SCNNode) {
        if root.childNode(withName: "htDkbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkbShadow(on root: SCNNode) {
        if root.childNode(withName: "htDkbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDockBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDockBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
