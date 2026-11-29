import SceneKit
import UIKit

/// Soft HT SoftUnderwingMothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUnderwingMothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLvmBlooms(on: root)
        addLvmStems(on: root)
        addLvmLeaves(on: root)
        addLvmBees(on: root)
        addLvmDew(on: root)
        addLvmGrass(on: root)
        addLvmButterfly(on: root)
        addLvmStone(on: root)
        addLvmSoil(on: root)
        addLvmCloth(on: root)
        addLvmBase(on: root)
        addLvmShadow(on: root)
        polishSoftUnderwingMothMossCrestMaterials(on: root)
    }

    private static func addLvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softUnderwingMothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvmStems(on root: SCNNode) {
        if root.childNode(withName: "htLvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softUnderwingMothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softUnderwingMothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLvmBees(on root: SCNNode) {
        if root.childNode(withName: "htLvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softUnderwingMothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvmDew(on root: SCNNode) {
        if root.childNode(withName: "htLvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softUnderwingMothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htLvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softUnderwingMothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softUnderwingMothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvmStone(on root: SCNNode) {
        if root.childNode(withName: "htLvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softUnderwingMothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htLvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnderwingMothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htLvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnderwingMothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvmBase(on root: SCNNode) {
        if root.childNode(withName: "htLvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnderwingMothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htLvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvmShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softUnderwingMothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUnderwingMothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
