import SceneKit
import UIKit

/// Soft HT SoftToolPouchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToolPouchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYBBlooms(on: root)
        addCYBStems(on: root)
        addCYBLeaves(on: root)
        addCYBBees(on: root)
        addCYBDew(on: root)
        addCYBGrass(on: root)
        addCYBButterfly(on: root)
        addCYBStone(on: root)
        addCYBSoil(on: root)
        addCYBCloth(on: root)
        addCYBBase(on: root)
        addCYBShadow(on: root)
        polishSoftToolPouchMossCrestMaterials(on: root)
    }

    private static func addCYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softToolPouchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYBStems(on root: SCNNode) {
        if root.childNode(withName: "htCYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softToolPouchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softToolPouchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYBBees(on root: SCNNode) {
        if root.childNode(withName: "htCYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softToolPouchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYBDew(on root: SCNNode) {
        if root.childNode(withName: "htCYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softToolPouchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softToolPouchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softToolPouchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYBStone(on root: SCNNode) {
        if root.childNode(withName: "htCYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softToolPouchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softToolPouchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softToolPouchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYBBase(on root: SCNNode) {
        if root.childNode(withName: "htCYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softToolPouchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softToolPouchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToolPouchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
