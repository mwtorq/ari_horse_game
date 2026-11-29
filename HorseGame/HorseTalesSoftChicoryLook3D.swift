import SceneKit
import UIKit

/// Soft HT SoftChicory accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChicoryLook3D {

    static func applyAll(on root: SCNNode) {
        addChcBlooms(on: root)
        addChcStems(on: root)
        addChcLeaves(on: root)
        addChcBees(on: root)
        addChcDew(on: root)
        addChcGrass(on: root)
        addChcButterfly(on: root)
        addChcStone(on: root)
        addChcSoil(on: root)
        addChcCloth(on: root)
        addChcBase(on: root)
        addChcShadow(on: root)
        polishSoftChicoryMaterials(on: root)
    }

    private static func addChcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChicoryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChcStems(on root: SCNNode) {
        if root.childNode(withName: "htChcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChicoryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChicoryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChcBees(on root: SCNNode) {
        if root.childNode(withName: "htChcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChicoryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChcDew(on root: SCNNode) {
        if root.childNode(withName: "htChcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChicoryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChcGrass(on root: SCNNode) {
        if root.childNode(withName: "htChcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChicoryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChicoryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChcStone(on root: SCNNode) {
        if root.childNode(withName: "htChcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChicoryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChcSoil(on root: SCNNode) {
        if root.childNode(withName: "htChcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicorySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChcCloth(on root: SCNNode) {
        if root.childNode(withName: "htChcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicoryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChcBase(on root: SCNNode) {
        if root.childNode(withName: "htChcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicoryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChcShadow(on root: SCNNode) {
        if root.childNode(withName: "htChcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicoryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChicoryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
