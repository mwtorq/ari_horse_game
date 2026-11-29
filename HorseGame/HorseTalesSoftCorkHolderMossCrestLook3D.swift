import SceneKit
import UIKit

/// Soft HT SoftCorkHolderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorkHolderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYBBlooms(on: root)
        addDYBStems(on: root)
        addDYBLeaves(on: root)
        addDYBBees(on: root)
        addDYBDew(on: root)
        addDYBGrass(on: root)
        addDYBButterfly(on: root)
        addDYBStone(on: root)
        addDYBSoil(on: root)
        addDYBCloth(on: root)
        addDYBBase(on: root)
        addDYBShadow(on: root)
        polishSoftCorkHolderMossCrestMaterials(on: root)
    }

    private static func addDYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorkHolderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYBStems(on root: SCNNode) {
        if root.childNode(withName: "htDYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorkHolderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorkHolderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYBBees(on root: SCNNode) {
        if root.childNode(withName: "htDYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorkHolderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYBDew(on root: SCNNode) {
        if root.childNode(withName: "htDYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorkHolderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorkHolderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorkHolderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYBStone(on root: SCNNode) {
        if root.childNode(withName: "htDYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorkHolderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCorkHolderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCorkHolderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYBBase(on root: SCNNode) {
        if root.childNode(withName: "htDYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCorkHolderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCorkHolderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorkHolderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
