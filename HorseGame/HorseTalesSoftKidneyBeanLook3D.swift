import SceneKit
import UIKit

/// Soft HT SoftKidneyBean accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKidneyBeanLook3D {

    static func applyAll(on root: SCNNode) {
        addSkbBlooms(on: root)
        addSkbStems(on: root)
        addSkbLeaves(on: root)
        addSkbBees(on: root)
        addSkbDew(on: root)
        addSkbGrass(on: root)
        addSkbButterfly(on: root)
        addSkbStone(on: root)
        addSkbSoil(on: root)
        addSkbCloth(on: root)
        addSkbBase(on: root)
        addSkbShadow(on: root)
        polishSoftKidneyBeanMaterials(on: root)
    }

    private static func addSkbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKidneyBeanBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkbStems(on root: SCNNode) {
        if root.childNode(withName: "htSkbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKidneyBeanStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKidneyBeanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkbBees(on root: SCNNode) {
        if root.childNode(withName: "htSkbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKidneyBeanBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkbDew(on root: SCNNode) {
        if root.childNode(withName: "htSkbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKidneyBeanDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKidneyBeanGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKidneyBeanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkbStone(on root: SCNNode) {
        if root.childNode(withName: "htSkbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKidneyBeanStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKidneyBeanSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKidneyBeanCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkbBase(on root: SCNNode) {
        if root.childNode(withName: "htSkbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKidneyBeanBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKidneyBeanShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKidneyBeanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
