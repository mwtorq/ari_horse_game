import SceneKit
import UIKit

/// Soft HT SoftLobeliaStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLobeliaStemLook3D {

    static func applyAll(on root: SCNNode) {
        addLbsBlooms(on: root)
        addLbsStems(on: root)
        addLbsLeaves(on: root)
        addLbsBees(on: root)
        addLbsDew(on: root)
        addLbsGrass(on: root)
        addLbsButterfly(on: root)
        addLbsStone(on: root)
        addLbsSoil(on: root)
        addLbsCloth(on: root)
        addLbsBase(on: root)
        addLbsShadow(on: root)
        polishSoftLobeliaStemMaterials(on: root)
    }

    private static func addLbsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLobeliaStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbsStems(on root: SCNNode) {
        if root.childNode(withName: "htLbsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLobeliaStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLobeliaStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbsBees(on root: SCNNode) {
        if root.childNode(withName: "htLbsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLobeliaStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbsDew(on root: SCNNode) {
        if root.childNode(withName: "htLbsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLobeliaStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbsGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLobeliaStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLobeliaStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbsStone(on root: SCNNode) {
        if root.childNode(withName: "htLbsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLobeliaStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbsSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbsCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbsBase(on root: SCNNode) {
        if root.childNode(withName: "htLbsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbsShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLobeliaStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
