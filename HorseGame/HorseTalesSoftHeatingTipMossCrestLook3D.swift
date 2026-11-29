import SceneKit
import UIKit

/// Soft HT SoftHeatingTipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeatingTipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWWBlooms(on: root)
        addEWWStems(on: root)
        addEWWLeaves(on: root)
        addEWWBees(on: root)
        addEWWDew(on: root)
        addEWWGrass(on: root)
        addEWWButterfly(on: root)
        addEWWStone(on: root)
        addEWWSoil(on: root)
        addEWWCloth(on: root)
        addEWWBase(on: root)
        addEWWShadow(on: root)
        polishSoftHeatingTipMossCrestMaterials(on: root)
    }

    private static func addEWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeatingTipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWWStems(on root: SCNNode) {
        if root.childNode(withName: "htEWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeatingTipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeatingTipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWWBees(on root: SCNNode) {
        if root.childNode(withName: "htEWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeatingTipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWWDew(on root: SCNNode) {
        if root.childNode(withName: "htEWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeatingTipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeatingTipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeatingTipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWWStone(on root: SCNNode) {
        if root.childNode(withName: "htEWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeatingTipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeatingTipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeatingTipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWWBase(on root: SCNNode) {
        if root.childNode(withName: "htEWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeatingTipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeatingTipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeatingTipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
