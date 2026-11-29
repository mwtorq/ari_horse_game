import SceneKit
import UIKit

/// Soft HT SoftRoseArchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoseArchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPEBlooms(on: root)
        addAPEStems(on: root)
        addAPELeaves(on: root)
        addAPEBees(on: root)
        addAPEDew(on: root)
        addAPEGrass(on: root)
        addAPEButterfly(on: root)
        addAPEStone(on: root)
        addAPESoil(on: root)
        addAPECloth(on: root)
        addAPEBase(on: root)
        addAPEShadow(on: root)
        polishSoftRoseArchMossCrestMaterials(on: root)
    }

    private static func addAPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoseArchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPEStems(on root: SCNNode) {
        if root.childNode(withName: "htAPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoseArchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoseArchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPEBees(on root: SCNNode) {
        if root.childNode(withName: "htAPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoseArchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPEDew(on root: SCNNode) {
        if root.childNode(withName: "htAPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoseArchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoseArchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoseArchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPEStone(on root: SCNNode) {
        if root.childNode(withName: "htAPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoseArchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPESoil(on root: SCNNode) {
        if root.childNode(withName: "htAPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoseArchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPECloth(on root: SCNNode) {
        if root.childNode(withName: "htAPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoseArchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPEBase(on root: SCNNode) {
        if root.childNode(withName: "htAPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoseArchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoseArchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoseArchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
