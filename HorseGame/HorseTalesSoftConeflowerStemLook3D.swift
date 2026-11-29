import SceneKit
import UIKit

/// Soft HT SoftConeflowerStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeflowerStemLook3D {

    static func applyAll(on root: SCNNode) {
        addCnxBlooms(on: root)
        addCnxStems(on: root)
        addCnxLeaves(on: root)
        addCnxBees(on: root)
        addCnxDew(on: root)
        addCnxGrass(on: root)
        addCnxButterfly(on: root)
        addCnxStone(on: root)
        addCnxSoil(on: root)
        addCnxCloth(on: root)
        addCnxBase(on: root)
        addCnxShadow(on: root)
        polishSoftConeflowerStemMaterials(on: root)
    }

    private static func addCnxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeflowerStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnxStems(on root: SCNNode) {
        if root.childNode(withName: "htCnxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeflowerStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeflowerStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnxBees(on root: SCNNode) {
        if root.childNode(withName: "htCnxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeflowerStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnxDew(on root: SCNNode) {
        if root.childNode(withName: "htCnxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeflowerStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeflowerStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeflowerStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnxStone(on root: SCNNode) {
        if root.childNode(withName: "htCnxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeflowerStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnxBase(on root: SCNNode) {
        if root.childNode(withName: "htCnxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeflowerStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
