import SceneKit
import UIKit

/// Soft HT SoftBreechesWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIHBlooms(on: root)
        addIIHStems(on: root)
        addIIHLeaves(on: root)
        addIIHBees(on: root)
        addIIHDew(on: root)
        addIIHGrass(on: root)
        addIIHButterfly(on: root)
        addIIHStone(on: root)
        addIIHSoil(on: root)
        addIIHCloth(on: root)
        addIIHBase(on: root)
        addIIHShadow(on: root)
        polishSoftBreechesWashBarnMossCrestMaterials(on: root)
    }

    private static func addIIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIHStems(on root: SCNNode) {
        if root.childNode(withName: "htIIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIHBees(on root: SCNNode) {
        if root.childNode(withName: "htIIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIHDew(on root: SCNNode) {
        if root.childNode(withName: "htIIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIHStone(on root: SCNNode) {
        if root.childNode(withName: "htIIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIHBase(on root: SCNNode) {
        if root.childNode(withName: "htIIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
