import SceneKit
import UIKit

/// Soft HT SoftNumberLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMQBlooms(on: root)
        addIMQStems(on: root)
        addIMQLeaves(on: root)
        addIMQBees(on: root)
        addIMQDew(on: root)
        addIMQGrass(on: root)
        addIMQButterfly(on: root)
        addIMQStone(on: root)
        addIMQSoil(on: root)
        addIMQCloth(on: root)
        addIMQBase(on: root)
        addIMQShadow(on: root)
        polishSoftNumberLabelMossCrestMaterials(on: root)
    }

    private static func addIMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMQStems(on root: SCNNode) {
        if root.childNode(withName: "htIMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMQBees(on root: SCNNode) {
        if root.childNode(withName: "htIMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMQDew(on root: SCNNode) {
        if root.childNode(withName: "htIMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMQStone(on root: SCNNode) {
        if root.childNode(withName: "htIMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMQBase(on root: SCNNode) {
        if root.childNode(withName: "htIMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNumberLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
