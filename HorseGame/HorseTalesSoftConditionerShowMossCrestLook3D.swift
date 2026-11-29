import SceneKit
import UIKit

/// Soft HT SoftConditionerShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConditionerShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAUBlooms(on: root)
        addGAUStems(on: root)
        addGAULeaves(on: root)
        addGAUBees(on: root)
        addGAUDew(on: root)
        addGAUGrass(on: root)
        addGAUButterfly(on: root)
        addGAUStone(on: root)
        addGAUSoil(on: root)
        addGAUCloth(on: root)
        addGAUBase(on: root)
        addGAUShadow(on: root)
        polishSoftConditionerShowMossCrestMaterials(on: root)
    }

    private static func addGAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softConditionerShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAUStems(on root: SCNNode) {
        if root.childNode(withName: "htGAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softConditionerShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softConditionerShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAUBees(on root: SCNNode) {
        if root.childNode(withName: "htGAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softConditionerShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAUDew(on root: SCNNode) {
        if root.childNode(withName: "htGAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softConditionerShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softConditionerShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softConditionerShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAUStone(on root: SCNNode) {
        if root.childNode(withName: "htGAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softConditionerShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConditionerShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConditionerShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAUBase(on root: SCNNode) {
        if root.childNode(withName: "htGAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConditionerShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConditionerShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConditionerShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
