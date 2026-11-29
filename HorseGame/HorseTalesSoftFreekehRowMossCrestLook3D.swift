import SceneKit
import UIKit

/// Soft HT SoftFreekehRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFreekehRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEJBlooms(on: root)
        addAEJStems(on: root)
        addAEJLeaves(on: root)
        addAEJBees(on: root)
        addAEJDew(on: root)
        addAEJGrass(on: root)
        addAEJButterfly(on: root)
        addAEJStone(on: root)
        addAEJSoil(on: root)
        addAEJCloth(on: root)
        addAEJBase(on: root)
        addAEJShadow(on: root)
        polishSoftFreekehRowMossCrestMaterials(on: root)
    }

    private static func addAEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFreekehRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEJStems(on root: SCNNode) {
        if root.childNode(withName: "htAEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFreekehRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFreekehRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEJBees(on root: SCNNode) {
        if root.childNode(withName: "htAEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFreekehRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEJDew(on root: SCNNode) {
        if root.childNode(withName: "htAEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFreekehRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFreekehRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFreekehRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEJStone(on root: SCNNode) {
        if root.childNode(withName: "htAEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFreekehRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFreekehRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFreekehRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEJBase(on root: SCNNode) {
        if root.childNode(withName: "htAEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFreekehRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFreekehRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFreekehRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
