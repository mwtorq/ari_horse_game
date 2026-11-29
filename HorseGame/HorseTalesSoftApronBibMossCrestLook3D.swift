import SceneKit
import UIKit

/// Soft HT SoftApronBibMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftApronBibMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYHBlooms(on: root)
        addDYHStems(on: root)
        addDYHLeaves(on: root)
        addDYHBees(on: root)
        addDYHDew(on: root)
        addDYHGrass(on: root)
        addDYHButterfly(on: root)
        addDYHStone(on: root)
        addDYHSoil(on: root)
        addDYHCloth(on: root)
        addDYHBase(on: root)
        addDYHShadow(on: root)
        polishSoftApronBibMossCrestMaterials(on: root)
    }

    private static func addDYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softApronBibMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYHStems(on root: SCNNode) {
        if root.childNode(withName: "htDYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softApronBibMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softApronBibMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYHBees(on root: SCNNode) {
        if root.childNode(withName: "htDYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softApronBibMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYHDew(on root: SCNNode) {
        if root.childNode(withName: "htDYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softApronBibMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softApronBibMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softApronBibMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYHStone(on root: SCNNode) {
        if root.childNode(withName: "htDYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softApronBibMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronBibMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronBibMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYHBase(on root: SCNNode) {
        if root.childNode(withName: "htDYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronBibMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softApronBibMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftApronBibMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
