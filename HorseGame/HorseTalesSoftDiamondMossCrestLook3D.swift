import SceneKit
import UIKit

/// Soft HT SoftDiamondMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiamondMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRmwBlooms(on: root)
        addRmwStems(on: root)
        addRmwLeaves(on: root)
        addRmwBees(on: root)
        addRmwDew(on: root)
        addRmwGrass(on: root)
        addRmwButterfly(on: root)
        addRmwStone(on: root)
        addRmwSoil(on: root)
        addRmwCloth(on: root)
        addRmwBase(on: root)
        addRmwShadow(on: root)
        polishSoftDiamondMossCrestMaterials(on: root)
    }

    private static func addRmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiamondMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmwStems(on root: SCNNode) {
        if root.childNode(withName: "htRmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiamondMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiamondMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRmwBees(on root: SCNNode) {
        if root.childNode(withName: "htRmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiamondMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmwDew(on root: SCNNode) {
        if root.childNode(withName: "htRmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiamondMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiamondMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiamondMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmwStone(on root: SCNNode) {
        if root.childNode(withName: "htRmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiamondMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmwBase(on root: SCNNode) {
        if root.childNode(withName: "htRmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiamondMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiamondMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
