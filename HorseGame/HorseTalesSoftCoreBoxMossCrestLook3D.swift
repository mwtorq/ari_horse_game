import SceneKit
import UIKit

/// Soft HT SoftCoreBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEWBlooms(on: root)
        addDEWStems(on: root)
        addDEWLeaves(on: root)
        addDEWBees(on: root)
        addDEWDew(on: root)
        addDEWGrass(on: root)
        addDEWButterfly(on: root)
        addDEWStone(on: root)
        addDEWSoil(on: root)
        addDEWCloth(on: root)
        addDEWBase(on: root)
        addDEWShadow(on: root)
        polishSoftCoreBoxMossCrestMaterials(on: root)
    }

    private static func addDEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEWStems(on root: SCNNode) {
        if root.childNode(withName: "htDEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEWBees(on root: SCNNode) {
        if root.childNode(withName: "htDEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEWDew(on root: SCNNode) {
        if root.childNode(withName: "htDEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEWStone(on root: SCNNode) {
        if root.childNode(withName: "htDEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEWBase(on root: SCNNode) {
        if root.childNode(withName: "htDEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
