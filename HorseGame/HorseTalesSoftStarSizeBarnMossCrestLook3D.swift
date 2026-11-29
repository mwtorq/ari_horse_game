import SceneKit
import UIKit

/// Soft HT SoftStarSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQJBlooms(on: root)
        addJQJStems(on: root)
        addJQJLeaves(on: root)
        addJQJBees(on: root)
        addJQJDew(on: root)
        addJQJGrass(on: root)
        addJQJButterfly(on: root)
        addJQJStone(on: root)
        addJQJSoil(on: root)
        addJQJCloth(on: root)
        addJQJBase(on: root)
        addJQJShadow(on: root)
        polishSoftStarSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQJStems(on root: SCNNode) {
        if root.childNode(withName: "htJQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQJBees(on root: SCNNode) {
        if root.childNode(withName: "htJQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQJDew(on root: SCNNode) {
        if root.childNode(withName: "htJQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQJStone(on root: SCNNode) {
        if root.childNode(withName: "htJQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQJBase(on root: SCNNode) {
        if root.childNode(withName: "htJQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
