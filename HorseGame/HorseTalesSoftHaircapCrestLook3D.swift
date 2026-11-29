import SceneKit
import UIKit

/// Soft HT SoftHaircapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHaircapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHajBlooms(on: root)
        addHajStems(on: root)
        addHajLeaves(on: root)
        addHajBees(on: root)
        addHajDew(on: root)
        addHajGrass(on: root)
        addHajButterfly(on: root)
        addHajStone(on: root)
        addHajSoil(on: root)
        addHajCloth(on: root)
        addHajBase(on: root)
        addHajShadow(on: root)
        polishSoftHaircapCrestMaterials(on: root)
    }

    private static func addHajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHaircapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHajStems(on root: SCNNode) {
        if root.childNode(withName: "htHajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHaircapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHaircapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHajBees(on root: SCNNode) {
        if root.childNode(withName: "htHajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHaircapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHajDew(on root: SCNNode) {
        if root.childNode(withName: "htHajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHaircapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHajGrass(on root: SCNNode) {
        if root.childNode(withName: "htHajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHaircapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHaircapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHajStone(on root: SCNNode) {
        if root.childNode(withName: "htHajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHaircapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHajSoil(on root: SCNNode) {
        if root.childNode(withName: "htHajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaircapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHajCloth(on root: SCNNode) {
        if root.childNode(withName: "htHajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaircapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHajBase(on root: SCNNode) {
        if root.childNode(withName: "htHajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaircapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHajShadow(on root: SCNNode) {
        if root.childNode(withName: "htHajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHajShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaircapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHaircapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
