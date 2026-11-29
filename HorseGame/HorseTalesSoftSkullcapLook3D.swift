import SceneKit
import UIKit

/// Soft HT SoftSkullcap accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkullcapLook3D {

    static func applyAll(on root: SCNNode) {
        addSklBlooms(on: root)
        addSklStems(on: root)
        addSklLeaves(on: root)
        addSklBees(on: root)
        addSklDew(on: root)
        addSklGrass(on: root)
        addSklButterfly(on: root)
        addSklStone(on: root)
        addSklSoil(on: root)
        addSklCloth(on: root)
        addSklBase(on: root)
        addSklShadow(on: root)
        polishSoftSkullcapMaterials(on: root)
    }

    private static func addSklBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSklBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkullcapBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSklStems(on root: SCNNode) {
        if root.childNode(withName: "htSklStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkullcapStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSklLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSklLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkullcapLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSklBees(on root: SCNNode) {
        if root.childNode(withName: "htSklBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkullcapBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSklDew(on root: SCNNode) {
        if root.childNode(withName: "htSklDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkullcapDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSklGrass(on root: SCNNode) {
        if root.childNode(withName: "htSklGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkullcapGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSklButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSklButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkullcapButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSklStone(on root: SCNNode) {
        if root.childNode(withName: "htSklStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkullcapStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSklSoil(on root: SCNNode) {
        if root.childNode(withName: "htSklSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSklCloth(on root: SCNNode) {
        if root.childNode(withName: "htSklCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSklBase(on root: SCNNode) {
        if root.childNode(withName: "htSklBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSklShadow(on root: SCNNode) {
        if root.childNode(withName: "htSklShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSklShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkullcapMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
