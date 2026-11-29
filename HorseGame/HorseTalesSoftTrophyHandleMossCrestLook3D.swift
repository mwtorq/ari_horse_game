import SceneKit
import UIKit

/// Soft HT SoftTrophyHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPWBlooms(on: root)
        addIPWStems(on: root)
        addIPWLeaves(on: root)
        addIPWBees(on: root)
        addIPWDew(on: root)
        addIPWGrass(on: root)
        addIPWButterfly(on: root)
        addIPWStone(on: root)
        addIPWSoil(on: root)
        addIPWCloth(on: root)
        addIPWBase(on: root)
        addIPWShadow(on: root)
        polishSoftTrophyHandleMossCrestMaterials(on: root)
    }

    private static func addIPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPWStems(on root: SCNNode) {
        if root.childNode(withName: "htIPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPWBees(on root: SCNNode) {
        if root.childNode(withName: "htIPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPWDew(on root: SCNNode) {
        if root.childNode(withName: "htIPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPWStone(on root: SCNNode) {
        if root.childNode(withName: "htIPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPWBase(on root: SCNNode) {
        if root.childNode(withName: "htIPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
