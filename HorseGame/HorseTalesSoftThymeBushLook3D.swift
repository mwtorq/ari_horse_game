import SceneKit
import UIKit

/// Soft HT SoftThymeBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThymeBushLook3D {

    static func applyAll(on root: SCNNode) {
        addSthBlooms(on: root)
        addSthStems(on: root)
        addSthLeaves(on: root)
        addSthBees(on: root)
        addSthDew(on: root)
        addSthGrass(on: root)
        addSthButterfly(on: root)
        addSthStone(on: root)
        addSthSoil(on: root)
        addSthCloth(on: root)
        addSthBase(on: root)
        addSthShadow(on: root)
        polishSoftThymeBushMaterials(on: root)
    }

    private static func addSthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThymeBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSthStems(on root: SCNNode) {
        if root.childNode(withName: "htSthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThymeBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThymeBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSthBees(on root: SCNNode) {
        if root.childNode(withName: "htSthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThymeBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSthDew(on root: SCNNode) {
        if root.childNode(withName: "htSthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThymeBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSthGrass(on root: SCNNode) {
        if root.childNode(withName: "htSthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThymeBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThymeBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSthStone(on root: SCNNode) {
        if root.childNode(withName: "htSthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThymeBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSthSoil(on root: SCNNode) {
        if root.childNode(withName: "htSthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSthCloth(on root: SCNNode) {
        if root.childNode(withName: "htSthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSthBase(on root: SCNNode) {
        if root.childNode(withName: "htSthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSthShadow(on root: SCNNode) {
        if root.childNode(withName: "htSthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSthShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThymeBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
