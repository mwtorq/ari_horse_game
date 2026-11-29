import SceneKit
import UIKit

/// Soft HT SoftTeeFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeeFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSJBlooms(on: root)
        addCSJStems(on: root)
        addCSJLeaves(on: root)
        addCSJBees(on: root)
        addCSJDew(on: root)
        addCSJGrass(on: root)
        addCSJButterfly(on: root)
        addCSJStone(on: root)
        addCSJSoil(on: root)
        addCSJCloth(on: root)
        addCSJBase(on: root)
        addCSJShadow(on: root)
        polishSoftTeeFittingMossCrestMaterials(on: root)
    }

    private static func addCSJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeeFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSJStems(on root: SCNNode) {
        if root.childNode(withName: "htCSJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeeFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeeFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSJBees(on root: SCNNode) {
        if root.childNode(withName: "htCSJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeeFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSJDew(on root: SCNNode) {
        if root.childNode(withName: "htCSJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeeFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeeFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeeFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSJStone(on root: SCNNode) {
        if root.childNode(withName: "htCSJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeeFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSJBase(on root: SCNNode) {
        if root.childNode(withName: "htCSJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeeFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
