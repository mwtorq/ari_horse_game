import SceneKit
import UIKit

/// Soft HT SoftEpsomiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEpsomiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQgyBlooms(on: root)
        addQgyStems(on: root)
        addQgyLeaves(on: root)
        addQgyBees(on: root)
        addQgyDew(on: root)
        addQgyGrass(on: root)
        addQgyButterfly(on: root)
        addQgyStone(on: root)
        addQgySoil(on: root)
        addQgyCloth(on: root)
        addQgyBase(on: root)
        addQgyShadow(on: root)
        polishSoftEpsomiteMossCrestMaterials(on: root)
    }

    private static func addQgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEpsomiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQgyStems(on root: SCNNode) {
        if root.childNode(withName: "htQgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEpsomiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEpsomiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQgyBees(on root: SCNNode) {
        if root.childNode(withName: "htQgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEpsomiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQgyDew(on root: SCNNode) {
        if root.childNode(withName: "htQgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEpsomiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htQgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEpsomiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEpsomiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQgyStone(on root: SCNNode) {
        if root.childNode(withName: "htQgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEpsomiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQgySoil(on root: SCNNode) {
        if root.childNode(withName: "htQgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEpsomiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htQgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEpsomiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQgyBase(on root: SCNNode) {
        if root.childNode(withName: "htQgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEpsomiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htQgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQgyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEpsomiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEpsomiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
