import SceneKit
import UIKit

/// Soft HT SoftMustardWeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardWeedLook3D {

    static func applyAll(on root: SCNNode) {
        addMwdBlooms(on: root)
        addMwdStems(on: root)
        addMwdLeaves(on: root)
        addMwdBees(on: root)
        addMwdDew(on: root)
        addMwdGrass(on: root)
        addMwdButterfly(on: root)
        addMwdStone(on: root)
        addMwdSoil(on: root)
        addMwdCloth(on: root)
        addMwdBase(on: root)
        addMwdShadow(on: root)
        polishSoftMustardWeedMaterials(on: root)
    }

    private static func addMwdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardWeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwdStems(on root: SCNNode) {
        if root.childNode(withName: "htMwdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardWeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardWeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwdBees(on root: SCNNode) {
        if root.childNode(withName: "htMwdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardWeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwdDew(on root: SCNNode) {
        if root.childNode(withName: "htMwdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardWeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwdGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardWeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardWeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwdStone(on root: SCNNode) {
        if root.childNode(withName: "htMwdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardWeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwdSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardWeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwdCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardWeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwdBase(on root: SCNNode) {
        if root.childNode(withName: "htMwdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardWeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwdShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardWeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardWeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
