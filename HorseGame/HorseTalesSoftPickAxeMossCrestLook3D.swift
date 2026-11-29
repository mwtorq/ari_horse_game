import SceneKit
import UIKit

/// Soft HT SoftPickAxeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPickAxeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKWBlooms(on: root)
        addDKWStems(on: root)
        addDKWLeaves(on: root)
        addDKWBees(on: root)
        addDKWDew(on: root)
        addDKWGrass(on: root)
        addDKWButterfly(on: root)
        addDKWStone(on: root)
        addDKWSoil(on: root)
        addDKWCloth(on: root)
        addDKWBase(on: root)
        addDKWShadow(on: root)
        polishSoftPickAxeMossCrestMaterials(on: root)
    }

    private static func addDKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPickAxeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKWStems(on root: SCNNode) {
        if root.childNode(withName: "htDKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPickAxeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPickAxeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKWBees(on root: SCNNode) {
        if root.childNode(withName: "htDKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPickAxeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKWDew(on root: SCNNode) {
        if root.childNode(withName: "htDKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPickAxeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPickAxeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPickAxeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKWStone(on root: SCNNode) {
        if root.childNode(withName: "htDKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPickAxeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPickAxeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPickAxeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKWBase(on root: SCNNode) {
        if root.childNode(withName: "htDKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPickAxeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPickAxeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPickAxeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
