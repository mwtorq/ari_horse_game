import SceneKit
import UIKit

/// Soft HT SoftOkraRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOkraRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJJBlooms(on: root)
        addAJJStems(on: root)
        addAJJLeaves(on: root)
        addAJJBees(on: root)
        addAJJDew(on: root)
        addAJJGrass(on: root)
        addAJJButterfly(on: root)
        addAJJStone(on: root)
        addAJJSoil(on: root)
        addAJJCloth(on: root)
        addAJJBase(on: root)
        addAJJShadow(on: root)
        polishSoftOkraRowMossCrestMaterials(on: root)
    }

    private static func addAJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOkraRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJJStems(on root: SCNNode) {
        if root.childNode(withName: "htAJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOkraRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOkraRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJJBees(on root: SCNNode) {
        if root.childNode(withName: "htAJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOkraRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJJDew(on root: SCNNode) {
        if root.childNode(withName: "htAJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOkraRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOkraRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOkraRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJJStone(on root: SCNNode) {
        if root.childNode(withName: "htAJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOkraRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOkraRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOkraRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJJBase(on root: SCNNode) {
        if root.childNode(withName: "htAJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOkraRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOkraRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOkraRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
