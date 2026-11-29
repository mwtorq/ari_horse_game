import SceneKit
import UIKit

/// Soft HT SoftRosinweedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosinweedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addRwsBlooms(on: root)
        addRwsStems(on: root)
        addRwsLeaves(on: root)
        addRwsBees(on: root)
        addRwsDew(on: root)
        addRwsGrass(on: root)
        addRwsButterfly(on: root)
        addRwsStone(on: root)
        addRwsSoil(on: root)
        addRwsCloth(on: root)
        addRwsBase(on: root)
        addRwsShadow(on: root)
        polishSoftRosinweedStemMaterials(on: root)
    }

    private static func addRwsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRwsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosinweedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwsStems(on root: SCNNode) {
        if root.childNode(withName: "htRwsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosinweedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRwsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosinweedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRwsBees(on root: SCNNode) {
        if root.childNode(withName: "htRwsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosinweedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwsDew(on root: SCNNode) {
        if root.childNode(withName: "htRwsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosinweedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRwsGrass(on root: SCNNode) {
        if root.childNode(withName: "htRwsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosinweedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRwsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRwsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosinweedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwsStone(on root: SCNNode) {
        if root.childNode(withName: "htRwsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosinweedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwsSoil(on root: SCNNode) {
        if root.childNode(withName: "htRwsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwsCloth(on root: SCNNode) {
        if root.childNode(withName: "htRwsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwsBase(on root: SCNNode) {
        if root.childNode(withName: "htRwsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwsShadow(on root: SCNNode) {
        if root.childNode(withName: "htRwsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosinweedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosinweedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
