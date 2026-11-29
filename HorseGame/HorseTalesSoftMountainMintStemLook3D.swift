import SceneKit
import UIKit

/// Soft HT SoftMountainMintStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountainMintStemLook3D {

    static func applyAll(on root: SCNNode) {
        addMmsBlooms(on: root)
        addMmsStems(on: root)
        addMmsLeaves(on: root)
        addMmsBees(on: root)
        addMmsDew(on: root)
        addMmsGrass(on: root)
        addMmsButterfly(on: root)
        addMmsStone(on: root)
        addMmsSoil(on: root)
        addMmsCloth(on: root)
        addMmsBase(on: root)
        addMmsShadow(on: root)
        polishSoftMountainMintStemMaterials(on: root)
    }

    private static func addMmsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountainMintStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmsStems(on root: SCNNode) {
        if root.childNode(withName: "htMmsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountainMintStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountainMintStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmsBees(on root: SCNNode) {
        if root.childNode(withName: "htMmsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountainMintStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmsDew(on root: SCNNode) {
        if root.childNode(withName: "htMmsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountainMintStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmsGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountainMintStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountainMintStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmsStone(on root: SCNNode) {
        if root.childNode(withName: "htMmsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountainMintStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmsSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmsCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmsBase(on root: SCNNode) {
        if root.childNode(withName: "htMmsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmsShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountainMintStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
