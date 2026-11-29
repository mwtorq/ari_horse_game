import SceneKit
import UIKit

/// Soft HT SoftRibbonHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOJBlooms(on: root)
        addIOJStems(on: root)
        addIOJLeaves(on: root)
        addIOJBees(on: root)
        addIOJDew(on: root)
        addIOJGrass(on: root)
        addIOJButterfly(on: root)
        addIOJStone(on: root)
        addIOJSoil(on: root)
        addIOJCloth(on: root)
        addIOJBase(on: root)
        addIOJShadow(on: root)
        polishSoftRibbonHangerMossCrestMaterials(on: root)
    }

    private static func addIOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOJStems(on root: SCNNode) {
        if root.childNode(withName: "htIOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOJBees(on root: SCNNode) {
        if root.childNode(withName: "htIOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOJDew(on root: SCNNode) {
        if root.childNode(withName: "htIOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOJStone(on root: SCNNode) {
        if root.childNode(withName: "htIOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOJBase(on root: SCNNode) {
        if root.childNode(withName: "htIOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
