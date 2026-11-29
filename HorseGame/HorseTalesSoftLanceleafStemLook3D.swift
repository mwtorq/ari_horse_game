import SceneKit
import UIKit

/// Soft HT SoftLanceleafStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLanceleafStemLook3D {

    static func applyAll(on root: SCNNode) {
        addLnsBlooms(on: root)
        addLnsStems(on: root)
        addLnsLeaves(on: root)
        addLnsBees(on: root)
        addLnsDew(on: root)
        addLnsGrass(on: root)
        addLnsButterfly(on: root)
        addLnsStone(on: root)
        addLnsSoil(on: root)
        addLnsCloth(on: root)
        addLnsBase(on: root)
        addLnsShadow(on: root)
        polishSoftLanceleafStemMaterials(on: root)
    }

    private static func addLnsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLnsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLanceleafStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnsStems(on root: SCNNode) {
        if root.childNode(withName: "htLnsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLanceleafStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLnsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLanceleafStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLnsBees(on root: SCNNode) {
        if root.childNode(withName: "htLnsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLanceleafStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnsDew(on root: SCNNode) {
        if root.childNode(withName: "htLnsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLanceleafStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLnsGrass(on root: SCNNode) {
        if root.childNode(withName: "htLnsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLanceleafStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLnsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLnsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLanceleafStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnsStone(on root: SCNNode) {
        if root.childNode(withName: "htLnsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLanceleafStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnsSoil(on root: SCNNode) {
        if root.childNode(withName: "htLnsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnsCloth(on root: SCNNode) {
        if root.childNode(withName: "htLnsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnsBase(on root: SCNNode) {
        if root.childNode(withName: "htLnsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnsShadow(on root: SCNNode) {
        if root.childNode(withName: "htLnsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLanceleafStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
