import SceneKit
import UIKit

/// Soft HT SoftInkLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLJBlooms(on: root)
        addJLJStems(on: root)
        addJLJLeaves(on: root)
        addJLJBees(on: root)
        addJLJDew(on: root)
        addJLJGrass(on: root)
        addJLJButterfly(on: root)
        addJLJStone(on: root)
        addJLJSoil(on: root)
        addJLJCloth(on: root)
        addJLJBase(on: root)
        addJLJShadow(on: root)
        polishSoftInkLabelMossCrestMaterials(on: root)
    }

    private static func addJLJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLJStems(on root: SCNNode) {
        if root.childNode(withName: "htJLJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLJBees(on root: SCNNode) {
        if root.childNode(withName: "htJLJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLJDew(on root: SCNNode) {
        if root.childNode(withName: "htJLJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLJStone(on root: SCNNode) {
        if root.childNode(withName: "htJLJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLJBase(on root: SCNNode) {
        if root.childNode(withName: "htJLJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
