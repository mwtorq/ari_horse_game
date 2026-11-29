import SceneKit
import UIKit

/// Soft HT SoftGhostPepperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGhostPepperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGhpBlooms(on: root)
        addGhpStems(on: root)
        addGhpLeaves(on: root)
        addGhpBees(on: root)
        addGhpDew(on: root)
        addGhpGrass(on: root)
        addGhpButterfly(on: root)
        addGhpStone(on: root)
        addGhpSoil(on: root)
        addGhpCloth(on: root)
        addGhpBase(on: root)
        addGhpShadow(on: root)
        polishSoftGhostPepperCrestMaterials(on: root)
    }

    private static func addGhpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGhpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGhostPepperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhpStems(on root: SCNNode) {
        if root.childNode(withName: "htGhpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGhostPepperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGhpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGhostPepperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGhpBees(on root: SCNNode) {
        if root.childNode(withName: "htGhpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGhostPepperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhpDew(on root: SCNNode) {
        if root.childNode(withName: "htGhpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGhostPepperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGhpGrass(on root: SCNNode) {
        if root.childNode(withName: "htGhpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGhostPepperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGhpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGhpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGhostPepperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhpStone(on root: SCNNode) {
        if root.childNode(withName: "htGhpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGhostPepperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhpSoil(on root: SCNNode) {
        if root.childNode(withName: "htGhpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGhostPepperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhpCloth(on root: SCNNode) {
        if root.childNode(withName: "htGhpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGhostPepperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhpBase(on root: SCNNode) {
        if root.childNode(withName: "htGhpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGhostPepperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhpShadow(on root: SCNNode) {
        if root.childNode(withName: "htGhpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGhostPepperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGhostPepperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
