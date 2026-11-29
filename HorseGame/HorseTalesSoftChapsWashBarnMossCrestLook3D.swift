import SceneKit
import UIKit

/// Soft HT SoftChapsWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHHBlooms(on: root)
        addIHHStems(on: root)
        addIHHLeaves(on: root)
        addIHHBees(on: root)
        addIHHDew(on: root)
        addIHHGrass(on: root)
        addIHHButterfly(on: root)
        addIHHStone(on: root)
        addIHHSoil(on: root)
        addIHHCloth(on: root)
        addIHHBase(on: root)
        addIHHShadow(on: root)
        polishSoftChapsWashBarnMossCrestMaterials(on: root)
    }

    private static func addIHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHHStems(on root: SCNNode) {
        if root.childNode(withName: "htIHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHHBees(on root: SCNNode) {
        if root.childNode(withName: "htIHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHHDew(on root: SCNNode) {
        if root.childNode(withName: "htIHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHHStone(on root: SCNNode) {
        if root.childNode(withName: "htIHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHHBase(on root: SCNNode) {
        if root.childNode(withName: "htIHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
