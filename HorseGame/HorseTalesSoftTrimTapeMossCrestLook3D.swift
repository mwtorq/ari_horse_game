import SceneKit
import UIKit

/// Soft HT SoftTrimTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrimTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESBBlooms(on: root)
        addESBStems(on: root)
        addESBLeaves(on: root)
        addESBBees(on: root)
        addESBDew(on: root)
        addESBGrass(on: root)
        addESBButterfly(on: root)
        addESBStone(on: root)
        addESBSoil(on: root)
        addESBCloth(on: root)
        addESBBase(on: root)
        addESBShadow(on: root)
        polishSoftTrimTapeMossCrestMaterials(on: root)
    }

    private static func addESBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrimTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESBStems(on root: SCNNode) {
        if root.childNode(withName: "htESBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrimTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrimTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESBBees(on root: SCNNode) {
        if root.childNode(withName: "htESBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrimTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESBDew(on root: SCNNode) {
        if root.childNode(withName: "htESBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrimTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESBGrass(on root: SCNNode) {
        if root.childNode(withName: "htESBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrimTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrimTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESBStone(on root: SCNNode) {
        if root.childNode(withName: "htESBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrimTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESBSoil(on root: SCNNode) {
        if root.childNode(withName: "htESBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrimTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESBCloth(on root: SCNNode) {
        if root.childNode(withName: "htESBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrimTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESBBase(on root: SCNNode) {
        if root.childNode(withName: "htESBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrimTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESBShadow(on root: SCNNode) {
        if root.childNode(withName: "htESBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrimTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrimTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
