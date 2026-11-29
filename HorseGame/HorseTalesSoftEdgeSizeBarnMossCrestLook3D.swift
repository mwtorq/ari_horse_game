import SceneKit
import UIKit

/// Soft HT SoftEdgeSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKBBlooms(on: root)
        addKKBStems(on: root)
        addKKBLeaves(on: root)
        addKKBBees(on: root)
        addKKBDew(on: root)
        addKKBGrass(on: root)
        addKKBButterfly(on: root)
        addKKBStone(on: root)
        addKKBSoil(on: root)
        addKKBCloth(on: root)
        addKKBBase(on: root)
        addKKBShadow(on: root)
        polishSoftEdgeSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKBStems(on root: SCNNode) {
        if root.childNode(withName: "htKKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKBBees(on root: SCNNode) {
        if root.childNode(withName: "htKKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKBDew(on root: SCNNode) {
        if root.childNode(withName: "htKKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKBStone(on root: SCNNode) {
        if root.childNode(withName: "htKKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKBBase(on root: SCNNode) {
        if root.childNode(withName: "htKKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
