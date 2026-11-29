import SceneKit
import UIKit

/// Soft HT SoftGirthClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWBBlooms(on: root)
        addHWBStems(on: root)
        addHWBLeaves(on: root)
        addHWBBees(on: root)
        addHWBDew(on: root)
        addHWBGrass(on: root)
        addHWBButterfly(on: root)
        addHWBStone(on: root)
        addHWBSoil(on: root)
        addHWBCloth(on: root)
        addHWBBase(on: root)
        addHWBShadow(on: root)
        polishSoftGirthClockMossCrestMaterials(on: root)
    }

    private static func addHWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWBStems(on root: SCNNode) {
        if root.childNode(withName: "htHWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWBBees(on root: SCNNode) {
        if root.childNode(withName: "htHWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWBDew(on root: SCNNode) {
        if root.childNode(withName: "htHWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWBStone(on root: SCNNode) {
        if root.childNode(withName: "htHWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWBBase(on root: SCNNode) {
        if root.childNode(withName: "htHWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
