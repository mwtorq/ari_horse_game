import SceneKit
import UIKit

/// Soft HT SoftFloorMatCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFloorMatCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERSBlooms(on: root)
        addERSStems(on: root)
        addERSLeaves(on: root)
        addERSBees(on: root)
        addERSDew(on: root)
        addERSGrass(on: root)
        addERSButterfly(on: root)
        addERSStone(on: root)
        addERSSoil(on: root)
        addERSCloth(on: root)
        addERSBase(on: root)
        addERSShadow(on: root)
        polishSoftFloorMatCoverMossCrestMaterials(on: root)
    }

    private static func addERSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFloorMatCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERSStems(on root: SCNNode) {
        if root.childNode(withName: "htERSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFloorMatCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFloorMatCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERSBees(on root: SCNNode) {
        if root.childNode(withName: "htERSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFloorMatCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERSDew(on root: SCNNode) {
        if root.childNode(withName: "htERSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFloorMatCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERSGrass(on root: SCNNode) {
        if root.childNode(withName: "htERSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFloorMatCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFloorMatCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERSStone(on root: SCNNode) {
        if root.childNode(withName: "htERSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFloorMatCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERSSoil(on root: SCNNode) {
        if root.childNode(withName: "htERSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFloorMatCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERSCloth(on root: SCNNode) {
        if root.childNode(withName: "htERSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFloorMatCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERSBase(on root: SCNNode) {
        if root.childNode(withName: "htERSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFloorMatCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERSShadow(on root: SCNNode) {
        if root.childNode(withName: "htERSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFloorMatCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFloorMatCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
