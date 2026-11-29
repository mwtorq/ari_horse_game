import SceneKit
import UIKit

/// Soft HT SoftWheelHubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelHubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTdwBlooms(on: root)
        addTdwStems(on: root)
        addTdwLeaves(on: root)
        addTdwBees(on: root)
        addTdwDew(on: root)
        addTdwGrass(on: root)
        addTdwButterfly(on: root)
        addTdwStone(on: root)
        addTdwSoil(on: root)
        addTdwCloth(on: root)
        addTdwBase(on: root)
        addTdwShadow(on: root)
        polishSoftWheelHubMossCrestMaterials(on: root)
    }

    private static func addTdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelHubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTdwStems(on root: SCNNode) {
        if root.childNode(withName: "htTdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelHubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelHubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTdwBees(on root: SCNNode) {
        if root.childNode(withName: "htTdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelHubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTdwDew(on root: SCNNode) {
        if root.childNode(withName: "htTdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelHubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelHubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelHubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTdwStone(on root: SCNNode) {
        if root.childNode(withName: "htTdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelHubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWheelHubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWheelHubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTdwBase(on root: SCNNode) {
        if root.childNode(withName: "htTdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWheelHubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTdwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWheelHubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelHubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
