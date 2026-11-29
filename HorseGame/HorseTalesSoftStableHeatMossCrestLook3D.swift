import SceneKit
import UIKit

/// Soft HT SoftStableHeatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableHeatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSJBlooms(on: root)
        addGSJStems(on: root)
        addGSJLeaves(on: root)
        addGSJBees(on: root)
        addGSJDew(on: root)
        addGSJGrass(on: root)
        addGSJButterfly(on: root)
        addGSJStone(on: root)
        addGSJSoil(on: root)
        addGSJCloth(on: root)
        addGSJBase(on: root)
        addGSJShadow(on: root)
        polishSoftStableHeatMossCrestMaterials(on: root)
    }

    private static func addGSJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableHeatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSJStems(on root: SCNNode) {
        if root.childNode(withName: "htGSJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableHeatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableHeatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSJBees(on root: SCNNode) {
        if root.childNode(withName: "htGSJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableHeatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSJDew(on root: SCNNode) {
        if root.childNode(withName: "htGSJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableHeatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableHeatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableHeatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSJStone(on root: SCNNode) {
        if root.childNode(withName: "htGSJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableHeatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableHeatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableHeatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSJBase(on root: SCNNode) {
        if root.childNode(withName: "htGSJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableHeatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableHeatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableHeatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
