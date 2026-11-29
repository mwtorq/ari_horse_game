import SceneKit
import UIKit

/// Soft HT SoftButterflyMilkweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyMilkweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBmwBlooms(on: root)
        addBmwStems(on: root)
        addBmwLeaves(on: root)
        addBmwBees(on: root)
        addBmwDew(on: root)
        addBmwGrass(on: root)
        addBmwButterfly(on: root)
        addBmwStone(on: root)
        addBmwSoil(on: root)
        addBmwCloth(on: root)
        addBmwBase(on: root)
        addBmwShadow(on: root)
        polishSoftButterflyMilkweedCrestMaterials(on: root)
    }

    private static func addBmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyMilkweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmwStems(on root: SCNNode) {
        if root.childNode(withName: "htBmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyMilkweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyMilkweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBmwBees(on root: SCNNode) {
        if root.childNode(withName: "htBmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyMilkweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmwDew(on root: SCNNode) {
        if root.childNode(withName: "htBmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyMilkweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyMilkweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyMilkweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmwStone(on root: SCNNode) {
        if root.childNode(withName: "htBmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyMilkweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyMilkweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyMilkweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmwBase(on root: SCNNode) {
        if root.childNode(withName: "htBmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyMilkweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyMilkweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyMilkweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
