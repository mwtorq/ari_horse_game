import SceneKit
import UIKit

/// Soft HT SoftGardeniaBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGardeniaBushLook3D {

    static func applyAll(on root: SCNNode) {
        addSgdBlooms(on: root)
        addSgdStems(on: root)
        addSgdLeaves(on: root)
        addSgdBees(on: root)
        addSgdDew(on: root)
        addSgdGrass(on: root)
        addSgdButterfly(on: root)
        addSgdStone(on: root)
        addSgdSoil(on: root)
        addSgdCloth(on: root)
        addSgdBase(on: root)
        addSgdShadow(on: root)
        polishSoftGardeniaBushMaterials(on: root)
    }

    private static func addSgdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGardeniaBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgdStems(on root: SCNNode) {
        if root.childNode(withName: "htSgdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGardeniaBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGardeniaBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgdBees(on root: SCNNode) {
        if root.childNode(withName: "htSgdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGardeniaBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgdDew(on root: SCNNode) {
        if root.childNode(withName: "htSgdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGardeniaBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgdGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGardeniaBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGardeniaBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgdStone(on root: SCNNode) {
        if root.childNode(withName: "htSgdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGardeniaBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgdSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardeniaBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgdCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardeniaBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgdBase(on root: SCNNode) {
        if root.childNode(withName: "htSgdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardeniaBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgdShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardeniaBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGardeniaBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
