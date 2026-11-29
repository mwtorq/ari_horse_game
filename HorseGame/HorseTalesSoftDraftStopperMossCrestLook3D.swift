import SceneKit
import UIKit

/// Soft HT SoftDraftStopperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDraftStopperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZSBlooms(on: root)
        addDZSStems(on: root)
        addDZSLeaves(on: root)
        addDZSBees(on: root)
        addDZSDew(on: root)
        addDZSGrass(on: root)
        addDZSButterfly(on: root)
        addDZSStone(on: root)
        addDZSSoil(on: root)
        addDZSCloth(on: root)
        addDZSBase(on: root)
        addDZSShadow(on: root)
        polishSoftDraftStopperMossCrestMaterials(on: root)
    }

    private static func addDZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDraftStopperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZSStems(on root: SCNNode) {
        if root.childNode(withName: "htDZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDraftStopperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDraftStopperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZSBees(on root: SCNNode) {
        if root.childNode(withName: "htDZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDraftStopperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZSDew(on root: SCNNode) {
        if root.childNode(withName: "htDZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDraftStopperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDraftStopperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDraftStopperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZSStone(on root: SCNNode) {
        if root.childNode(withName: "htDZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDraftStopperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDraftStopperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDraftStopperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZSBase(on root: SCNNode) {
        if root.childNode(withName: "htDZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDraftStopperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDraftStopperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDraftStopperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
