import SceneKit
import UIKit

/// Soft HT MulberryTree accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMulberryTreeLook3D {

    static func applyAll(on root: SCNNode) {
        addMulBlooms(on: root)
        addMulStems(on: root)
        addMulLeaves(on: root)
        addMulBees(on: root)
        addMulDew(on: root)
        addMulGrass(on: root)
        addMulButterfly(on: root)
        addMulStone(on: root)
        addMulSoil(on: root)
        addMulCloth(on: root)
        addMulBase(on: root)
        addMulShadow(on: root)
        polishMulberryTreeMaterials(on: root)
    }

    private static func addMulBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMulBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.mulberryTreeBloom(index: i)
            b.position = SCNVector3(p.x + -1.2 + Float(i % 4) * 0.12, 0.55, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMulStems(on root: SCNNode) {
        if root.childNode(withName: "htMulStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.mulberryTreeStem(index: i)
            s.position = SCNVector3(p.x + -1.2 + Float(i % 4) * 0.12, 0.275, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMulLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMulLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.mulberryTreeLeaf(index: i)
            l.position = SCNVector3(p.x + -1.25 + Float(i) * 0.12, 0.08, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMulBees(on root: SCNNode) {
        if root.childNode(withName: "htMulBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.mulberryTreeBee(index: i)
            b.position = SCNVector3(p.x + -1.0999999999999999 + Float(i) * 0.12, 0.67, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMulDew(on root: SCNNode) {
        if root.childNode(withName: "htMulDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.mulberryTreeDew(index: i)
            d.position = SCNVector3(p.x + -1.15 + Float(i) * 0.08, 0.53, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMulGrass(on root: SCNNode) {
        if root.childNode(withName: "htMulGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.mulberryTreeGrass(index: i)
            g.position = SCNVector3(p.x + -1.3 + Float(i) * 0.1, 0.1, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMulButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMulButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.mulberryTreeButterfly(index: i)
            b.position = SCNVector3(p.x + -1.05 + Float(i) * 0.2, 0.73, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMulStone(on root: SCNNode) {
        if root.childNode(withName: "htMulStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.mulberryTreeStone(index: i)
            s.position = SCNVector3(p.x + -1.3499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMulSoil(on root: SCNNode) {
        if root.childNode(withName: "htMulSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.mulberryTreeSoil()
        s.position = SCNVector3(p.x + -1.05, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addMulCloth(on root: SCNNode) {
        if root.childNode(withName: "htMulCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.mulberryTreeCloth()
        c.position = SCNVector3(p.x + -1.05, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMulBase(on root: SCNNode) {
        if root.childNode(withName: "htMulBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.mulberryTreeBase()
        b.position = SCNVector3(p.x + -1.05, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMulShadow(on root: SCNNode) {
        if root.childNode(withName: "htMulShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMulShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.mulberryTreeShadow()
        sh.position = SCNVector3(p.x + -1.05, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMulberryTreeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
