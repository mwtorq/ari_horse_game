import SceneKit
import UIKit

/// Soft HT SoftFrostClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQBBlooms(on: root)
        addDQBStems(on: root)
        addDQBLeaves(on: root)
        addDQBBees(on: root)
        addDQBDew(on: root)
        addDQBGrass(on: root)
        addDQBButterfly(on: root)
        addDQBStone(on: root)
        addDQBSoil(on: root)
        addDQBCloth(on: root)
        addDQBBase(on: root)
        addDQBShadow(on: root)
        polishSoftFrostClothMossCrestMaterials(on: root)
    }

    private static func addDQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQBStems(on root: SCNNode) {
        if root.childNode(withName: "htDQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQBBees(on root: SCNNode) {
        if root.childNode(withName: "htDQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQBDew(on root: SCNNode) {
        if root.childNode(withName: "htDQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQBStone(on root: SCNNode) {
        if root.childNode(withName: "htDQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrostClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrostClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQBBase(on root: SCNNode) {
        if root.childNode(withName: "htDQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrostClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrostClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
