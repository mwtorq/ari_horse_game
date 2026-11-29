import SceneKit
import UIKit

/// Soft HT SoftHypoxylonCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHypoxylonCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAawBlooms(on: root)
        addAawStems(on: root)
        addAawLeaves(on: root)
        addAawBees(on: root)
        addAawDew(on: root)
        addAawGrass(on: root)
        addAawButterfly(on: root)
        addAawStone(on: root)
        addAawSoil(on: root)
        addAawCloth(on: root)
        addAawBase(on: root)
        addAawShadow(on: root)
        polishSoftHypoxylonCrestMaterials(on: root)
    }

    private static func addAawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHypoxylonCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAawStems(on root: SCNNode) {
        if root.childNode(withName: "htAawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHypoxylonCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHypoxylonCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAawBees(on root: SCNNode) {
        if root.childNode(withName: "htAawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHypoxylonCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAawDew(on root: SCNNode) {
        if root.childNode(withName: "htAawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHypoxylonCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAawGrass(on root: SCNNode) {
        if root.childNode(withName: "htAawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHypoxylonCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHypoxylonCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAawStone(on root: SCNNode) {
        if root.childNode(withName: "htAawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHypoxylonCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAawSoil(on root: SCNNode) {
        if root.childNode(withName: "htAawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHypoxylonCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAawCloth(on root: SCNNode) {
        if root.childNode(withName: "htAawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHypoxylonCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAawBase(on root: SCNNode) {
        if root.childNode(withName: "htAawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHypoxylonCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAawShadow(on root: SCNNode) {
        if root.childNode(withName: "htAawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAawShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHypoxylonCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHypoxylonCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
