import SceneKit
import UIKit

/// Soft HT SoftLaurelDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEJBlooms(on: root)
        addJEJStems(on: root)
        addJEJLeaves(on: root)
        addJEJBees(on: root)
        addJEJDew(on: root)
        addJEJGrass(on: root)
        addJEJButterfly(on: root)
        addJEJStone(on: root)
        addJEJSoil(on: root)
        addJEJCloth(on: root)
        addJEJBase(on: root)
        addJEJShadow(on: root)
        polishSoftLaurelDryBarnMossCrestMaterials(on: root)
    }

    private static func addJEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEJStems(on root: SCNNode) {
        if root.childNode(withName: "htJEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEJBees(on root: SCNNode) {
        if root.childNode(withName: "htJEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEJDew(on root: SCNNode) {
        if root.childNode(withName: "htJEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEJStone(on root: SCNNode) {
        if root.childNode(withName: "htJEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEJBase(on root: SCNNode) {
        if root.childNode(withName: "htJEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
