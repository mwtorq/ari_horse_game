import SceneKit
import UIKit

/// Soft HT SoftWaterAutoBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterAutoBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWZBlooms(on: root)
        addGWZStems(on: root)
        addGWZLeaves(on: root)
        addGWZBees(on: root)
        addGWZDew(on: root)
        addGWZGrass(on: root)
        addGWZButterfly(on: root)
        addGWZStone(on: root)
        addGWZSoil(on: root)
        addGWZCloth(on: root)
        addGWZBase(on: root)
        addGWZShadow(on: root)
        polishSoftWaterAutoBarnMossCrestMaterials(on: root)
    }

    private static func addGWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterAutoBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWZStems(on root: SCNNode) {
        if root.childNode(withName: "htGWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterAutoBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterAutoBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWZBees(on root: SCNNode) {
        if root.childNode(withName: "htGWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterAutoBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWZDew(on root: SCNNode) {
        if root.childNode(withName: "htGWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterAutoBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterAutoBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterAutoBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWZStone(on root: SCNNode) {
        if root.childNode(withName: "htGWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterAutoBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterAutoBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterAutoBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWZBase(on root: SCNNode) {
        if root.childNode(withName: "htGWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterAutoBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterAutoBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterAutoBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
