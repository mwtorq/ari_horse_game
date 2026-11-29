import SceneKit
import UIKit

/// Soft HT SoftPanelSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPanelSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCRBlooms(on: root)
        addDCRStems(on: root)
        addDCRLeaves(on: root)
        addDCRBees(on: root)
        addDCRDew(on: root)
        addDCRGrass(on: root)
        addDCRButterfly(on: root)
        addDCRStone(on: root)
        addDCRSoil(on: root)
        addDCRCloth(on: root)
        addDCRBase(on: root)
        addDCRShadow(on: root)
        polishSoftPanelSawMossCrestMaterials(on: root)
    }

    private static func addDCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPanelSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCRStems(on root: SCNNode) {
        if root.childNode(withName: "htDCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPanelSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPanelSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCRBees(on root: SCNNode) {
        if root.childNode(withName: "htDCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPanelSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCRDew(on root: SCNNode) {
        if root.childNode(withName: "htDCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPanelSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPanelSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPanelSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCRStone(on root: SCNNode) {
        if root.childNode(withName: "htDCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPanelSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCRBase(on root: SCNNode) {
        if root.childNode(withName: "htDCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPanelSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPanelSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
