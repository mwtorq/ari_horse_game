import SceneKit
import UIKit

/// Soft HT SoftElectrodeHolderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElectrodeHolderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXHBlooms(on: root)
        addCXHStems(on: root)
        addCXHLeaves(on: root)
        addCXHBees(on: root)
        addCXHDew(on: root)
        addCXHGrass(on: root)
        addCXHButterfly(on: root)
        addCXHStone(on: root)
        addCXHSoil(on: root)
        addCXHCloth(on: root)
        addCXHBase(on: root)
        addCXHShadow(on: root)
        polishSoftElectrodeHolderMossCrestMaterials(on: root)
    }

    private static func addCXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softElectrodeHolderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXHStems(on root: SCNNode) {
        if root.childNode(withName: "htCXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softElectrodeHolderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softElectrodeHolderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXHBees(on root: SCNNode) {
        if root.childNode(withName: "htCXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softElectrodeHolderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXHDew(on root: SCNNode) {
        if root.childNode(withName: "htCXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softElectrodeHolderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softElectrodeHolderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softElectrodeHolderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXHStone(on root: SCNNode) {
        if root.childNode(withName: "htCXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softElectrodeHolderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectrodeHolderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectrodeHolderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXHBase(on root: SCNNode) {
        if root.childNode(withName: "htCXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectrodeHolderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElectrodeHolderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElectrodeHolderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
