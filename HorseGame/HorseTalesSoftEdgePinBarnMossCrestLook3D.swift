import SceneKit
import UIKit

/// Soft HT SoftEdgePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKSBlooms(on: root)
        addKKSStems(on: root)
        addKKSLeaves(on: root)
        addKKSBees(on: root)
        addKKSDew(on: root)
        addKKSGrass(on: root)
        addKKSButterfly(on: root)
        addKKSStone(on: root)
        addKKSSoil(on: root)
        addKKSCloth(on: root)
        addKKSBase(on: root)
        addKKSShadow(on: root)
        polishSoftEdgePinBarnMossCrestMaterials(on: root)
    }

    private static func addKKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKSStems(on root: SCNNode) {
        if root.childNode(withName: "htKKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKSBees(on root: SCNNode) {
        if root.childNode(withName: "htKKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKSDew(on root: SCNNode) {
        if root.childNode(withName: "htKKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKSStone(on root: SCNNode) {
        if root.childNode(withName: "htKKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKSBase(on root: SCNNode) {
        if root.childNode(withName: "htKKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
