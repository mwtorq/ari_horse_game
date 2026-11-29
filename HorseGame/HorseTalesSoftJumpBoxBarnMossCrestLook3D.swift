import SceneKit
import UIKit

/// Soft HT SoftJumpBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEBBlooms(on: root)
        addHEBStems(on: root)
        addHEBLeaves(on: root)
        addHEBBees(on: root)
        addHEBDew(on: root)
        addHEBGrass(on: root)
        addHEBButterfly(on: root)
        addHEBStone(on: root)
        addHEBSoil(on: root)
        addHEBCloth(on: root)
        addHEBBase(on: root)
        addHEBShadow(on: root)
        polishSoftJumpBoxBarnMossCrestMaterials(on: root)
    }

    private static func addHEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEBStems(on root: SCNNode) {
        if root.childNode(withName: "htHEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEBBees(on root: SCNNode) {
        if root.childNode(withName: "htHEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEBDew(on root: SCNNode) {
        if root.childNode(withName: "htHEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEBStone(on root: SCNNode) {
        if root.childNode(withName: "htHEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEBBase(on root: SCNNode) {
        if root.childNode(withName: "htHEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
