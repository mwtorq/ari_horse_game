import SceneKit
import UIKit

/// Soft HT SoftSealClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKBBlooms(on: root)
        addJKBStems(on: root)
        addJKBLeaves(on: root)
        addJKBBees(on: root)
        addJKBDew(on: root)
        addJKBGrass(on: root)
        addJKBButterfly(on: root)
        addJKBStone(on: root)
        addJKBSoil(on: root)
        addJKBCloth(on: root)
        addJKBBase(on: root)
        addJKBShadow(on: root)
        polishSoftSealClothMossCrestMaterials(on: root)
    }

    private static func addJKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKBStems(on root: SCNNode) {
        if root.childNode(withName: "htJKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKBBees(on root: SCNNode) {
        if root.childNode(withName: "htJKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKBDew(on root: SCNNode) {
        if root.childNode(withName: "htJKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKBStone(on root: SCNNode) {
        if root.childNode(withName: "htJKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKBBase(on root: SCNNode) {
        if root.childNode(withName: "htJKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
