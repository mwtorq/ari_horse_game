import SceneKit
import UIKit

/// Soft HT SoftEnglishSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnglishSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXLBlooms(on: root)
        addAXLStems(on: root)
        addAXLLeaves(on: root)
        addAXLBees(on: root)
        addAXLDew(on: root)
        addAXLGrass(on: root)
        addAXLButterfly(on: root)
        addAXLStone(on: root)
        addAXLSoil(on: root)
        addAXLCloth(on: root)
        addAXLBase(on: root)
        addAXLShadow(on: root)
        polishSoftEnglishSaddleMossCrestMaterials(on: root)
    }

    private static func addAXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnglishSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXLStems(on root: SCNNode) {
        if root.childNode(withName: "htAXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnglishSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnglishSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXLBees(on root: SCNNode) {
        if root.childNode(withName: "htAXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnglishSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXLDew(on root: SCNNode) {
        if root.childNode(withName: "htAXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnglishSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnglishSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnglishSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXLStone(on root: SCNNode) {
        if root.childNode(withName: "htAXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnglishSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXLBase(on root: SCNNode) {
        if root.childNode(withName: "htAXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEnglishSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnglishSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
