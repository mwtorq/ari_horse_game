import SceneKit
import UIKit

/// Soft HT SoftImpactWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftImpactWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVJBlooms(on: root)
        addCVJStems(on: root)
        addCVJLeaves(on: root)
        addCVJBees(on: root)
        addCVJDew(on: root)
        addCVJGrass(on: root)
        addCVJButterfly(on: root)
        addCVJStone(on: root)
        addCVJSoil(on: root)
        addCVJCloth(on: root)
        addCVJBase(on: root)
        addCVJShadow(on: root)
        polishSoftImpactWrenchMossCrestMaterials(on: root)
    }

    private static func addCVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softImpactWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVJStems(on root: SCNNode) {
        if root.childNode(withName: "htCVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softImpactWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softImpactWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVJBees(on root: SCNNode) {
        if root.childNode(withName: "htCVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softImpactWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVJDew(on root: SCNNode) {
        if root.childNode(withName: "htCVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softImpactWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softImpactWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softImpactWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVJStone(on root: SCNNode) {
        if root.childNode(withName: "htCVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softImpactWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softImpactWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softImpactWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVJBase(on root: SCNNode) {
        if root.childNode(withName: "htCVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softImpactWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softImpactWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftImpactWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
