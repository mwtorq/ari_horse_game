import SceneKit
import UIKit

/// Soft HT SoftAwardSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAJBlooms(on: root)
        addJAJStems(on: root)
        addJAJLeaves(on: root)
        addJAJBees(on: root)
        addJAJDew(on: root)
        addJAJGrass(on: root)
        addJAJButterfly(on: root)
        addJAJStone(on: root)
        addJAJSoil(on: root)
        addJAJCloth(on: root)
        addJAJBase(on: root)
        addJAJShadow(on: root)
        polishSoftAwardSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAJStems(on root: SCNNode) {
        if root.childNode(withName: "htJAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAJBees(on root: SCNNode) {
        if root.childNode(withName: "htJAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAJDew(on root: SCNNode) {
        if root.childNode(withName: "htJAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAJStone(on root: SCNNode) {
        if root.childNode(withName: "htJAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAJBase(on root: SCNNode) {
        if root.childNode(withName: "htJAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
