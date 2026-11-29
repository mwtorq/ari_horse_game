import SceneKit
import UIKit

/// Soft HT SoftFalseIndigoStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFalseIndigoStemLook3D {

    static func applyAll(on root: SCNNode) {
        addFasBlooms(on: root)
        addFasStems(on: root)
        addFasLeaves(on: root)
        addFasBees(on: root)
        addFasDew(on: root)
        addFasGrass(on: root)
        addFasButterfly(on: root)
        addFasStone(on: root)
        addFasSoil(on: root)
        addFasCloth(on: root)
        addFasBase(on: root)
        addFasShadow(on: root)
        polishSoftFalseIndigoStemMaterials(on: root)
    }

    private static func addFasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFalseIndigoStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFasStems(on root: SCNNode) {
        if root.childNode(withName: "htFasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFalseIndigoStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFalseIndigoStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFasBees(on root: SCNNode) {
        if root.childNode(withName: "htFasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFalseIndigoStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFasDew(on root: SCNNode) {
        if root.childNode(withName: "htFasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFalseIndigoStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFasGrass(on root: SCNNode) {
        if root.childNode(withName: "htFasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFalseIndigoStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFalseIndigoStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFasStone(on root: SCNNode) {
        if root.childNode(withName: "htFasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFalseIndigoStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFasSoil(on root: SCNNode) {
        if root.childNode(withName: "htFasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFasCloth(on root: SCNNode) {
        if root.childNode(withName: "htFasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFasBase(on root: SCNNode) {
        if root.childNode(withName: "htFasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFasShadow(on root: SCNNode) {
        if root.childNode(withName: "htFasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFasShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFalseIndigoStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
