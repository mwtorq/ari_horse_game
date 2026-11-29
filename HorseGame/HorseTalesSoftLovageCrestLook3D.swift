import SceneKit
import UIKit

/// Soft HT SoftLovageCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLovageCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLovBlooms(on: root)
        addLovStems(on: root)
        addLovLeaves(on: root)
        addLovBees(on: root)
        addLovDew(on: root)
        addLovGrass(on: root)
        addLovButterfly(on: root)
        addLovStone(on: root)
        addLovSoil(on: root)
        addLovCloth(on: root)
        addLovBase(on: root)
        addLovShadow(on: root)
        polishSoftLovageCrestMaterials(on: root)
    }

    private static func addLovBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLovBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLovageCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLovStems(on root: SCNNode) {
        if root.childNode(withName: "htLovStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLovageCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLovLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLovLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLovageCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLovBees(on root: SCNNode) {
        if root.childNode(withName: "htLovBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLovageCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLovDew(on root: SCNNode) {
        if root.childNode(withName: "htLovDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLovageCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLovGrass(on root: SCNNode) {
        if root.childNode(withName: "htLovGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLovageCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLovButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLovButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLovageCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLovStone(on root: SCNNode) {
        if root.childNode(withName: "htLovStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLovageCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLovSoil(on root: SCNNode) {
        if root.childNode(withName: "htLovSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLovCloth(on root: SCNNode) {
        if root.childNode(withName: "htLovCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLovBase(on root: SCNNode) {
        if root.childNode(withName: "htLovBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLovShadow(on root: SCNNode) {
        if root.childNode(withName: "htLovShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLovShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLovageCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
