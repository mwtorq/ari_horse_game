import SceneKit
import UIKit

/// Soft HT SoftRoundPenFootingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenFootingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBSBlooms(on: root)
        addHBSStems(on: root)
        addHBSLeaves(on: root)
        addHBSBees(on: root)
        addHBSDew(on: root)
        addHBSGrass(on: root)
        addHBSButterfly(on: root)
        addHBSStone(on: root)
        addHBSSoil(on: root)
        addHBSCloth(on: root)
        addHBSBase(on: root)
        addHBSShadow(on: root)
        polishSoftRoundPenFootingMossCrestMaterials(on: root)
    }

    private static func addHBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenFootingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBSStems(on root: SCNNode) {
        if root.childNode(withName: "htHBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenFootingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenFootingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBSBees(on root: SCNNode) {
        if root.childNode(withName: "htHBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenFootingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBSDew(on root: SCNNode) {
        if root.childNode(withName: "htHBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenFootingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenFootingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenFootingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBSStone(on root: SCNNode) {
        if root.childNode(withName: "htHBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenFootingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenFootingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenFootingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBSBase(on root: SCNNode) {
        if root.childNode(withName: "htHBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenFootingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundPenFootingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenFootingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
