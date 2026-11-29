import SceneKit
import UIKit

/// Soft HT SoftWireBrushWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireBrushWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXJBlooms(on: root)
        addCXJStems(on: root)
        addCXJLeaves(on: root)
        addCXJBees(on: root)
        addCXJDew(on: root)
        addCXJGrass(on: root)
        addCXJButterfly(on: root)
        addCXJStone(on: root)
        addCXJSoil(on: root)
        addCXJCloth(on: root)
        addCXJBase(on: root)
        addCXJShadow(on: root)
        polishSoftWireBrushWheelMossCrestMaterials(on: root)
    }

    private static func addCXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireBrushWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXJStems(on root: SCNNode) {
        if root.childNode(withName: "htCXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireBrushWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireBrushWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXJBees(on root: SCNNode) {
        if root.childNode(withName: "htCXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireBrushWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXJDew(on root: SCNNode) {
        if root.childNode(withName: "htCXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireBrushWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireBrushWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireBrushWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXJStone(on root: SCNNode) {
        if root.childNode(withName: "htCXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireBrushWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXJBase(on root: SCNNode) {
        if root.childNode(withName: "htCXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireBrushWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
