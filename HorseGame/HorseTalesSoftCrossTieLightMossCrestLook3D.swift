import SceneKit
import UIKit

/// Soft HT SoftCrossTieLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDBBlooms(on: root)
        addHDBStems(on: root)
        addHDBLeaves(on: root)
        addHDBBees(on: root)
        addHDBDew(on: root)
        addHDBGrass(on: root)
        addHDBButterfly(on: root)
        addHDBStone(on: root)
        addHDBSoil(on: root)
        addHDBCloth(on: root)
        addHDBBase(on: root)
        addHDBShadow(on: root)
        polishSoftCrossTieLightMossCrestMaterials(on: root)
    }

    private static func addHDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDBStems(on root: SCNNode) {
        if root.childNode(withName: "htHDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDBBees(on root: SCNNode) {
        if root.childNode(withName: "htHDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDBDew(on root: SCNNode) {
        if root.childNode(withName: "htHDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDBStone(on root: SCNNode) {
        if root.childNode(withName: "htHDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDBBase(on root: SCNNode) {
        if root.childNode(withName: "htHDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
