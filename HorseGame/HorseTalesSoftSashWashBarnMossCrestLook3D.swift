import SceneKit
import UIKit

/// Soft HT SoftSashWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITHBlooms(on: root)
        addITHStems(on: root)
        addITHLeaves(on: root)
        addITHBees(on: root)
        addITHDew(on: root)
        addITHGrass(on: root)
        addITHButterfly(on: root)
        addITHStone(on: root)
        addITHSoil(on: root)
        addITHCloth(on: root)
        addITHBase(on: root)
        addITHShadow(on: root)
        polishSoftSashWashBarnMossCrestMaterials(on: root)
    }

    private static func addITHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITHStems(on root: SCNNode) {
        if root.childNode(withName: "htITHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITHBees(on root: SCNNode) {
        if root.childNode(withName: "htITHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITHDew(on root: SCNNode) {
        if root.childNode(withName: "htITHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITHGrass(on root: SCNNode) {
        if root.childNode(withName: "htITHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITHStone(on root: SCNNode) {
        if root.childNode(withName: "htITHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITHSoil(on root: SCNNode) {
        if root.childNode(withName: "htITHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITHCloth(on root: SCNNode) {
        if root.childNode(withName: "htITHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITHBase(on root: SCNNode) {
        if root.childNode(withName: "htITHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITHShadow(on root: SCNNode) {
        if root.childNode(withName: "htITHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
