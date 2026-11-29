import SceneKit
import UIKit

/// Soft HT SoftMarbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGovBlooms(on: root)
        addGovStems(on: root)
        addGovLeaves(on: root)
        addGovBees(on: root)
        addGovDew(on: root)
        addGovGrass(on: root)
        addGovButterfly(on: root)
        addGovStone(on: root)
        addGovSoil(on: root)
        addGovCloth(on: root)
        addGovBase(on: root)
        addGovShadow(on: root)
        polishSoftMarbleMossCrestMaterials(on: root)
    }

    private static func addGovBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGovBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGovStems(on root: SCNNode) {
        if root.childNode(withName: "htGovStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGovLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGovLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGovBees(on root: SCNNode) {
        if root.childNode(withName: "htGovBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGovDew(on root: SCNNode) {
        if root.childNode(withName: "htGovDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGovGrass(on root: SCNNode) {
        if root.childNode(withName: "htGovGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGovButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGovButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGovStone(on root: SCNNode) {
        if root.childNode(withName: "htGovStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGovSoil(on root: SCNNode) {
        if root.childNode(withName: "htGovSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGovCloth(on root: SCNNode) {
        if root.childNode(withName: "htGovCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGovBase(on root: SCNNode) {
        if root.childNode(withName: "htGovBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGovShadow(on root: SCNNode) {
        if root.childNode(withName: "htGovShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGovShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
