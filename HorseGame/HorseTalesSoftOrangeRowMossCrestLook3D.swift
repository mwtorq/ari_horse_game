import SceneKit
import UIKit

/// Soft HT SoftOrangeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrangeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALUBlooms(on: root)
        addALUStems(on: root)
        addALULeaves(on: root)
        addALUBees(on: root)
        addALUDew(on: root)
        addALUGrass(on: root)
        addALUButterfly(on: root)
        addALUStone(on: root)
        addALUSoil(on: root)
        addALUCloth(on: root)
        addALUBase(on: root)
        addALUShadow(on: root)
        polishSoftOrangeRowMossCrestMaterials(on: root)
    }

    private static func addALUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrangeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALUStems(on root: SCNNode) {
        if root.childNode(withName: "htALUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrangeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALULeaves(on root: SCNNode) {
        if root.childNode(withName: "htALULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrangeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALUBees(on root: SCNNode) {
        if root.childNode(withName: "htALUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrangeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALUDew(on root: SCNNode) {
        if root.childNode(withName: "htALUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrangeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALUGrass(on root: SCNNode) {
        if root.childNode(withName: "htALUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrangeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrangeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALUStone(on root: SCNNode) {
        if root.childNode(withName: "htALUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrangeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALUSoil(on root: SCNNode) {
        if root.childNode(withName: "htALUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrangeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALUCloth(on root: SCNNode) {
        if root.childNode(withName: "htALUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrangeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALUBase(on root: SCNNode) {
        if root.childNode(withName: "htALUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrangeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALUShadow(on root: SCNNode) {
        if root.childNode(withName: "htALUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrangeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrangeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
