import SceneKit
import UIKit

/// Soft HT SoftCatnipStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatnipStemLook3D {

    static func applyAll(on root: SCNNode) {
        addCnsBlooms(on: root)
        addCnsStems(on: root)
        addCnsLeaves(on: root)
        addCnsBees(on: root)
        addCnsDew(on: root)
        addCnsGrass(on: root)
        addCnsButterfly(on: root)
        addCnsStone(on: root)
        addCnsSoil(on: root)
        addCnsCloth(on: root)
        addCnsBase(on: root)
        addCnsShadow(on: root)
        polishSoftCatnipStemMaterials(on: root)
    }

    private static func addCnsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatnipStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnsStems(on root: SCNNode) {
        if root.childNode(withName: "htCnsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatnipStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatnipStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnsBees(on root: SCNNode) {
        if root.childNode(withName: "htCnsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatnipStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnsDew(on root: SCNNode) {
        if root.childNode(withName: "htCnsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatnipStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatnipStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatnipStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnsStone(on root: SCNNode) {
        if root.childNode(withName: "htCnsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatnipStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnsBase(on root: SCNNode) {
        if root.childNode(withName: "htCnsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatnipStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
