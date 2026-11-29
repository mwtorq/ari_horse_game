import SceneKit
import UIKit

/// Soft HT SoftHouseFinchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHouseFinchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHQBlooms(on: root)
        addBHQStems(on: root)
        addBHQLeaves(on: root)
        addBHQBees(on: root)
        addBHQDew(on: root)
        addBHQGrass(on: root)
        addBHQButterfly(on: root)
        addBHQStone(on: root)
        addBHQSoil(on: root)
        addBHQCloth(on: root)
        addBHQBase(on: root)
        addBHQShadow(on: root)
        polishSoftHouseFinchMossCrestMaterials(on: root)
    }

    private static func addBHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHouseFinchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHQStems(on root: SCNNode) {
        if root.childNode(withName: "htBHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHouseFinchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHouseFinchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHQBees(on root: SCNNode) {
        if root.childNode(withName: "htBHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHouseFinchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHQDew(on root: SCNNode) {
        if root.childNode(withName: "htBHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHouseFinchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHouseFinchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHouseFinchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHQStone(on root: SCNNode) {
        if root.childNode(withName: "htBHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHouseFinchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHouseFinchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHouseFinchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHQBase(on root: SCNNode) {
        if root.childNode(withName: "htBHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHouseFinchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHouseFinchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHouseFinchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
