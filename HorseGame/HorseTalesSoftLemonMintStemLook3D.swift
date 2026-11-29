import SceneKit
import UIKit

/// Soft HT SoftLemonMintStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonMintStemLook3D {

    static func applyAll(on root: SCNNode) {
        addLmsBlooms(on: root)
        addLmsStems(on: root)
        addLmsLeaves(on: root)
        addLmsBees(on: root)
        addLmsDew(on: root)
        addLmsGrass(on: root)
        addLmsButterfly(on: root)
        addLmsStone(on: root)
        addLmsSoil(on: root)
        addLmsCloth(on: root)
        addLmsBase(on: root)
        addLmsShadow(on: root)
        polishSoftLemonMintStemMaterials(on: root)
    }

    private static func addLmsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonMintStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmsStems(on root: SCNNode) {
        if root.childNode(withName: "htLmsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonMintStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonMintStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmsBees(on root: SCNNode) {
        if root.childNode(withName: "htLmsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonMintStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmsDew(on root: SCNNode) {
        if root.childNode(withName: "htLmsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonMintStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmsGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonMintStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonMintStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmsStone(on root: SCNNode) {
        if root.childNode(withName: "htLmsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonMintStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmsSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmsCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmsBase(on root: SCNNode) {
        if root.childNode(withName: "htLmsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmsShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonMintStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
