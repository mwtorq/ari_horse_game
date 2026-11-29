import SceneKit
import UIKit

/// Soft HT SoftRollSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSVBlooms(on: root)
        addJSVStems(on: root)
        addJSVLeaves(on: root)
        addJSVBees(on: root)
        addJSVDew(on: root)
        addJSVGrass(on: root)
        addJSVButterfly(on: root)
        addJSVStone(on: root)
        addJSVSoil(on: root)
        addJSVCloth(on: root)
        addJSVBase(on: root)
        addJSVShadow(on: root)
        polishSoftRollSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJSVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSVStems(on root: SCNNode) {
        if root.childNode(withName: "htJSVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSVBees(on root: SCNNode) {
        if root.childNode(withName: "htJSVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSVDew(on root: SCNNode) {
        if root.childNode(withName: "htJSVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSVStone(on root: SCNNode) {
        if root.childNode(withName: "htJSVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSVBase(on root: SCNNode) {
        if root.childNode(withName: "htJSVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
