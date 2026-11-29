import SceneKit
import UIKit

/// Soft HT SoftSaddlePommelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePommelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPBBlooms(on: root)
        addHPBStems(on: root)
        addHPBLeaves(on: root)
        addHPBBees(on: root)
        addHPBDew(on: root)
        addHPBGrass(on: root)
        addHPBButterfly(on: root)
        addHPBStone(on: root)
        addHPBSoil(on: root)
        addHPBCloth(on: root)
        addHPBBase(on: root)
        addHPBShadow(on: root)
        polishSoftSaddlePommelMossCrestMaterials(on: root)
    }

    private static func addHPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePommelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPBStems(on root: SCNNode) {
        if root.childNode(withName: "htHPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePommelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePommelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPBBees(on root: SCNNode) {
        if root.childNode(withName: "htHPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePommelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPBDew(on root: SCNNode) {
        if root.childNode(withName: "htHPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePommelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePommelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePommelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPBStone(on root: SCNNode) {
        if root.childNode(withName: "htHPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePommelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePommelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePommelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPBBase(on root: SCNNode) {
        if root.childNode(withName: "htHPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePommelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePommelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePommelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
