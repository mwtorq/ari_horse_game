import SceneKit
import UIKit

/// Soft HT SoftAsterLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsterLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addAslBlooms(on: root)
        addAslStems(on: root)
        addAslLeaves(on: root)
        addAslBees(on: root)
        addAslDew(on: root)
        addAslGrass(on: root)
        addAslButterfly(on: root)
        addAslStone(on: root)
        addAslSoil(on: root)
        addAslCloth(on: root)
        addAslBase(on: root)
        addAslShadow(on: root)
        polishSoftAsterLeafMaterials(on: root)
    }

    private static func addAslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsterLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAslStems(on root: SCNNode) {
        if root.childNode(withName: "htAslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsterLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsterLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAslBees(on root: SCNNode) {
        if root.childNode(withName: "htAslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsterLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAslDew(on root: SCNNode) {
        if root.childNode(withName: "htAslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsterLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAslGrass(on root: SCNNode) {
        if root.childNode(withName: "htAslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsterLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsterLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAslStone(on root: SCNNode) {
        if root.childNode(withName: "htAslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsterLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAslSoil(on root: SCNNode) {
        if root.childNode(withName: "htAslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAslCloth(on root: SCNNode) {
        if root.childNode(withName: "htAslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAslBase(on root: SCNNode) {
        if root.childNode(withName: "htAslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAslShadow(on root: SCNNode) {
        if root.childNode(withName: "htAslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAslShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsterLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
