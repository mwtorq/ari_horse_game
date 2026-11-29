import SceneKit
import UIKit

/// Soft HT SoftHemlock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHemlockLook3D {

    static func applyAll(on root: SCNNode) {
        addShmBlooms(on: root)
        addShmStems(on: root)
        addShmLeaves(on: root)
        addShmBees(on: root)
        addShmDew(on: root)
        addShmGrass(on: root)
        addShmButterfly(on: root)
        addShmStone(on: root)
        addShmSoil(on: root)
        addShmCloth(on: root)
        addShmBase(on: root)
        addShmShadow(on: root)
        polishSoftHemlockMaterials(on: root)
    }

    private static func addShmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHemlockBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShmStems(on root: SCNNode) {
        if root.childNode(withName: "htShmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHemlockStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHemlockLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShmBees(on root: SCNNode) {
        if root.childNode(withName: "htShmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHemlockBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShmDew(on root: SCNNode) {
        if root.childNode(withName: "htShmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHemlockDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShmGrass(on root: SCNNode) {
        if root.childNode(withName: "htShmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHemlockGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHemlockButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShmStone(on root: SCNNode) {
        if root.childNode(withName: "htShmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHemlockStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShmSoil(on root: SCNNode) {
        if root.childNode(withName: "htShmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHemlockSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShmCloth(on root: SCNNode) {
        if root.childNode(withName: "htShmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHemlockCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShmBase(on root: SCNNode) {
        if root.childNode(withName: "htShmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHemlockBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShmShadow(on root: SCNNode) {
        if root.childNode(withName: "htShmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShmShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHemlockShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHemlockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
