import SceneKit
import UIKit

/// Soft HT SoftDexamethasoneVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDexamethasoneVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHSBlooms(on: root)
        addGHSStems(on: root)
        addGHSLeaves(on: root)
        addGHSBees(on: root)
        addGHSDew(on: root)
        addGHSGrass(on: root)
        addGHSButterfly(on: root)
        addGHSStone(on: root)
        addGHSSoil(on: root)
        addGHSCloth(on: root)
        addGHSBase(on: root)
        addGHSShadow(on: root)
        polishSoftDexamethasoneVialMossCrestMaterials(on: root)
    }

    private static func addGHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDexamethasoneVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHSStems(on root: SCNNode) {
        if root.childNode(withName: "htGHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDexamethasoneVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDexamethasoneVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHSBees(on root: SCNNode) {
        if root.childNode(withName: "htGHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDexamethasoneVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHSDew(on root: SCNNode) {
        if root.childNode(withName: "htGHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDexamethasoneVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDexamethasoneVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDexamethasoneVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHSStone(on root: SCNNode) {
        if root.childNode(withName: "htGHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDexamethasoneVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDexamethasoneVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDexamethasoneVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHSBase(on root: SCNNode) {
        if root.childNode(withName: "htGHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDexamethasoneVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDexamethasoneVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDexamethasoneVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
