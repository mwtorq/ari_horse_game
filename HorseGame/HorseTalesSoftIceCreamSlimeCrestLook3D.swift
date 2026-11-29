import SceneKit
import UIKit

/// Soft HT SoftIceCreamSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceCreamSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVpwBlooms(on: root)
        addVpwStems(on: root)
        addVpwLeaves(on: root)
        addVpwBees(on: root)
        addVpwDew(on: root)
        addVpwGrass(on: root)
        addVpwButterfly(on: root)
        addVpwStone(on: root)
        addVpwSoil(on: root)
        addVpwCloth(on: root)
        addVpwBase(on: root)
        addVpwShadow(on: root)
        polishSoftIceCreamSlimeCrestMaterials(on: root)
    }

    private static func addVpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceCreamSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpwStems(on root: SCNNode) {
        if root.childNode(withName: "htVpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceCreamSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceCreamSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVpwBees(on root: SCNNode) {
        if root.childNode(withName: "htVpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceCreamSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpwDew(on root: SCNNode) {
        if root.childNode(withName: "htVpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceCreamSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceCreamSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceCreamSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpwStone(on root: SCNNode) {
        if root.childNode(withName: "htVpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceCreamSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceCreamSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceCreamSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpwBase(on root: SCNNode) {
        if root.childNode(withName: "htVpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceCreamSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceCreamSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceCreamSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
