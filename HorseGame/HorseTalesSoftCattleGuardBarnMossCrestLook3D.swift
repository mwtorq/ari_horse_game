import SceneKit
import UIKit

/// Soft HT SoftCattleGuardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCattleGuardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWZBlooms(on: root)
        addFWZStems(on: root)
        addFWZLeaves(on: root)
        addFWZBees(on: root)
        addFWZDew(on: root)
        addFWZGrass(on: root)
        addFWZButterfly(on: root)
        addFWZStone(on: root)
        addFWZSoil(on: root)
        addFWZCloth(on: root)
        addFWZBase(on: root)
        addFWZShadow(on: root)
        polishSoftCattleGuardBarnMossCrestMaterials(on: root)
    }

    private static func addFWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCattleGuardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWZStems(on root: SCNNode) {
        if root.childNode(withName: "htFWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCattleGuardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCattleGuardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWZBees(on root: SCNNode) {
        if root.childNode(withName: "htFWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCattleGuardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWZDew(on root: SCNNode) {
        if root.childNode(withName: "htFWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCattleGuardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCattleGuardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCattleGuardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWZStone(on root: SCNNode) {
        if root.childNode(withName: "htFWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCattleGuardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGuardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGuardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWZBase(on root: SCNNode) {
        if root.childNode(withName: "htFWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGuardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGuardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCattleGuardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
