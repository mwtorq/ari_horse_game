import SceneKit
import UIKit

/// Soft HT SoftRicePaddy accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRicePaddyLook3D {

    static func applyAll(on root: SCNNode) {
        addSrpBlooms(on: root)
        addSrpStems(on: root)
        addSrpLeaves(on: root)
        addSrpBees(on: root)
        addSrpDew(on: root)
        addSrpGrass(on: root)
        addSrpButterfly(on: root)
        addSrpStone(on: root)
        addSrpSoil(on: root)
        addSrpCloth(on: root)
        addSrpBase(on: root)
        addSrpShadow(on: root)
        polishSoftRicePaddyMaterials(on: root)
    }

    private static func addSrpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRicePaddyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrpStems(on root: SCNNode) {
        if root.childNode(withName: "htSrpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRicePaddyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRicePaddyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrpBees(on root: SCNNode) {
        if root.childNode(withName: "htSrpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRicePaddyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrpDew(on root: SCNNode) {
        if root.childNode(withName: "htSrpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRicePaddyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRicePaddyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRicePaddyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrpStone(on root: SCNNode) {
        if root.childNode(withName: "htSrpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRicePaddyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRicePaddySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRicePaddyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrpBase(on root: SCNNode) {
        if root.childNode(withName: "htSrpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRicePaddyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRicePaddyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRicePaddyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
