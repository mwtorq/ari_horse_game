import SceneKit
import UIKit

/// Soft HT SoftTieGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMHBlooms(on: root)
        addIMHStems(on: root)
        addIMHLeaves(on: root)
        addIMHBees(on: root)
        addIMHDew(on: root)
        addIMHGrass(on: root)
        addIMHButterfly(on: root)
        addIMHStone(on: root)
        addIMHSoil(on: root)
        addIMHCloth(on: root)
        addIMHBase(on: root)
        addIMHShadow(on: root)
        polishSoftTieGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMHStems(on root: SCNNode) {
        if root.childNode(withName: "htIMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMHBees(on root: SCNNode) {
        if root.childNode(withName: "htIMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMHDew(on root: SCNNode) {
        if root.childNode(withName: "htIMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMHStone(on root: SCNNode) {
        if root.childNode(withName: "htIMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMHBase(on root: SCNNode) {
        if root.childNode(withName: "htIMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
