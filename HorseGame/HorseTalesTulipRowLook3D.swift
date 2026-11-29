import SceneKit
import UIKit

/// Soft HT TulipRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTulipRowLook3D {

    static func applyAll(on root: SCNNode) {
        addTlrBlooms(on: root)
        addTlrStems(on: root)
        addTlrLeaves(on: root)
        addTlrBees(on: root)
        addTlrDew(on: root)
        addTlrGrass(on: root)
        addTlrButterfly(on: root)
        addTlrStone(on: root)
        addTlrSoil(on: root)
        addTlrCloth(on: root)
        addTlrBase(on: root)
        addTlrShadow(on: root)
        polishTulipRowMaterials(on: root)
    }

    private static func addTlrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTlrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.tulipRowBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.22, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlrStems(on root: SCNNode) {
        if root.childNode(withName: "htTlrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.tulipRowStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.11, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTlrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTlrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.tulipRowLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.25, p.z + -0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTlrBees(on root: SCNNode) {
        if root.childNode(withName: "htTlrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.tulipRowBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.32, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlrDew(on root: SCNNode) {
        if root.childNode(withName: "htTlrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.tulipRowDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.12, p.z + -0.2)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTlrGrass(on root: SCNNode) {
        if root.childNode(withName: "htTlrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.tulipRowGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.24, p.z + -0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTlrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTlrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.tulipRowButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.38, p.z + -0.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlrStone(on root: SCNNode) {
        if root.childNode(withName: "htTlrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.tulipRowStone(index: i)
            st.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.1)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTlrSoil(on root: SCNNode) {
        if root.childNode(withName: "htTlrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.tulipRowSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.2)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addTlrCloth(on root: SCNNode) {
        if root.childNode(withName: "htTlrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.tulipRowCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTlrBase(on root: SCNNode) {
        if root.childNode(withName: "htTlrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.tulipRowBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTlrShadow(on root: SCNNode) {
        if root.childNode(withName: "htTlrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.tulipRowShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTulipRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
