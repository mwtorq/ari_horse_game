import SceneKit
import UIKit

/// Soft HT SoftDolomitePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDolomitePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDolBlooms(on: root)
        addDolStems(on: root)
        addDolLeaves(on: root)
        addDolBees(on: root)
        addDolDew(on: root)
        addDolGrass(on: root)
        addDolButterfly(on: root)
        addDolStone(on: root)
        addDolSoil(on: root)
        addDolCloth(on: root)
        addDolBase(on: root)
        addDolShadow(on: root)
        polishSoftDolomitePrairieCrestMaterials(on: root)
    }

    private static func addDolBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDolBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDolomitePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDolStems(on root: SCNNode) {
        if root.childNode(withName: "htDolStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDolomitePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDolLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDolLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDolomitePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDolBees(on root: SCNNode) {
        if root.childNode(withName: "htDolBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDolomitePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDolDew(on root: SCNNode) {
        if root.childNode(withName: "htDolDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDolomitePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDolGrass(on root: SCNNode) {
        if root.childNode(withName: "htDolGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDolomitePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDolButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDolButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDolomitePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDolStone(on root: SCNNode) {
        if root.childNode(withName: "htDolStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDolomitePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDolSoil(on root: SCNNode) {
        if root.childNode(withName: "htDolSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDolomitePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDolCloth(on root: SCNNode) {
        if root.childNode(withName: "htDolCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDolomitePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDolBase(on root: SCNNode) {
        if root.childNode(withName: "htDolBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDolomitePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDolShadow(on root: SCNNode) {
        if root.childNode(withName: "htDolShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDolShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDolomitePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDolomitePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
