import SceneKit
import UIKit

/// Soft HT SoftPincersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPincersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPibBlooms(on: root)
        addPibStems(on: root)
        addPibLeaves(on: root)
        addPibBees(on: root)
        addPibDew(on: root)
        addPibGrass(on: root)
        addPibButterfly(on: root)
        addPibStone(on: root)
        addPibSoil(on: root)
        addPibCloth(on: root)
        addPibBase(on: root)
        addPibShadow(on: root)
        polishSoftPincersMossCrestMaterials(on: root)
    }

    private static func addPibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPincersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPibStems(on root: SCNNode) {
        if root.childNode(withName: "htPibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPincersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPincersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPibBees(on root: SCNNode) {
        if root.childNode(withName: "htPibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPincersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPibDew(on root: SCNNode) {
        if root.childNode(withName: "htPibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPincersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPibGrass(on root: SCNNode) {
        if root.childNode(withName: "htPibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPincersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPincersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPibStone(on root: SCNNode) {
        if root.childNode(withName: "htPibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPincersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPibSoil(on root: SCNNode) {
        if root.childNode(withName: "htPibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPincersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPibCloth(on root: SCNNode) {
        if root.childNode(withName: "htPibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPincersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPibBase(on root: SCNNode) {
        if root.childNode(withName: "htPibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPincersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPibShadow(on root: SCNNode) {
        if root.childNode(withName: "htPibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPibShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPincersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPincersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
