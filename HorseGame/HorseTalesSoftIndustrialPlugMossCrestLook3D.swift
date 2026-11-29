import SceneKit
import UIKit

/// Soft HT SoftIndustrialPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndustrialPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENJBlooms(on: root)
        addENJStems(on: root)
        addENJLeaves(on: root)
        addENJBees(on: root)
        addENJDew(on: root)
        addENJGrass(on: root)
        addENJButterfly(on: root)
        addENJStone(on: root)
        addENJSoil(on: root)
        addENJCloth(on: root)
        addENJBase(on: root)
        addENJShadow(on: root)
        polishSoftIndustrialPlugMossCrestMaterials(on: root)
    }

    private static func addENJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndustrialPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENJStems(on root: SCNNode) {
        if root.childNode(withName: "htENJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndustrialPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndustrialPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENJBees(on root: SCNNode) {
        if root.childNode(withName: "htENJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndustrialPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENJDew(on root: SCNNode) {
        if root.childNode(withName: "htENJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndustrialPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENJGrass(on root: SCNNode) {
        if root.childNode(withName: "htENJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndustrialPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndustrialPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENJStone(on root: SCNNode) {
        if root.childNode(withName: "htENJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndustrialPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENJSoil(on root: SCNNode) {
        if root.childNode(withName: "htENJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndustrialPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENJCloth(on root: SCNNode) {
        if root.childNode(withName: "htENJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndustrialPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENJBase(on root: SCNNode) {
        if root.childNode(withName: "htENJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndustrialPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENJShadow(on root: SCNNode) {
        if root.childNode(withName: "htENJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndustrialPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndustrialPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
