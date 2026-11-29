import SceneKit
import UIKit

/// Soft HT SoftTrophyMedalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyMedalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOWBlooms(on: root)
        addIOWStems(on: root)
        addIOWLeaves(on: root)
        addIOWBees(on: root)
        addIOWDew(on: root)
        addIOWGrass(on: root)
        addIOWButterfly(on: root)
        addIOWStone(on: root)
        addIOWSoil(on: root)
        addIOWCloth(on: root)
        addIOWBase(on: root)
        addIOWShadow(on: root)
        polishSoftTrophyMedalMossCrestMaterials(on: root)
    }

    private static func addIOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyMedalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOWStems(on root: SCNNode) {
        if root.childNode(withName: "htIOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyMedalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyMedalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOWBees(on root: SCNNode) {
        if root.childNode(withName: "htIOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyMedalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOWDew(on root: SCNNode) {
        if root.childNode(withName: "htIOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyMedalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyMedalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyMedalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOWStone(on root: SCNNode) {
        if root.childNode(withName: "htIOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyMedalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyMedalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyMedalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOWBase(on root: SCNNode) {
        if root.childNode(withName: "htIOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyMedalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyMedalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyMedalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
