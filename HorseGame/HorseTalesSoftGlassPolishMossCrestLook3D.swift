import SceneKit
import UIKit

/// Soft HT SoftGlassPolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlassPolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYEBlooms(on: root)
        addDYEStems(on: root)
        addDYELeaves(on: root)
        addDYEBees(on: root)
        addDYEDew(on: root)
        addDYEGrass(on: root)
        addDYEButterfly(on: root)
        addDYEStone(on: root)
        addDYESoil(on: root)
        addDYECloth(on: root)
        addDYEBase(on: root)
        addDYEShadow(on: root)
        polishSoftGlassPolishMossCrestMaterials(on: root)
    }

    private static func addDYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlassPolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYEStems(on root: SCNNode) {
        if root.childNode(withName: "htDYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlassPolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlassPolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYEBees(on root: SCNNode) {
        if root.childNode(withName: "htDYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlassPolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYEDew(on root: SCNNode) {
        if root.childNode(withName: "htDYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlassPolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlassPolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlassPolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYEStone(on root: SCNNode) {
        if root.childNode(withName: "htDYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlassPolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYESoil(on root: SCNNode) {
        if root.childNode(withName: "htDYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlassPolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYECloth(on root: SCNNode) {
        if root.childNode(withName: "htDYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlassPolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYEBase(on root: SCNNode) {
        if root.childNode(withName: "htDYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlassPolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlassPolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlassPolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
