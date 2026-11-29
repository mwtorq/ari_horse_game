import SceneKit
import UIKit

/// Soft HT SoftReinRunningMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinRunningMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUIBlooms(on: root)
        addHUIStems(on: root)
        addHUILeaves(on: root)
        addHUIBees(on: root)
        addHUIDew(on: root)
        addHUIGrass(on: root)
        addHUIButterfly(on: root)
        addHUIStone(on: root)
        addHUISoil(on: root)
        addHUICloth(on: root)
        addHUIBase(on: root)
        addHUIShadow(on: root)
        polishSoftReinRunningMossCrestMaterials(on: root)
    }

    private static func addHUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinRunningMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUIStems(on root: SCNNode) {
        if root.childNode(withName: "htHUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinRunningMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinRunningMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUIBees(on root: SCNNode) {
        if root.childNode(withName: "htHUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinRunningMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUIDew(on root: SCNNode) {
        if root.childNode(withName: "htHUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinRunningMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinRunningMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinRunningMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUIStone(on root: SCNNode) {
        if root.childNode(withName: "htHUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinRunningMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUISoil(on root: SCNNode) {
        if root.childNode(withName: "htHUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinRunningMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUICloth(on root: SCNNode) {
        if root.childNode(withName: "htHUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinRunningMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUIBase(on root: SCNNode) {
        if root.childNode(withName: "htHUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinRunningMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinRunningMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinRunningMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
