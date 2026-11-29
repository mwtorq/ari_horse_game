import SceneKit
import UIKit

/// Soft HT SoftWoodpeckerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodpeckerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHtaBlooms(on: root)
        addHtaStems(on: root)
        addHtaLeaves(on: root)
        addHtaBees(on: root)
        addHtaDew(on: root)
        addHtaGrass(on: root)
        addHtaButterfly(on: root)
        addHtaStone(on: root)
        addHtaSoil(on: root)
        addHtaCloth(on: root)
        addHtaBase(on: root)
        addHtaShadow(on: root)
        polishSoftWoodpeckerMossCrestMaterials(on: root)
    }

    private static func addHtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodpeckerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtaStems(on root: SCNNode) {
        if root.childNode(withName: "htHtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodpeckerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodpeckerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHtaBees(on root: SCNNode) {
        if root.childNode(withName: "htHtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodpeckerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtaDew(on root: SCNNode) {
        if root.childNode(withName: "htHtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodpeckerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htHtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodpeckerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodpeckerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtaStone(on root: SCNNode) {
        if root.childNode(withName: "htHtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodpeckerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htHtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodpeckerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htHtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodpeckerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtaBase(on root: SCNNode) {
        if root.childNode(withName: "htHtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodpeckerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htHtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodpeckerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodpeckerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
