import SceneKit
import UIKit

/// Soft HT SoftChiselPlowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiselPlowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAJBlooms(on: root)
        addCAJStems(on: root)
        addCAJLeaves(on: root)
        addCAJBees(on: root)
        addCAJDew(on: root)
        addCAJGrass(on: root)
        addCAJButterfly(on: root)
        addCAJStone(on: root)
        addCAJSoil(on: root)
        addCAJCloth(on: root)
        addCAJBase(on: root)
        addCAJShadow(on: root)
        polishSoftChiselPlowMossCrestMaterials(on: root)
    }

    private static func addCAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiselPlowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAJStems(on root: SCNNode) {
        if root.childNode(withName: "htCAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiselPlowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiselPlowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAJBees(on root: SCNNode) {
        if root.childNode(withName: "htCAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiselPlowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAJDew(on root: SCNNode) {
        if root.childNode(withName: "htCAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiselPlowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiselPlowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiselPlowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAJStone(on root: SCNNode) {
        if root.childNode(withName: "htCAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiselPlowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselPlowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselPlowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAJBase(on root: SCNNode) {
        if root.childNode(withName: "htCAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselPlowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAJShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselPlowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiselPlowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
