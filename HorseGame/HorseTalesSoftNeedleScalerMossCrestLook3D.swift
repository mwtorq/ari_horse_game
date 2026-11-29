import SceneKit
import UIKit

/// Soft HT SoftNeedleScalerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleScalerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELFBlooms(on: root)
        addELFStems(on: root)
        addELFLeaves(on: root)
        addELFBees(on: root)
        addELFDew(on: root)
        addELFGrass(on: root)
        addELFButterfly(on: root)
        addELFStone(on: root)
        addELFSoil(on: root)
        addELFCloth(on: root)
        addELFBase(on: root)
        addELFShadow(on: root)
        polishSoftNeedleScalerMossCrestMaterials(on: root)
    }

    private static func addELFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleScalerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELFStems(on root: SCNNode) {
        if root.childNode(withName: "htELFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleScalerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleScalerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELFBees(on root: SCNNode) {
        if root.childNode(withName: "htELFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleScalerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELFDew(on root: SCNNode) {
        if root.childNode(withName: "htELFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleScalerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELFGrass(on root: SCNNode) {
        if root.childNode(withName: "htELFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleScalerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleScalerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELFStone(on root: SCNNode) {
        if root.childNode(withName: "htELFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleScalerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELFSoil(on root: SCNNode) {
        if root.childNode(withName: "htELFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleScalerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELFCloth(on root: SCNNode) {
        if root.childNode(withName: "htELFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleScalerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELFBase(on root: SCNNode) {
        if root.childNode(withName: "htELFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleScalerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELFShadow(on root: SCNNode) {
        if root.childNode(withName: "htELFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleScalerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleScalerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
