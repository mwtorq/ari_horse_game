import SceneKit
import UIKit

/// Soft HT SoftCommonMilkweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommonMilkweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCmkBlooms(on: root)
        addCmkStems(on: root)
        addCmkLeaves(on: root)
        addCmkBees(on: root)
        addCmkDew(on: root)
        addCmkGrass(on: root)
        addCmkButterfly(on: root)
        addCmkStone(on: root)
        addCmkSoil(on: root)
        addCmkCloth(on: root)
        addCmkBase(on: root)
        addCmkShadow(on: root)
        polishSoftCommonMilkweedLeafMaterials(on: root)
    }

    private static func addCmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommonMilkweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmkStems(on root: SCNNode) {
        if root.childNode(withName: "htCmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommonMilkweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommonMilkweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmkBees(on root: SCNNode) {
        if root.childNode(withName: "htCmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommonMilkweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmkDew(on root: SCNNode) {
        if root.childNode(withName: "htCmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommonMilkweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommonMilkweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommonMilkweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmkStone(on root: SCNNode) {
        if root.childNode(withName: "htCmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommonMilkweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmkBase(on root: SCNNode) {
        if root.childNode(withName: "htCmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonMilkweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommonMilkweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
