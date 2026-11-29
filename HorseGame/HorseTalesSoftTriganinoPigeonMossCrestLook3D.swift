import SceneKit
import UIKit

/// Soft HT SoftTriganinoPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriganinoPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQNBlooms(on: root)
        addBQNStems(on: root)
        addBQNLeaves(on: root)
        addBQNBees(on: root)
        addBQNDew(on: root)
        addBQNGrass(on: root)
        addBQNButterfly(on: root)
        addBQNStone(on: root)
        addBQNSoil(on: root)
        addBQNCloth(on: root)
        addBQNBase(on: root)
        addBQNShadow(on: root)
        polishSoftTriganinoPigeonMossCrestMaterials(on: root)
    }

    private static func addBQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriganinoPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQNStems(on root: SCNNode) {
        if root.childNode(withName: "htBQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriganinoPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriganinoPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQNBees(on root: SCNNode) {
        if root.childNode(withName: "htBQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriganinoPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQNDew(on root: SCNNode) {
        if root.childNode(withName: "htBQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriganinoPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriganinoPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriganinoPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQNStone(on root: SCNNode) {
        if root.childNode(withName: "htBQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriganinoPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriganinoPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriganinoPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQNBase(on root: SCNNode) {
        if root.childNode(withName: "htBQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriganinoPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriganinoPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriganinoPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
