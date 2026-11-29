import SceneKit
import UIKit

/// Soft HT SoftLavenderBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLavenderBushLook3D {

    static func applyAll(on root: SCNNode) {
        addSlbBlooms(on: root)
        addSlbStems(on: root)
        addSlbLeaves(on: root)
        addSlbBees(on: root)
        addSlbDew(on: root)
        addSlbGrass(on: root)
        addSlbButterfly(on: root)
        addSlbStone(on: root)
        addSlbSoil(on: root)
        addSlbCloth(on: root)
        addSlbBase(on: root)
        addSlbShadow(on: root)
        polishSoftLavenderBushMaterials(on: root)
    }

    private static func addSlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLavenderBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlbStems(on root: SCNNode) {
        if root.childNode(withName: "htSlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLavenderBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLavenderBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlbBees(on root: SCNNode) {
        if root.childNode(withName: "htSlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLavenderBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlbDew(on root: SCNNode) {
        if root.childNode(withName: "htSlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLavenderBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLavenderBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLavenderBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlbStone(on root: SCNNode) {
        if root.childNode(withName: "htSlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLavenderBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlbBase(on root: SCNNode) {
        if root.childNode(withName: "htSlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLavenderBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
