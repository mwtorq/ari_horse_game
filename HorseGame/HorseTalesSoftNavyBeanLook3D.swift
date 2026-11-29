import SceneKit
import UIKit

/// Soft HT SoftNavyBean accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNavyBeanLook3D {

    static func applyAll(on root: SCNNode) {
        addSnvBlooms(on: root)
        addSnvStems(on: root)
        addSnvLeaves(on: root)
        addSnvBees(on: root)
        addSnvDew(on: root)
        addSnvGrass(on: root)
        addSnvButterfly(on: root)
        addSnvStone(on: root)
        addSnvSoil(on: root)
        addSnvCloth(on: root)
        addSnvBase(on: root)
        addSnvShadow(on: root)
        polishSoftNavyBeanMaterials(on: root)
    }

    private static func addSnvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNavyBeanBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnvStems(on root: SCNNode) {
        if root.childNode(withName: "htSnvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNavyBeanStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNavyBeanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnvBees(on root: SCNNode) {
        if root.childNode(withName: "htSnvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNavyBeanBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnvDew(on root: SCNNode) {
        if root.childNode(withName: "htSnvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNavyBeanDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNavyBeanGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNavyBeanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnvStone(on root: SCNNode) {
        if root.childNode(withName: "htSnvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNavyBeanStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNavyBeanSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNavyBeanCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnvBase(on root: SCNNode) {
        if root.childNode(withName: "htSnvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNavyBeanBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNavyBeanShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNavyBeanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
