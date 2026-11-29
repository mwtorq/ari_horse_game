import SceneKit
import UIKit

/// Soft HT SoftRoyalFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoyalFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRxaBlooms(on: root)
        addRxaStems(on: root)
        addRxaLeaves(on: root)
        addRxaBees(on: root)
        addRxaDew(on: root)
        addRxaGrass(on: root)
        addRxaButterfly(on: root)
        addRxaStone(on: root)
        addRxaSoil(on: root)
        addRxaCloth(on: root)
        addRxaBase(on: root)
        addRxaShadow(on: root)
        polishSoftRoyalFernCrestMaterials(on: root)
    }

    private static func addRxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoyalFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRxaStems(on root: SCNNode) {
        if root.childNode(withName: "htRxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoyalFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoyalFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRxaBees(on root: SCNNode) {
        if root.childNode(withName: "htRxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoyalFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRxaDew(on root: SCNNode) {
        if root.childNode(withName: "htRxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoyalFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htRxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoyalFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoyalFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRxaStone(on root: SCNNode) {
        if root.childNode(withName: "htRxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoyalFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htRxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoyalFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htRxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoyalFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRxaBase(on root: SCNNode) {
        if root.childNode(withName: "htRxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoyalFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htRxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRxaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoyalFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoyalFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
