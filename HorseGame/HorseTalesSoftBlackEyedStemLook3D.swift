import SceneKit
import UIKit

/// Soft HT SoftBlackEyedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackEyedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addBysBlooms(on: root)
        addBysStems(on: root)
        addBysLeaves(on: root)
        addBysBees(on: root)
        addBysDew(on: root)
        addBysGrass(on: root)
        addBysButterfly(on: root)
        addBysStone(on: root)
        addBysSoil(on: root)
        addBysCloth(on: root)
        addBysBase(on: root)
        addBysShadow(on: root)
        polishSoftBlackEyedStemMaterials(on: root)
    }

    private static func addBysBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBysBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackEyedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBysStems(on root: SCNNode) {
        if root.childNode(withName: "htBysStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackEyedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBysLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBysLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackEyedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBysBees(on root: SCNNode) {
        if root.childNode(withName: "htBysBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackEyedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBysDew(on root: SCNNode) {
        if root.childNode(withName: "htBysDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackEyedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBysGrass(on root: SCNNode) {
        if root.childNode(withName: "htBysGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackEyedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBysButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBysButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackEyedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBysStone(on root: SCNNode) {
        if root.childNode(withName: "htBysStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackEyedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBysSoil(on root: SCNNode) {
        if root.childNode(withName: "htBysSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBysCloth(on root: SCNNode) {
        if root.childNode(withName: "htBysCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBysBase(on root: SCNNode) {
        if root.childNode(withName: "htBysBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBysShadow(on root: SCNNode) {
        if root.childNode(withName: "htBysShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBysShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackEyedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
