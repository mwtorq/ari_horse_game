import SceneKit
import UIKit

/// Soft HT SoftHeathAsterLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeathAsterLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addHafBlooms(on: root)
        addHafStems(on: root)
        addHafLeaves(on: root)
        addHafBees(on: root)
        addHafDew(on: root)
        addHafGrass(on: root)
        addHafButterfly(on: root)
        addHafStone(on: root)
        addHafSoil(on: root)
        addHafCloth(on: root)
        addHafBase(on: root)
        addHafShadow(on: root)
        polishSoftHeathAsterLeafMaterials(on: root)
    }

    private static func addHafBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHafBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeathAsterLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHafStems(on root: SCNNode) {
        if root.childNode(withName: "htHafStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeathAsterLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHafLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHafLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeathAsterLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHafBees(on root: SCNNode) {
        if root.childNode(withName: "htHafBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeathAsterLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHafDew(on root: SCNNode) {
        if root.childNode(withName: "htHafDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeathAsterLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHafGrass(on root: SCNNode) {
        if root.childNode(withName: "htHafGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeathAsterLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHafButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHafButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeathAsterLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHafStone(on root: SCNNode) {
        if root.childNode(withName: "htHafStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeathAsterLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHafSoil(on root: SCNNode) {
        if root.childNode(withName: "htHafSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHafCloth(on root: SCNNode) {
        if root.childNode(withName: "htHafCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHafBase(on root: SCNNode) {
        if root.childNode(withName: "htHafBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHafShadow(on root: SCNNode) {
        if root.childNode(withName: "htHafShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHafShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeathAsterLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
