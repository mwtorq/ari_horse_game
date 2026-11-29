import SceneKit
import UIKit

/// Soft HT SoftRollSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSJBlooms(on: root)
        addJSJStems(on: root)
        addJSJLeaves(on: root)
        addJSJBees(on: root)
        addJSJDew(on: root)
        addJSJGrass(on: root)
        addJSJButterfly(on: root)
        addJSJStone(on: root)
        addJSJSoil(on: root)
        addJSJCloth(on: root)
        addJSJBase(on: root)
        addJSJShadow(on: root)
        polishSoftRollSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJSJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSJStems(on root: SCNNode) {
        if root.childNode(withName: "htJSJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSJBees(on root: SCNNode) {
        if root.childNode(withName: "htJSJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSJDew(on root: SCNNode) {
        if root.childNode(withName: "htJSJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSJStone(on root: SCNNode) {
        if root.childNode(withName: "htJSJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSJBase(on root: SCNNode) {
        if root.childNode(withName: "htJSJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
