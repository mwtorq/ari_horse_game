import SceneKit
import UIKit

/// Soft HT SoftConeBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNHBlooms(on: root)
        addFNHStems(on: root)
        addFNHLeaves(on: root)
        addFNHBees(on: root)
        addFNHDew(on: root)
        addFNHGrass(on: root)
        addFNHButterfly(on: root)
        addFNHStone(on: root)
        addFNHSoil(on: root)
        addFNHCloth(on: root)
        addFNHBase(on: root)
        addFNHShadow(on: root)
        polishSoftConeBlueBarnMossCrestMaterials(on: root)
    }

    private static func addFNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNHStems(on root: SCNNode) {
        if root.childNode(withName: "htFNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNHBees(on root: SCNNode) {
        if root.childNode(withName: "htFNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNHDew(on root: SCNNode) {
        if root.childNode(withName: "htFNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNHStone(on root: SCNNode) {
        if root.childNode(withName: "htFNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConeBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConeBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNHBase(on root: SCNNode) {
        if root.childNode(withName: "htFNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConeBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConeBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
