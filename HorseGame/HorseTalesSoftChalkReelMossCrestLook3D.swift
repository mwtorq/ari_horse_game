import SceneKit
import UIKit

/// Soft HT SoftChalkReelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalkReelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDABBlooms(on: root)
        addDABStems(on: root)
        addDABLeaves(on: root)
        addDABBees(on: root)
        addDABDew(on: root)
        addDABGrass(on: root)
        addDABButterfly(on: root)
        addDABStone(on: root)
        addDABSoil(on: root)
        addDABCloth(on: root)
        addDABBase(on: root)
        addDABShadow(on: root)
        polishSoftChalkReelMossCrestMaterials(on: root)
    }

    private static func addDABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalkReelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDABStems(on root: SCNNode) {
        if root.childNode(withName: "htDABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalkReelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalkReelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDABBees(on root: SCNNode) {
        if root.childNode(withName: "htDABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalkReelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDABDew(on root: SCNNode) {
        if root.childNode(withName: "htDABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalkReelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDABGrass(on root: SCNNode) {
        if root.childNode(withName: "htDABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalkReelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalkReelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDABStone(on root: SCNNode) {
        if root.childNode(withName: "htDABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalkReelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDABSoil(on root: SCNNode) {
        if root.childNode(withName: "htDABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChalkReelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDABCloth(on root: SCNNode) {
        if root.childNode(withName: "htDABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChalkReelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDABBase(on root: SCNNode) {
        if root.childNode(withName: "htDABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChalkReelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDABShadow(on root: SCNNode) {
        if root.childNode(withName: "htDABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDABShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChalkReelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalkReelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
