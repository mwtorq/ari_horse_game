import SceneKit
import UIKit

/// Soft HT SoftSaddleClothBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleClothBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKBBlooms(on: root)
        addGKBStems(on: root)
        addGKBLeaves(on: root)
        addGKBBees(on: root)
        addGKBDew(on: root)
        addGKBGrass(on: root)
        addGKBButterfly(on: root)
        addGKBStone(on: root)
        addGKBSoil(on: root)
        addGKBCloth(on: root)
        addGKBBase(on: root)
        addGKBShadow(on: root)
        polishSoftSaddleClothBarnMossCrestMaterials(on: root)
    }

    private static func addGKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleClothBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKBStems(on root: SCNNode) {
        if root.childNode(withName: "htGKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleClothBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleClothBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKBBees(on root: SCNNode) {
        if root.childNode(withName: "htGKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleClothBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKBDew(on root: SCNNode) {
        if root.childNode(withName: "htGKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleClothBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleClothBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleClothBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKBStone(on root: SCNNode) {
        if root.childNode(withName: "htGKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleClothBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleClothBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleClothBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKBBase(on root: SCNNode) {
        if root.childNode(withName: "htGKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleClothBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleClothBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleClothBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
