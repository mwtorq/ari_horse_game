import SceneKit
import UIKit

/// Soft HT SoftSaddleTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKSBlooms(on: root)
        addGKSStems(on: root)
        addGKSLeaves(on: root)
        addGKSBees(on: root)
        addGKSDew(on: root)
        addGKSGrass(on: root)
        addGKSButterfly(on: root)
        addGKSStone(on: root)
        addGKSSoil(on: root)
        addGKSCloth(on: root)
        addGKSBase(on: root)
        addGKSShadow(on: root)
        polishSoftSaddleTowelMossCrestMaterials(on: root)
    }

    private static func addGKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKSStems(on root: SCNNode) {
        if root.childNode(withName: "htGKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKSBees(on root: SCNNode) {
        if root.childNode(withName: "htGKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKSDew(on root: SCNNode) {
        if root.childNode(withName: "htGKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKSStone(on root: SCNNode) {
        if root.childNode(withName: "htGKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKSBase(on root: SCNNode) {
        if root.childNode(withName: "htGKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
