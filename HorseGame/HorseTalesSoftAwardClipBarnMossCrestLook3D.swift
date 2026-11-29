import SceneKit
import UIKit

/// Soft HT SoftAwardClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAYBlooms(on: root)
        addJAYStems(on: root)
        addJAYLeaves(on: root)
        addJAYBees(on: root)
        addJAYDew(on: root)
        addJAYGrass(on: root)
        addJAYButterfly(on: root)
        addJAYStone(on: root)
        addJAYSoil(on: root)
        addJAYCloth(on: root)
        addJAYBase(on: root)
        addJAYShadow(on: root)
        polishSoftAwardClipBarnMossCrestMaterials(on: root)
    }

    private static func addJAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAYStems(on root: SCNNode) {
        if root.childNode(withName: "htJAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAYBees(on root: SCNNode) {
        if root.childNode(withName: "htJAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAYDew(on root: SCNNode) {
        if root.childNode(withName: "htJAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAYStone(on root: SCNNode) {
        if root.childNode(withName: "htJAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAYBase(on root: SCNNode) {
        if root.childNode(withName: "htJAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAwardClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
