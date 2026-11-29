import SceneKit
import UIKit

/// Soft HT SoftNipperForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNipperForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYZBlooms(on: root)
        addEYZStems(on: root)
        addEYZLeaves(on: root)
        addEYZBees(on: root)
        addEYZDew(on: root)
        addEYZGrass(on: root)
        addEYZButterfly(on: root)
        addEYZStone(on: root)
        addEYZSoil(on: root)
        addEYZCloth(on: root)
        addEYZBase(on: root)
        addEYZShadow(on: root)
        polishSoftNipperForgeMossCrestMaterials(on: root)
    }

    private static func addEYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNipperForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYZStems(on root: SCNNode) {
        if root.childNode(withName: "htEYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNipperForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNipperForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYZBees(on root: SCNNode) {
        if root.childNode(withName: "htEYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNipperForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYZDew(on root: SCNNode) {
        if root.childNode(withName: "htEYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNipperForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNipperForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNipperForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYZStone(on root: SCNNode) {
        if root.childNode(withName: "htEYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNipperForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNipperForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNipperForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYZBase(on root: SCNNode) {
        if root.childNode(withName: "htEYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNipperForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNipperForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNipperForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
