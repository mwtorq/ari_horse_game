import SceneKit
import UIKit

/// Soft HT SoftBonesetStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetStemLook3D {

    static func applyAll(on root: SCNNode) {
        addBssBlooms(on: root)
        addBssStems(on: root)
        addBssLeaves(on: root)
        addBssBees(on: root)
        addBssDew(on: root)
        addBssGrass(on: root)
        addBssButterfly(on: root)
        addBssStone(on: root)
        addBssSoil(on: root)
        addBssCloth(on: root)
        addBssBase(on: root)
        addBssShadow(on: root)
        polishSoftBonesetStemMaterials(on: root)
    }

    private static func addBssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBssStems(on root: SCNNode) {
        if root.childNode(withName: "htBssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBssBees(on root: SCNNode) {
        if root.childNode(withName: "htBssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBssDew(on root: SCNNode) {
        if root.childNode(withName: "htBssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBssGrass(on root: SCNNode) {
        if root.childNode(withName: "htBssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBssStone(on root: SCNNode) {
        if root.childNode(withName: "htBssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBssSoil(on root: SCNNode) {
        if root.childNode(withName: "htBssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBssCloth(on root: SCNNode) {
        if root.childNode(withName: "htBssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBssBase(on root: SCNNode) {
        if root.childNode(withName: "htBssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBssShadow(on root: SCNNode) {
        if root.childNode(withName: "htBssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBssShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBonesetStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
