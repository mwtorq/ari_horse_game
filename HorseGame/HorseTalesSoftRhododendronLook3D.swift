import SceneKit
import UIKit

/// Soft HT SoftRhododendron accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhododendronLook3D {

    static func applyAll(on root: SCNNode) {
        addSrhBlooms(on: root)
        addSrhStems(on: root)
        addSrhLeaves(on: root)
        addSrhBees(on: root)
        addSrhDew(on: root)
        addSrhGrass(on: root)
        addSrhButterfly(on: root)
        addSrhStone(on: root)
        addSrhSoil(on: root)
        addSrhCloth(on: root)
        addSrhBase(on: root)
        addSrhShadow(on: root)
        polishSoftRhododendronMaterials(on: root)
    }

    private static func addSrhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhododendronBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrhStems(on root: SCNNode) {
        if root.childNode(withName: "htSrhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhododendronStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhododendronLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrhBees(on root: SCNNode) {
        if root.childNode(withName: "htSrhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhododendronBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrhDew(on root: SCNNode) {
        if root.childNode(withName: "htSrhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhododendronDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrhGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhododendronGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhododendronButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrhStone(on root: SCNNode) {
        if root.childNode(withName: "htSrhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhododendronStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrhSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhododendronSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrhCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhododendronCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrhBase(on root: SCNNode) {
        if root.childNode(withName: "htSrhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhododendronBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrhShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrhShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRhododendronShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhododendronMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
