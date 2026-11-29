import SceneKit
import UIKit

/// Soft HT SoftGyalectaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGyalectaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMnxBlooms(on: root)
        addMnxStems(on: root)
        addMnxLeaves(on: root)
        addMnxBees(on: root)
        addMnxDew(on: root)
        addMnxGrass(on: root)
        addMnxButterfly(on: root)
        addMnxStone(on: root)
        addMnxSoil(on: root)
        addMnxCloth(on: root)
        addMnxBase(on: root)
        addMnxShadow(on: root)
        polishSoftGyalectaCrestMaterials(on: root)
    }

    private static func addMnxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMnxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGyalectaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnxStems(on root: SCNNode) {
        if root.childNode(withName: "htMnxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGyalectaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMnxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGyalectaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMnxBees(on root: SCNNode) {
        if root.childNode(withName: "htMnxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGyalectaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnxDew(on root: SCNNode) {
        if root.childNode(withName: "htMnxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGyalectaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMnxGrass(on root: SCNNode) {
        if root.childNode(withName: "htMnxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGyalectaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMnxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMnxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGyalectaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnxStone(on root: SCNNode) {
        if root.childNode(withName: "htMnxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGyalectaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnxSoil(on root: SCNNode) {
        if root.childNode(withName: "htMnxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyalectaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnxCloth(on root: SCNNode) {
        if root.childNode(withName: "htMnxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyalectaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnxBase(on root: SCNNode) {
        if root.childNode(withName: "htMnxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyalectaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnxShadow(on root: SCNNode) {
        if root.childNode(withName: "htMnxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGyalectaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGyalectaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
