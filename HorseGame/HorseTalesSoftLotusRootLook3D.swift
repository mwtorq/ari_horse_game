import SceneKit
import UIKit

/// Soft HT SoftLotusRoot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLotusRootLook3D {

    static func applyAll(on root: SCNNode) {
        addLtrBlooms(on: root)
        addLtrStems(on: root)
        addLtrLeaves(on: root)
        addLtrBees(on: root)
        addLtrDew(on: root)
        addLtrGrass(on: root)
        addLtrButterfly(on: root)
        addLtrStone(on: root)
        addLtrSoil(on: root)
        addLtrCloth(on: root)
        addLtrBase(on: root)
        addLtrShadow(on: root)
        polishSoftLotusRootMaterials(on: root)
    }

    private static func addLtrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLtrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLotusRootBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtrStems(on root: SCNNode) {
        if root.childNode(withName: "htLtrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLotusRootStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLtrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLotusRootLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLtrBees(on root: SCNNode) {
        if root.childNode(withName: "htLtrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLotusRootBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtrDew(on root: SCNNode) {
        if root.childNode(withName: "htLtrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLotusRootDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLtrGrass(on root: SCNNode) {
        if root.childNode(withName: "htLtrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLotusRootGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLtrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLtrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLotusRootButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtrStone(on root: SCNNode) {
        if root.childNode(withName: "htLtrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLotusRootStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtrSoil(on root: SCNNode) {
        if root.childNode(withName: "htLtrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLotusRootSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtrCloth(on root: SCNNode) {
        if root.childNode(withName: "htLtrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLotusRootCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtrBase(on root: SCNNode) {
        if root.childNode(withName: "htLtrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLotusRootBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtrShadow(on root: SCNNode) {
        if root.childNode(withName: "htLtrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLotusRootShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLotusRootMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
