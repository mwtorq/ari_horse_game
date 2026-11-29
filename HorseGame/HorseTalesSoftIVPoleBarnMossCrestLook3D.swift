import SceneKit
import UIKit

/// Soft HT SoftIVPoleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIVPoleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDWBlooms(on: root)
        addGDWStems(on: root)
        addGDWLeaves(on: root)
        addGDWBees(on: root)
        addGDWDew(on: root)
        addGDWGrass(on: root)
        addGDWButterfly(on: root)
        addGDWStone(on: root)
        addGDWSoil(on: root)
        addGDWCloth(on: root)
        addGDWBase(on: root)
        addGDWShadow(on: root)
        polishSoftIVPoleBarnMossCrestMaterials(on: root)
    }

    private static func addGDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softIVPoleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDWStems(on root: SCNNode) {
        if root.childNode(withName: "htGDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softIVPoleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softIVPoleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDWBees(on root: SCNNode) {
        if root.childNode(withName: "htGDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softIVPoleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDWDew(on root: SCNNode) {
        if root.childNode(withName: "htGDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softIVPoleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softIVPoleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softIVPoleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDWStone(on root: SCNNode) {
        if root.childNode(withName: "htGDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softIVPoleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVPoleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVPoleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDWBase(on root: SCNNode) {
        if root.childNode(withName: "htGDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVPoleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVPoleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIVPoleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
