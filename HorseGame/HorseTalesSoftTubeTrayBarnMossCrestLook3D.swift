import SceneKit
import UIKit

/// Soft HT SoftTubeTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSHBlooms(on: root)
        addJSHStems(on: root)
        addJSHLeaves(on: root)
        addJSHBees(on: root)
        addJSHDew(on: root)
        addJSHGrass(on: root)
        addJSHButterfly(on: root)
        addJSHStone(on: root)
        addJSHSoil(on: root)
        addJSHCloth(on: root)
        addJSHBase(on: root)
        addJSHShadow(on: root)
        polishSoftTubeTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJSHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSHStems(on root: SCNNode) {
        if root.childNode(withName: "htJSHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSHBees(on root: SCNNode) {
        if root.childNode(withName: "htJSHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSHDew(on root: SCNNode) {
        if root.childNode(withName: "htJSHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSHStone(on root: SCNNode) {
        if root.childNode(withName: "htJSHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSHBase(on root: SCNNode) {
        if root.childNode(withName: "htJSHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
