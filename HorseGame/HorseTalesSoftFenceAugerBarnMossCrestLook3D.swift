import SceneKit
import UIKit

/// Soft HT SoftFenceAugerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceAugerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVZBlooms(on: root)
        addGVZStems(on: root)
        addGVZLeaves(on: root)
        addGVZBees(on: root)
        addGVZDew(on: root)
        addGVZGrass(on: root)
        addGVZButterfly(on: root)
        addGVZStone(on: root)
        addGVZSoil(on: root)
        addGVZCloth(on: root)
        addGVZBase(on: root)
        addGVZShadow(on: root)
        polishSoftFenceAugerBarnMossCrestMaterials(on: root)
    }

    private static func addGVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceAugerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVZStems(on root: SCNNode) {
        if root.childNode(withName: "htGVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceAugerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceAugerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVZBees(on root: SCNNode) {
        if root.childNode(withName: "htGVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceAugerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVZDew(on root: SCNNode) {
        if root.childNode(withName: "htGVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceAugerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceAugerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceAugerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVZStone(on root: SCNNode) {
        if root.childNode(withName: "htGVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceAugerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceAugerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceAugerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVZBase(on root: SCNNode) {
        if root.childNode(withName: "htGVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceAugerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceAugerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceAugerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
