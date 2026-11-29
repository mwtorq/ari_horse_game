import SceneKit
import UIKit

/// Soft HT SoftSaddleGelPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleGelPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQBBlooms(on: root)
        addHQBStems(on: root)
        addHQBLeaves(on: root)
        addHQBBees(on: root)
        addHQBDew(on: root)
        addHQBGrass(on: root)
        addHQBButterfly(on: root)
        addHQBStone(on: root)
        addHQBSoil(on: root)
        addHQBCloth(on: root)
        addHQBBase(on: root)
        addHQBShadow(on: root)
        polishSoftSaddleGelPadMossCrestMaterials(on: root)
    }

    private static func addHQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleGelPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQBStems(on root: SCNNode) {
        if root.childNode(withName: "htHQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleGelPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleGelPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQBBees(on root: SCNNode) {
        if root.childNode(withName: "htHQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleGelPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQBDew(on root: SCNNode) {
        if root.childNode(withName: "htHQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleGelPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleGelPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleGelPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQBStone(on root: SCNNode) {
        if root.childNode(withName: "htHQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleGelPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleGelPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleGelPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQBBase(on root: SCNNode) {
        if root.childNode(withName: "htHQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleGelPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleGelPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleGelPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
