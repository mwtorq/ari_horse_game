import SceneKit
import UIKit

/// Soft HT SoftReinGermanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinGermanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUJBlooms(on: root)
        addHUJStems(on: root)
        addHUJLeaves(on: root)
        addHUJBees(on: root)
        addHUJDew(on: root)
        addHUJGrass(on: root)
        addHUJButterfly(on: root)
        addHUJStone(on: root)
        addHUJSoil(on: root)
        addHUJCloth(on: root)
        addHUJBase(on: root)
        addHUJShadow(on: root)
        polishSoftReinGermanMossCrestMaterials(on: root)
    }

    private static func addHUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinGermanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUJStems(on root: SCNNode) {
        if root.childNode(withName: "htHUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinGermanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinGermanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUJBees(on root: SCNNode) {
        if root.childNode(withName: "htHUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinGermanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUJDew(on root: SCNNode) {
        if root.childNode(withName: "htHUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinGermanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinGermanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinGermanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUJStone(on root: SCNNode) {
        if root.childNode(withName: "htHUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinGermanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinGermanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinGermanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUJBase(on root: SCNNode) {
        if root.childNode(withName: "htHUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinGermanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinGermanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinGermanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
