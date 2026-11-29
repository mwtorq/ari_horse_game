import SceneKit
import UIKit

/// Soft HT SoftViolaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViolaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAteBlooms(on: root)
        addAteStems(on: root)
        addAteLeaves(on: root)
        addAteBees(on: root)
        addAteDew(on: root)
        addAteGrass(on: root)
        addAteButterfly(on: root)
        addAteStone(on: root)
        addAteSoil(on: root)
        addAteCloth(on: root)
        addAteBase(on: root)
        addAteShadow(on: root)
        polishSoftViolaMossCrestMaterials(on: root)
    }

    private static func addAteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softViolaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAteStems(on root: SCNNode) {
        if root.childNode(withName: "htAteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softViolaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softViolaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAteBees(on root: SCNNode) {
        if root.childNode(withName: "htAteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softViolaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAteDew(on root: SCNNode) {
        if root.childNode(withName: "htAteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softViolaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAteGrass(on root: SCNNode) {
        if root.childNode(withName: "htAteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softViolaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softViolaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAteStone(on root: SCNNode) {
        if root.childNode(withName: "htAteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softViolaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAteSoil(on root: SCNNode) {
        if root.childNode(withName: "htAteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViolaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAteCloth(on root: SCNNode) {
        if root.childNode(withName: "htAteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViolaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAteBase(on root: SCNNode) {
        if root.childNode(withName: "htAteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViolaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAteShadow(on root: SCNNode) {
        if root.childNode(withName: "htAteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAteShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViolaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViolaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
