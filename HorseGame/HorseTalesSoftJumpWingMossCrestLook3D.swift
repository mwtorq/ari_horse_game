import SceneKit
import UIKit

/// Soft HT SoftJumpWingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpWingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATBBlooms(on: root)
        addATBStems(on: root)
        addATBLeaves(on: root)
        addATBBees(on: root)
        addATBDew(on: root)
        addATBGrass(on: root)
        addATBButterfly(on: root)
        addATBStone(on: root)
        addATBSoil(on: root)
        addATBCloth(on: root)
        addATBBase(on: root)
        addATBShadow(on: root)
        polishSoftJumpWingMossCrestMaterials(on: root)
    }

    private static func addATBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpWingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATBStems(on root: SCNNode) {
        if root.childNode(withName: "htATBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpWingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpWingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATBBees(on root: SCNNode) {
        if root.childNode(withName: "htATBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpWingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATBDew(on root: SCNNode) {
        if root.childNode(withName: "htATBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpWingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATBGrass(on root: SCNNode) {
        if root.childNode(withName: "htATBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpWingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpWingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATBStone(on root: SCNNode) {
        if root.childNode(withName: "htATBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpWingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATBSoil(on root: SCNNode) {
        if root.childNode(withName: "htATBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATBCloth(on root: SCNNode) {
        if root.childNode(withName: "htATBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATBBase(on root: SCNNode) {
        if root.childNode(withName: "htATBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATBShadow(on root: SCNNode) {
        if root.childNode(withName: "htATBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpWingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
