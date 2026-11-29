import SceneKit
import UIKit

/// Soft HT SoftEmblemDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUJBlooms(on: root)
        addJUJStems(on: root)
        addJUJLeaves(on: root)
        addJUJBees(on: root)
        addJUJDew(on: root)
        addJUJGrass(on: root)
        addJUJButterfly(on: root)
        addJUJStone(on: root)
        addJUJSoil(on: root)
        addJUJCloth(on: root)
        addJUJBase(on: root)
        addJUJShadow(on: root)
        polishSoftEmblemDryBarnMossCrestMaterials(on: root)
    }

    private static func addJUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUJStems(on root: SCNNode) {
        if root.childNode(withName: "htJUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUJBees(on root: SCNNode) {
        if root.childNode(withName: "htJUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUJDew(on root: SCNNode) {
        if root.childNode(withName: "htJUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUJStone(on root: SCNNode) {
        if root.childNode(withName: "htJUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUJBase(on root: SCNNode) {
        if root.childNode(withName: "htJUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
