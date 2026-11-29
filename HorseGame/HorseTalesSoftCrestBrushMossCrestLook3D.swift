import SceneKit
import UIKit

/// Soft HT SoftCrestBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVCBlooms(on: root)
        addJVCStems(on: root)
        addJVCLeaves(on: root)
        addJVCBees(on: root)
        addJVCDew(on: root)
        addJVCGrass(on: root)
        addJVCButterfly(on: root)
        addJVCStone(on: root)
        addJVCSoil(on: root)
        addJVCCloth(on: root)
        addJVCBase(on: root)
        addJVCShadow(on: root)
        polishSoftCrestBrushMossCrestMaterials(on: root)
    }

    private static func addJVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVCStems(on root: SCNNode) {
        if root.childNode(withName: "htJVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVCBees(on root: SCNNode) {
        if root.childNode(withName: "htJVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVCDew(on root: SCNNode) {
        if root.childNode(withName: "htJVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVCStone(on root: SCNNode) {
        if root.childNode(withName: "htJVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVCBase(on root: SCNNode) {
        if root.childNode(withName: "htJVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
