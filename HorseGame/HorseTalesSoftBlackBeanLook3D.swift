import SceneKit
import UIKit

/// Soft HT SoftBlackBean accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackBeanLook3D {

    static func applyAll(on root: SCNNode) {
        addSbbBlooms(on: root)
        addSbbStems(on: root)
        addSbbLeaves(on: root)
        addSbbBees(on: root)
        addSbbDew(on: root)
        addSbbGrass(on: root)
        addSbbButterfly(on: root)
        addSbbStone(on: root)
        addSbbSoil(on: root)
        addSbbCloth(on: root)
        addSbbBase(on: root)
        addSbbShadow(on: root)
        polishSoftBlackBeanMaterials(on: root)
    }

    private static func addSbbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackBeanBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbbStems(on root: SCNNode) {
        if root.childNode(withName: "htSbbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackBeanStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackBeanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbbBees(on root: SCNNode) {
        if root.childNode(withName: "htSbbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackBeanBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbbDew(on root: SCNNode) {
        if root.childNode(withName: "htSbbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackBeanDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackBeanGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackBeanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbbStone(on root: SCNNode) {
        if root.childNode(withName: "htSbbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackBeanStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackBeanSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackBeanCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbbBase(on root: SCNNode) {
        if root.childNode(withName: "htSbbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackBeanBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackBeanShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackBeanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
