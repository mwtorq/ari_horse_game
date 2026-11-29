import SceneKit
import UIKit

/// Soft HT SoftJockeySaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJockeySaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKLBlooms(on: root)
        addGKLStems(on: root)
        addGKLLeaves(on: root)
        addGKLBees(on: root)
        addGKLDew(on: root)
        addGKLGrass(on: root)
        addGKLButterfly(on: root)
        addGKLStone(on: root)
        addGKLSoil(on: root)
        addGKLCloth(on: root)
        addGKLBase(on: root)
        addGKLShadow(on: root)
        polishSoftJockeySaddleMossCrestMaterials(on: root)
    }

    private static func addGKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJockeySaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKLStems(on root: SCNNode) {
        if root.childNode(withName: "htGKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJockeySaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJockeySaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKLBees(on root: SCNNode) {
        if root.childNode(withName: "htGKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJockeySaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKLDew(on root: SCNNode) {
        if root.childNode(withName: "htGKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJockeySaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJockeySaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJockeySaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKLStone(on root: SCNNode) {
        if root.childNode(withName: "htGKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJockeySaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeySaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeySaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKLBase(on root: SCNNode) {
        if root.childNode(withName: "htGKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeySaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeySaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJockeySaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
