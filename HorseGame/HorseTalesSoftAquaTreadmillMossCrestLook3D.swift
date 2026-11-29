import SceneKit
import UIKit

/// Soft HT SoftAquaTreadmillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAquaTreadmillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIJBlooms(on: root)
        addGIJStems(on: root)
        addGIJLeaves(on: root)
        addGIJBees(on: root)
        addGIJDew(on: root)
        addGIJGrass(on: root)
        addGIJButterfly(on: root)
        addGIJStone(on: root)
        addGIJSoil(on: root)
        addGIJCloth(on: root)
        addGIJBase(on: root)
        addGIJShadow(on: root)
        polishSoftAquaTreadmillMossCrestMaterials(on: root)
    }

    private static func addGIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAquaTreadmillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIJStems(on root: SCNNode) {
        if root.childNode(withName: "htGIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAquaTreadmillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAquaTreadmillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIJBees(on root: SCNNode) {
        if root.childNode(withName: "htGIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAquaTreadmillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIJDew(on root: SCNNode) {
        if root.childNode(withName: "htGIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAquaTreadmillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAquaTreadmillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAquaTreadmillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIJStone(on root: SCNNode) {
        if root.childNode(withName: "htGIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAquaTreadmillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAquaTreadmillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAquaTreadmillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIJBase(on root: SCNNode) {
        if root.childNode(withName: "htGIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAquaTreadmillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAquaTreadmillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAquaTreadmillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
