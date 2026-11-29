import SceneKit
import UIKit

/// Soft HT SoftCenterPunchFineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCenterPunchFineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFBBlooms(on: root)
        addEFBStems(on: root)
        addEFBLeaves(on: root)
        addEFBBees(on: root)
        addEFBDew(on: root)
        addEFBGrass(on: root)
        addEFBButterfly(on: root)
        addEFBStone(on: root)
        addEFBSoil(on: root)
        addEFBCloth(on: root)
        addEFBBase(on: root)
        addEFBShadow(on: root)
        polishSoftCenterPunchFineMossCrestMaterials(on: root)
    }

    private static func addEFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCenterPunchFineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFBStems(on root: SCNNode) {
        if root.childNode(withName: "htEFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCenterPunchFineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCenterPunchFineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFBBees(on root: SCNNode) {
        if root.childNode(withName: "htEFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCenterPunchFineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFBDew(on root: SCNNode) {
        if root.childNode(withName: "htEFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCenterPunchFineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCenterPunchFineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCenterPunchFineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFBStone(on root: SCNNode) {
        if root.childNode(withName: "htEFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCenterPunchFineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterPunchFineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterPunchFineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFBBase(on root: SCNNode) {
        if root.childNode(withName: "htEFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterPunchFineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterPunchFineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCenterPunchFineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
