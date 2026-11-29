import SceneKit
import UIKit

/// Soft HT SoftSwampMilkweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwampMilkweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSwdBlooms(on: root)
        addSwdStems(on: root)
        addSwdLeaves(on: root)
        addSwdBees(on: root)
        addSwdDew(on: root)
        addSwdGrass(on: root)
        addSwdButterfly(on: root)
        addSwdStone(on: root)
        addSwdSoil(on: root)
        addSwdCloth(on: root)
        addSwdBase(on: root)
        addSwdShadow(on: root)
        polishSoftSwampMilkweedLeafMaterials(on: root)
    }

    private static func addSwdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwampMilkweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwdStems(on root: SCNNode) {
        if root.childNode(withName: "htSwdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwampMilkweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwampMilkweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwdBees(on root: SCNNode) {
        if root.childNode(withName: "htSwdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwampMilkweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwdDew(on root: SCNNode) {
        if root.childNode(withName: "htSwdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwampMilkweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwdGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwampMilkweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwampMilkweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwdStone(on root: SCNNode) {
        if root.childNode(withName: "htSwdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwampMilkweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwdSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwdCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwdBase(on root: SCNNode) {
        if root.childNode(withName: "htSwdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwdShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwdShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwampMilkweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwampMilkweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
