import SceneKit
import UIKit

/// Soft HT SoftRyeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRyeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADUBlooms(on: root)
        addADUStems(on: root)
        addADULeaves(on: root)
        addADUBees(on: root)
        addADUDew(on: root)
        addADUGrass(on: root)
        addADUButterfly(on: root)
        addADUStone(on: root)
        addADUSoil(on: root)
        addADUCloth(on: root)
        addADUBase(on: root)
        addADUShadow(on: root)
        polishSoftRyeRowMossCrestMaterials(on: root)
    }

    private static func addADUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRyeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADUStems(on root: SCNNode) {
        if root.childNode(withName: "htADUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRyeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADULeaves(on root: SCNNode) {
        if root.childNode(withName: "htADULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRyeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADUBees(on root: SCNNode) {
        if root.childNode(withName: "htADUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRyeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADUDew(on root: SCNNode) {
        if root.childNode(withName: "htADUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRyeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADUGrass(on root: SCNNode) {
        if root.childNode(withName: "htADUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRyeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRyeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADUStone(on root: SCNNode) {
        if root.childNode(withName: "htADUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRyeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADUSoil(on root: SCNNode) {
        if root.childNode(withName: "htADUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADUCloth(on root: SCNNode) {
        if root.childNode(withName: "htADUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADUBase(on root: SCNNode) {
        if root.childNode(withName: "htADUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADUShadow(on root: SCNNode) {
        if root.childNode(withName: "htADUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRyeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRyeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
