import SceneKit
import UIKit

/// Soft HT SoftEdgeDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKJBlooms(on: root)
        addKKJStems(on: root)
        addKKJLeaves(on: root)
        addKKJBees(on: root)
        addKKJDew(on: root)
        addKKJGrass(on: root)
        addKKJButterfly(on: root)
        addKKJStone(on: root)
        addKKJSoil(on: root)
        addKKJCloth(on: root)
        addKKJBase(on: root)
        addKKJShadow(on: root)
        polishSoftEdgeDryBarnMossCrestMaterials(on: root)
    }

    private static func addKKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKJStems(on root: SCNNode) {
        if root.childNode(withName: "htKKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKJBees(on root: SCNNode) {
        if root.childNode(withName: "htKKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKJDew(on root: SCNNode) {
        if root.childNode(withName: "htKKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKJStone(on root: SCNNode) {
        if root.childNode(withName: "htKKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKJBase(on root: SCNNode) {
        if root.childNode(withName: "htKKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
