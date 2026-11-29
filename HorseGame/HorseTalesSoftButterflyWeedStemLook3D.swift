import SceneKit
import UIKit

/// Soft HT SoftButterflyWeedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyWeedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addBwsBlooms(on: root)
        addBwsStems(on: root)
        addBwsLeaves(on: root)
        addBwsBees(on: root)
        addBwsDew(on: root)
        addBwsGrass(on: root)
        addBwsButterfly(on: root)
        addBwsStone(on: root)
        addBwsSoil(on: root)
        addBwsCloth(on: root)
        addBwsBase(on: root)
        addBwsShadow(on: root)
        polishSoftButterflyWeedStemMaterials(on: root)
    }

    private static func addBwsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBwsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyWeedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwsStems(on root: SCNNode) {
        if root.childNode(withName: "htBwsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyWeedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBwsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyWeedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBwsBees(on root: SCNNode) {
        if root.childNode(withName: "htBwsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyWeedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwsDew(on root: SCNNode) {
        if root.childNode(withName: "htBwsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyWeedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBwsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBwsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyWeedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBwsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBwsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyWeedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwsStone(on root: SCNNode) {
        if root.childNode(withName: "htBwsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyWeedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBwsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBwsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwsBase(on root: SCNNode) {
        if root.childNode(withName: "htBwsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBwsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyWeedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyWeedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
