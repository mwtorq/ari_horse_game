import SceneKit
import UIKit

/// Soft HT SoftTurmericRootCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurmericRootCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTmrBlooms(on: root)
        addTmrStems(on: root)
        addTmrLeaves(on: root)
        addTmrBees(on: root)
        addTmrDew(on: root)
        addTmrGrass(on: root)
        addTmrButterfly(on: root)
        addTmrStone(on: root)
        addTmrSoil(on: root)
        addTmrCloth(on: root)
        addTmrBase(on: root)
        addTmrShadow(on: root)
        polishSoftTurmericRootCrestMaterials(on: root)
    }

    private static func addTmrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTmrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurmericRootCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmrStems(on root: SCNNode) {
        if root.childNode(withName: "htTmrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurmericRootCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTmrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurmericRootCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTmrBees(on root: SCNNode) {
        if root.childNode(withName: "htTmrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurmericRootCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmrDew(on root: SCNNode) {
        if root.childNode(withName: "htTmrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurmericRootCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTmrGrass(on root: SCNNode) {
        if root.childNode(withName: "htTmrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurmericRootCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTmrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTmrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurmericRootCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmrStone(on root: SCNNode) {
        if root.childNode(withName: "htTmrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurmericRootCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmrSoil(on root: SCNNode) {
        if root.childNode(withName: "htTmrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmrCloth(on root: SCNNode) {
        if root.childNode(withName: "htTmrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmrBase(on root: SCNNode) {
        if root.childNode(withName: "htTmrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmrShadow(on root: SCNNode) {
        if root.childNode(withName: "htTmrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurmericRootCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
