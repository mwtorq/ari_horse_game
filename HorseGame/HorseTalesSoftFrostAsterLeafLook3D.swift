import SceneKit
import UIKit

/// Soft HT SoftFrostAsterLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostAsterLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addFafBlooms(on: root)
        addFafStems(on: root)
        addFafLeaves(on: root)
        addFafBees(on: root)
        addFafDew(on: root)
        addFafGrass(on: root)
        addFafButterfly(on: root)
        addFafStone(on: root)
        addFafSoil(on: root)
        addFafCloth(on: root)
        addFafBase(on: root)
        addFafShadow(on: root)
        polishSoftFrostAsterLeafMaterials(on: root)
    }

    private static func addFafBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFafBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostAsterLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFafStems(on root: SCNNode) {
        if root.childNode(withName: "htFafStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostAsterLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFafLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFafLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostAsterLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFafBees(on root: SCNNode) {
        if root.childNode(withName: "htFafBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostAsterLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFafDew(on root: SCNNode) {
        if root.childNode(withName: "htFafDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostAsterLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFafGrass(on root: SCNNode) {
        if root.childNode(withName: "htFafGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostAsterLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFafButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFafButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostAsterLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFafStone(on root: SCNNode) {
        if root.childNode(withName: "htFafStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostAsterLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFafSoil(on root: SCNNode) {
        if root.childNode(withName: "htFafSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFafCloth(on root: SCNNode) {
        if root.childNode(withName: "htFafCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFafBase(on root: SCNNode) {
        if root.childNode(withName: "htFafBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFafShadow(on root: SCNNode) {
        if root.childNode(withName: "htFafShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFafShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostAsterLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
