import SceneKit
import UIKit

/// Soft HT SoftCondenserCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCondenserCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRHBlooms(on: root)
        addCRHStems(on: root)
        addCRHLeaves(on: root)
        addCRHBees(on: root)
        addCRHDew(on: root)
        addCRHGrass(on: root)
        addCRHButterfly(on: root)
        addCRHStone(on: root)
        addCRHSoil(on: root)
        addCRHCloth(on: root)
        addCRHBase(on: root)
        addCRHShadow(on: root)
        polishSoftCondenserCapMossCrestMaterials(on: root)
    }

    private static func addCRHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCondenserCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRHStems(on root: SCNNode) {
        if root.childNode(withName: "htCRHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCondenserCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCondenserCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRHBees(on root: SCNNode) {
        if root.childNode(withName: "htCRHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCondenserCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRHDew(on root: SCNNode) {
        if root.childNode(withName: "htCRHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCondenserCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCondenserCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCondenserCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRHStone(on root: SCNNode) {
        if root.childNode(withName: "htCRHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCondenserCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCondenserCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCondenserCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRHBase(on root: SCNNode) {
        if root.childNode(withName: "htCRHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCondenserCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCondenserCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCondenserCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
