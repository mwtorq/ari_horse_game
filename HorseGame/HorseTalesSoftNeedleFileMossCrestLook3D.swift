import SceneKit
import UIKit

/// Soft HT SoftNeedleFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUBBlooms(on: root)
        addCUBStems(on: root)
        addCUBLeaves(on: root)
        addCUBBees(on: root)
        addCUBDew(on: root)
        addCUBGrass(on: root)
        addCUBButterfly(on: root)
        addCUBStone(on: root)
        addCUBSoil(on: root)
        addCUBCloth(on: root)
        addCUBBase(on: root)
        addCUBShadow(on: root)
        polishSoftNeedleFileMossCrestMaterials(on: root)
    }

    private static func addCUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUBStems(on root: SCNNode) {
        if root.childNode(withName: "htCUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUBBees(on root: SCNNode) {
        if root.childNode(withName: "htCUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUBDew(on root: SCNNode) {
        if root.childNode(withName: "htCUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUBStone(on root: SCNNode) {
        if root.childNode(withName: "htCUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUBBase(on root: SCNNode) {
        if root.childNode(withName: "htCUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
