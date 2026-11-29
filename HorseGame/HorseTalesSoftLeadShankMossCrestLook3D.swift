import SceneKit
import UIKit

/// Soft HT SoftLeadShankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadShankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVSBlooms(on: root)
        addAVSStems(on: root)
        addAVSLeaves(on: root)
        addAVSBees(on: root)
        addAVSDew(on: root)
        addAVSGrass(on: root)
        addAVSButterfly(on: root)
        addAVSStone(on: root)
        addAVSSoil(on: root)
        addAVSCloth(on: root)
        addAVSBase(on: root)
        addAVSShadow(on: root)
        polishSoftLeadShankMossCrestMaterials(on: root)
    }

    private static func addAVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadShankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVSStems(on root: SCNNode) {
        if root.childNode(withName: "htAVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadShankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadShankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVSBees(on root: SCNNode) {
        if root.childNode(withName: "htAVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadShankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVSDew(on root: SCNNode) {
        if root.childNode(withName: "htAVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadShankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadShankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadShankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVSStone(on root: SCNNode) {
        if root.childNode(withName: "htAVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadShankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeadShankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeadShankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVSBase(on root: SCNNode) {
        if root.childNode(withName: "htAVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeadShankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeadShankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadShankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
