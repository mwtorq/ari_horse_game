import SceneKit
import UIKit

/// Soft HT SoftGrainBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVEBlooms(on: root)
        addGVEStems(on: root)
        addGVELeaves(on: root)
        addGVEBees(on: root)
        addGVEDew(on: root)
        addGVEGrass(on: root)
        addGVEButterfly(on: root)
        addGVEStone(on: root)
        addGVESoil(on: root)
        addGVECloth(on: root)
        addGVEBase(on: root)
        addGVEShadow(on: root)
        polishSoftGrainBootMossCrestMaterials(on: root)
    }

    private static func addGVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVEStems(on root: SCNNode) {
        if root.childNode(withName: "htGVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVEBees(on root: SCNNode) {
        if root.childNode(withName: "htGVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVEDew(on root: SCNNode) {
        if root.childNode(withName: "htGVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVEStone(on root: SCNNode) {
        if root.childNode(withName: "htGVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVESoil(on root: SCNNode) {
        if root.childNode(withName: "htGVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVECloth(on root: SCNNode) {
        if root.childNode(withName: "htGVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVEBase(on root: SCNNode) {
        if root.childNode(withName: "htGVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
