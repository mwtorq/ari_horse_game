import SceneKit
import UIKit

/// Soft HT SoftPasqueflowerLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasqueflowerLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPqlBlooms(on: root)
        addPqlStems(on: root)
        addPqlLeaves(on: root)
        addPqlBees(on: root)
        addPqlDew(on: root)
        addPqlGrass(on: root)
        addPqlButterfly(on: root)
        addPqlStone(on: root)
        addPqlSoil(on: root)
        addPqlCloth(on: root)
        addPqlBase(on: root)
        addPqlShadow(on: root)
        polishSoftPasqueflowerLeafMaterials(on: root)
    }

    private static func addPqlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasqueflowerLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqlStems(on root: SCNNode) {
        if root.childNode(withName: "htPqlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasqueflowerLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasqueflowerLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqlBees(on root: SCNNode) {
        if root.childNode(withName: "htPqlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasqueflowerLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqlDew(on root: SCNNode) {
        if root.childNode(withName: "htPqlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasqueflowerLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqlGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasqueflowerLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasqueflowerLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqlStone(on root: SCNNode) {
        if root.childNode(withName: "htPqlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasqueflowerLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqlSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqlCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqlBase(on root: SCNNode) {
        if root.childNode(withName: "htPqlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqlShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasqueflowerLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
