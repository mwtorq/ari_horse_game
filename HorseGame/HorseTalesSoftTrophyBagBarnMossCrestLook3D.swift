import SceneKit
import UIKit

/// Soft HT SoftTrophyBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPBBlooms(on: root)
        addIPBStems(on: root)
        addIPBLeaves(on: root)
        addIPBBees(on: root)
        addIPBDew(on: root)
        addIPBGrass(on: root)
        addIPBButterfly(on: root)
        addIPBStone(on: root)
        addIPBSoil(on: root)
        addIPBCloth(on: root)
        addIPBBase(on: root)
        addIPBShadow(on: root)
        polishSoftTrophyBagBarnMossCrestMaterials(on: root)
    }

    private static func addIPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPBStems(on root: SCNNode) {
        if root.childNode(withName: "htIPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPBBees(on root: SCNNode) {
        if root.childNode(withName: "htIPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPBDew(on root: SCNNode) {
        if root.childNode(withName: "htIPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPBStone(on root: SCNNode) {
        if root.childNode(withName: "htIPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPBBase(on root: SCNNode) {
        if root.childNode(withName: "htIPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
