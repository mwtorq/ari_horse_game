import SceneKit
import UIKit

/// Soft HT SoftDill accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDillLook3D {

    static func applyAll(on root: SCNNode) {
        addSdiBlooms(on: root)
        addSdiStems(on: root)
        addSdiLeaves(on: root)
        addSdiBees(on: root)
        addSdiDew(on: root)
        addSdiGrass(on: root)
        addSdiButterfly(on: root)
        addSdiStone(on: root)
        addSdiSoil(on: root)
        addSdiCloth(on: root)
        addSdiBase(on: root)
        addSdiShadow(on: root)
        polishSoftDillMaterials(on: root)
    }

    private static func addSdiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDillBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdiStems(on root: SCNNode) {
        if root.childNode(withName: "htSdiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDillStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDillLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdiBees(on root: SCNNode) {
        if root.childNode(withName: "htSdiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDillBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdiDew(on root: SCNNode) {
        if root.childNode(withName: "htSdiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDillDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDillGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDillButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdiStone(on root: SCNNode) {
        if root.childNode(withName: "htSdiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDillStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdiBase(on root: SCNNode) {
        if root.childNode(withName: "htSdiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDillShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDillMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
