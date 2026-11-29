import SceneKit
import UIKit

/// Soft HT SoftAnimalintexForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnimalintexForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBBBlooms(on: root)
        addFBBStems(on: root)
        addFBBLeaves(on: root)
        addFBBBees(on: root)
        addFBBDew(on: root)
        addFBBGrass(on: root)
        addFBBButterfly(on: root)
        addFBBStone(on: root)
        addFBBSoil(on: root)
        addFBBCloth(on: root)
        addFBBBase(on: root)
        addFBBShadow(on: root)
        polishSoftAnimalintexForgeMossCrestMaterials(on: root)
    }

    private static func addFBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnimalintexForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBBStems(on root: SCNNode) {
        if root.childNode(withName: "htFBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnimalintexForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnimalintexForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBBBees(on root: SCNNode) {
        if root.childNode(withName: "htFBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnimalintexForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBBDew(on root: SCNNode) {
        if root.childNode(withName: "htFBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnimalintexForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnimalintexForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnimalintexForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBBStone(on root: SCNNode) {
        if root.childNode(withName: "htFBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnimalintexForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnimalintexForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnimalintexForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBBBase(on root: SCNNode) {
        if root.childNode(withName: "htFBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnimalintexForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnimalintexForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnimalintexForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
