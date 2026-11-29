import SceneKit
import UIKit

/// Soft HT SoftGuanoBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuanoBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQWBlooms(on: root)
        addDQWStems(on: root)
        addDQWLeaves(on: root)
        addDQWBees(on: root)
        addDQWDew(on: root)
        addDQWGrass(on: root)
        addDQWButterfly(on: root)
        addDQWStone(on: root)
        addDQWSoil(on: root)
        addDQWCloth(on: root)
        addDQWBase(on: root)
        addDQWShadow(on: root)
        polishSoftGuanoBagMossCrestMaterials(on: root)
    }

    private static func addDQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuanoBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQWStems(on root: SCNNode) {
        if root.childNode(withName: "htDQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuanoBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuanoBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQWBees(on root: SCNNode) {
        if root.childNode(withName: "htDQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuanoBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQWDew(on root: SCNNode) {
        if root.childNode(withName: "htDQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuanoBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuanoBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuanoBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQWStone(on root: SCNNode) {
        if root.childNode(withName: "htDQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuanoBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuanoBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuanoBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQWBase(on root: SCNNode) {
        if root.childNode(withName: "htDQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuanoBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuanoBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuanoBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
