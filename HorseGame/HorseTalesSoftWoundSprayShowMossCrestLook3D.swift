import SceneKit
import UIKit

/// Soft HT SoftWoundSprayShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoundSprayShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAZBlooms(on: root)
        addGAZStems(on: root)
        addGAZLeaves(on: root)
        addGAZBees(on: root)
        addGAZDew(on: root)
        addGAZGrass(on: root)
        addGAZButterfly(on: root)
        addGAZStone(on: root)
        addGAZSoil(on: root)
        addGAZCloth(on: root)
        addGAZBase(on: root)
        addGAZShadow(on: root)
        polishSoftWoundSprayShowMossCrestMaterials(on: root)
    }

    private static func addGAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoundSprayShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAZStems(on root: SCNNode) {
        if root.childNode(withName: "htGAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoundSprayShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoundSprayShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAZBees(on root: SCNNode) {
        if root.childNode(withName: "htGAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoundSprayShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAZDew(on root: SCNNode) {
        if root.childNode(withName: "htGAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoundSprayShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoundSprayShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoundSprayShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAZStone(on root: SCNNode) {
        if root.childNode(withName: "htGAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoundSprayShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoundSprayShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoundSprayShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAZBase(on root: SCNNode) {
        if root.childNode(withName: "htGAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoundSprayShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoundSprayShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoundSprayShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
