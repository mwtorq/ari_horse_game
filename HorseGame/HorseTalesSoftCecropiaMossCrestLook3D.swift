import SceneKit
import UIKit

/// Soft HT SoftCecropiaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCecropiaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFvmBlooms(on: root)
        addFvmStems(on: root)
        addFvmLeaves(on: root)
        addFvmBees(on: root)
        addFvmDew(on: root)
        addFvmGrass(on: root)
        addFvmButterfly(on: root)
        addFvmStone(on: root)
        addFvmSoil(on: root)
        addFvmCloth(on: root)
        addFvmBase(on: root)
        addFvmShadow(on: root)
        polishSoftCecropiaMossCrestMaterials(on: root)
    }

    private static func addFvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCecropiaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFvmStems(on root: SCNNode) {
        if root.childNode(withName: "htFvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCecropiaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCecropiaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFvmBees(on root: SCNNode) {
        if root.childNode(withName: "htFvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCecropiaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFvmDew(on root: SCNNode) {
        if root.childNode(withName: "htFvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCecropiaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htFvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCecropiaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCecropiaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFvmStone(on root: SCNNode) {
        if root.childNode(withName: "htFvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCecropiaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htFvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCecropiaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htFvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCecropiaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFvmBase(on root: SCNNode) {
        if root.childNode(withName: "htFvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCecropiaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htFvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCecropiaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCecropiaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
