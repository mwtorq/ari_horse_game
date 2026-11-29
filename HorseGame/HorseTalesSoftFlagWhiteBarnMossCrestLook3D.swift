import SceneKit
import UIKit

/// Soft HT SoftFlagWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWHBlooms(on: root)
        addIWHStems(on: root)
        addIWHLeaves(on: root)
        addIWHBees(on: root)
        addIWHDew(on: root)
        addIWHGrass(on: root)
        addIWHButterfly(on: root)
        addIWHStone(on: root)
        addIWHSoil(on: root)
        addIWHCloth(on: root)
        addIWHBase(on: root)
        addIWHShadow(on: root)
        polishSoftFlagWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addIWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWHStems(on root: SCNNode) {
        if root.childNode(withName: "htIWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWHBees(on root: SCNNode) {
        if root.childNode(withName: "htIWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWHDew(on root: SCNNode) {
        if root.childNode(withName: "htIWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWHStone(on root: SCNNode) {
        if root.childNode(withName: "htIWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWHBase(on root: SCNNode) {
        if root.childNode(withName: "htIWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
