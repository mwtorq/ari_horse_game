import SceneKit
import UIKit

/// Soft HT SoftManureCoverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureCoverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXZBlooms(on: root)
        addGXZStems(on: root)
        addGXZLeaves(on: root)
        addGXZBees(on: root)
        addGXZDew(on: root)
        addGXZGrass(on: root)
        addGXZButterfly(on: root)
        addGXZStone(on: root)
        addGXZSoil(on: root)
        addGXZCloth(on: root)
        addGXZBase(on: root)
        addGXZShadow(on: root)
        polishSoftManureCoverBarnMossCrestMaterials(on: root)
    }

    private static func addGXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureCoverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXZStems(on root: SCNNode) {
        if root.childNode(withName: "htGXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureCoverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureCoverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXZBees(on root: SCNNode) {
        if root.childNode(withName: "htGXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureCoverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXZDew(on root: SCNNode) {
        if root.childNode(withName: "htGXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureCoverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureCoverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureCoverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXZStone(on root: SCNNode) {
        if root.childNode(withName: "htGXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureCoverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureCoverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureCoverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXZBase(on root: SCNNode) {
        if root.childNode(withName: "htGXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureCoverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureCoverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureCoverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
