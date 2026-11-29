import SceneKit
import UIKit

/// Soft HT SoftNeedleDisposalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleDisposalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDHBlooms(on: root)
        addGDHStems(on: root)
        addGDHLeaves(on: root)
        addGDHBees(on: root)
        addGDHDew(on: root)
        addGDHGrass(on: root)
        addGDHButterfly(on: root)
        addGDHStone(on: root)
        addGDHSoil(on: root)
        addGDHCloth(on: root)
        addGDHBase(on: root)
        addGDHShadow(on: root)
        polishSoftNeedleDisposalMossCrestMaterials(on: root)
    }

    private static func addGDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleDisposalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDHStems(on root: SCNNode) {
        if root.childNode(withName: "htGDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleDisposalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleDisposalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDHBees(on root: SCNNode) {
        if root.childNode(withName: "htGDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleDisposalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDHDew(on root: SCNNode) {
        if root.childNode(withName: "htGDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleDisposalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleDisposalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleDisposalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDHStone(on root: SCNNode) {
        if root.childNode(withName: "htGDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleDisposalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleDisposalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleDisposalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDHBase(on root: SCNNode) {
        if root.childNode(withName: "htGDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleDisposalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleDisposalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleDisposalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
