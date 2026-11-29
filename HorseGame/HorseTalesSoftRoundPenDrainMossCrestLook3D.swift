import SceneKit
import UIKit

/// Soft HT SoftRoundPenDrainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenDrainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBWBlooms(on: root)
        addHBWStems(on: root)
        addHBWLeaves(on: root)
        addHBWBees(on: root)
        addHBWDew(on: root)
        addHBWGrass(on: root)
        addHBWButterfly(on: root)
        addHBWStone(on: root)
        addHBWSoil(on: root)
        addHBWCloth(on: root)
        addHBWBase(on: root)
        addHBWShadow(on: root)
        polishSoftRoundPenDrainMossCrestMaterials(on: root)
    }

    private static func addHBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenDrainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBWStems(on root: SCNNode) {
        if root.childNode(withName: "htHBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenDrainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenDrainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBWBees(on root: SCNNode) {
        if root.childNode(withName: "htHBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenDrainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBWDew(on root: SCNNode) {
        if root.childNode(withName: "htHBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenDrainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenDrainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenDrainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBWStone(on root: SCNNode) {
        if root.childNode(withName: "htHBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenDrainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenDrainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenDrainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBWBase(on root: SCNNode) {
        if root.childNode(withName: "htHBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenDrainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenDrainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenDrainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
