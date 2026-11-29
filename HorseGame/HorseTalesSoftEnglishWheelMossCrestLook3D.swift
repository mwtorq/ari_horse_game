import SceneKit
import UIKit

/// Soft HT SoftEnglishWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnglishWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUBBlooms(on: root)
        addEUBStems(on: root)
        addEUBLeaves(on: root)
        addEUBBees(on: root)
        addEUBDew(on: root)
        addEUBGrass(on: root)
        addEUBButterfly(on: root)
        addEUBStone(on: root)
        addEUBSoil(on: root)
        addEUBCloth(on: root)
        addEUBBase(on: root)
        addEUBShadow(on: root)
        polishSoftEnglishWheelMossCrestMaterials(on: root)
    }

    private static func addEUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnglishWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUBStems(on root: SCNNode) {
        if root.childNode(withName: "htEUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnglishWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnglishWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUBBees(on root: SCNNode) {
        if root.childNode(withName: "htEUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnglishWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUBDew(on root: SCNNode) {
        if root.childNode(withName: "htEUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnglishWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnglishWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnglishWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUBStone(on root: SCNNode) {
        if root.childNode(withName: "htEUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnglishWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnglishWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnglishWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUBBase(on root: SCNNode) {
        if root.childNode(withName: "htEUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnglishWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEnglishWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnglishWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
