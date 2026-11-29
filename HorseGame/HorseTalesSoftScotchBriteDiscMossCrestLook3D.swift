import SceneKit
import UIKit

/// Soft HT SoftScotchBriteDiscMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScotchBriteDiscMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJRBlooms(on: root)
        addDJRStems(on: root)
        addDJRLeaves(on: root)
        addDJRBees(on: root)
        addDJRDew(on: root)
        addDJRGrass(on: root)
        addDJRButterfly(on: root)
        addDJRStone(on: root)
        addDJRSoil(on: root)
        addDJRCloth(on: root)
        addDJRBase(on: root)
        addDJRShadow(on: root)
        polishSoftScotchBriteDiscMossCrestMaterials(on: root)
    }

    private static func addDJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScotchBriteDiscMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJRStems(on root: SCNNode) {
        if root.childNode(withName: "htDJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScotchBriteDiscMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScotchBriteDiscMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJRBees(on root: SCNNode) {
        if root.childNode(withName: "htDJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScotchBriteDiscMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJRDew(on root: SCNNode) {
        if root.childNode(withName: "htDJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScotchBriteDiscMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScotchBriteDiscMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScotchBriteDiscMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJRStone(on root: SCNNode) {
        if root.childNode(withName: "htDJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScotchBriteDiscMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScotchBriteDiscMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScotchBriteDiscMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJRBase(on root: SCNNode) {
        if root.childNode(withName: "htDJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScotchBriteDiscMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScotchBriteDiscMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScotchBriteDiscMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
