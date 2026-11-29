import SceneKit
import UIKit

/// Soft HT SoftHerbBundleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHerbBundleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNtjBlooms(on: root)
        addNtjStems(on: root)
        addNtjLeaves(on: root)
        addNtjBees(on: root)
        addNtjDew(on: root)
        addNtjGrass(on: root)
        addNtjButterfly(on: root)
        addNtjStone(on: root)
        addNtjSoil(on: root)
        addNtjCloth(on: root)
        addNtjBase(on: root)
        addNtjShadow(on: root)
        polishSoftHerbBundleMossCrestMaterials(on: root)
    }

    private static func addNtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHerbBundleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtjStems(on root: SCNNode) {
        if root.childNode(withName: "htNtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHerbBundleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHerbBundleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtjBees(on root: SCNNode) {
        if root.childNode(withName: "htNtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHerbBundleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtjDew(on root: SCNNode) {
        if root.childNode(withName: "htNtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHerbBundleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHerbBundleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHerbBundleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtjStone(on root: SCNNode) {
        if root.childNode(withName: "htNtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHerbBundleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHerbBundleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHerbBundleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtjBase(on root: SCNNode) {
        if root.childNode(withName: "htNtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHerbBundleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHerbBundleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHerbBundleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
