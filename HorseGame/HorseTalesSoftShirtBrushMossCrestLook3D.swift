import SceneKit
import UIKit

/// Soft HT SoftShirtBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKHBlooms(on: root)
        addIKHStems(on: root)
        addIKHLeaves(on: root)
        addIKHBees(on: root)
        addIKHDew(on: root)
        addIKHGrass(on: root)
        addIKHButterfly(on: root)
        addIKHStone(on: root)
        addIKHSoil(on: root)
        addIKHCloth(on: root)
        addIKHBase(on: root)
        addIKHShadow(on: root)
        polishSoftShirtBrushMossCrestMaterials(on: root)
    }

    private static func addIKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKHStems(on root: SCNNode) {
        if root.childNode(withName: "htIKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKHBees(on root: SCNNode) {
        if root.childNode(withName: "htIKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKHDew(on root: SCNNode) {
        if root.childNode(withName: "htIKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKHStone(on root: SCNNode) {
        if root.childNode(withName: "htIKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKHBase(on root: SCNNode) {
        if root.childNode(withName: "htIKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
