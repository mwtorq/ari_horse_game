import SceneKit
import UIKit

/// Soft HT SoftStarLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQHBlooms(on: root)
        addJQHStems(on: root)
        addJQHLeaves(on: root)
        addJQHBees(on: root)
        addJQHDew(on: root)
        addJQHGrass(on: root)
        addJQHButterfly(on: root)
        addJQHStone(on: root)
        addJQHSoil(on: root)
        addJQHCloth(on: root)
        addJQHBase(on: root)
        addJQHShadow(on: root)
        polishSoftStarLabelMossCrestMaterials(on: root)
    }

    private static func addJQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQHStems(on root: SCNNode) {
        if root.childNode(withName: "htJQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQHBees(on root: SCNNode) {
        if root.childNode(withName: "htJQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQHDew(on root: SCNNode) {
        if root.childNode(withName: "htJQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQHStone(on root: SCNNode) {
        if root.childNode(withName: "htJQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQHBase(on root: SCNNode) {
        if root.childNode(withName: "htJQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
