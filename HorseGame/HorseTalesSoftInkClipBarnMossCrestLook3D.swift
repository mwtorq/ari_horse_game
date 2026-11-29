import SceneKit
import UIKit

/// Soft HT SoftInkClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMABlooms(on: root)
        addJMAStems(on: root)
        addJMALeaves(on: root)
        addJMABees(on: root)
        addJMADew(on: root)
        addJMAGrass(on: root)
        addJMAButterfly(on: root)
        addJMAStone(on: root)
        addJMASoil(on: root)
        addJMACloth(on: root)
        addJMABase(on: root)
        addJMAShadow(on: root)
        polishSoftInkClipBarnMossCrestMaterials(on: root)
    }

    private static func addJMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMAStems(on root: SCNNode) {
        if root.childNode(withName: "htJMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMABees(on root: SCNNode) {
        if root.childNode(withName: "htJMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMADew(on root: SCNNode) {
        if root.childNode(withName: "htJMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMAStone(on root: SCNNode) {
        if root.childNode(withName: "htJMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMASoil(on root: SCNNode) {
        if root.childNode(withName: "htJMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMACloth(on root: SCNNode) {
        if root.childNode(withName: "htJMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMABase(on root: SCNNode) {
        if root.childNode(withName: "htJMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
