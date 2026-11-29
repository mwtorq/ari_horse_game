import SceneKit
import UIKit

/// Soft HT SoftBlindWandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlindWandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZWBlooms(on: root)
        addDZWStems(on: root)
        addDZWLeaves(on: root)
        addDZWBees(on: root)
        addDZWDew(on: root)
        addDZWGrass(on: root)
        addDZWButterfly(on: root)
        addDZWStone(on: root)
        addDZWSoil(on: root)
        addDZWCloth(on: root)
        addDZWBase(on: root)
        addDZWShadow(on: root)
        polishSoftBlindWandMossCrestMaterials(on: root)
    }

    private static func addDZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlindWandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZWStems(on root: SCNNode) {
        if root.childNode(withName: "htDZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlindWandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlindWandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZWBees(on root: SCNNode) {
        if root.childNode(withName: "htDZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlindWandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZWDew(on root: SCNNode) {
        if root.childNode(withName: "htDZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlindWandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlindWandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlindWandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZWStone(on root: SCNNode) {
        if root.childNode(withName: "htDZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlindWandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlindWandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlindWandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZWBase(on root: SCNNode) {
        if root.childNode(withName: "htDZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlindWandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlindWandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlindWandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
