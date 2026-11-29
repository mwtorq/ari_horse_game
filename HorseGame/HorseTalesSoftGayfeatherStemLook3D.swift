import SceneKit
import UIKit

/// Soft HT SoftGayfeatherStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGayfeatherStemLook3D {

    static func applyAll(on root: SCNNode) {
        addGfsBlooms(on: root)
        addGfsStems(on: root)
        addGfsLeaves(on: root)
        addGfsBees(on: root)
        addGfsDew(on: root)
        addGfsGrass(on: root)
        addGfsButterfly(on: root)
        addGfsStone(on: root)
        addGfsSoil(on: root)
        addGfsCloth(on: root)
        addGfsBase(on: root)
        addGfsShadow(on: root)
        polishSoftGayfeatherStemMaterials(on: root)
    }

    private static func addGfsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGfsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGayfeatherStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfsStems(on root: SCNNode) {
        if root.childNode(withName: "htGfsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGayfeatherStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGfsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGayfeatherStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGfsBees(on root: SCNNode) {
        if root.childNode(withName: "htGfsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGayfeatherStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfsDew(on root: SCNNode) {
        if root.childNode(withName: "htGfsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGayfeatherStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGfsGrass(on root: SCNNode) {
        if root.childNode(withName: "htGfsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGayfeatherStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGfsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGfsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGayfeatherStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfsStone(on root: SCNNode) {
        if root.childNode(withName: "htGfsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGayfeatherStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfsSoil(on root: SCNNode) {
        if root.childNode(withName: "htGfsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfsCloth(on root: SCNNode) {
        if root.childNode(withName: "htGfsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfsBase(on root: SCNNode) {
        if root.childNode(withName: "htGfsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfsShadow(on root: SCNNode) {
        if root.childNode(withName: "htGfsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGayfeatherStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGayfeatherStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
