import SceneKit
import UIKit

/// Soft HT SoftLidBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAABlooms(on: root)
        addKAAStems(on: root)
        addKAALeaves(on: root)
        addKAABees(on: root)
        addKAADew(on: root)
        addKAAGrass(on: root)
        addKAAButterfly(on: root)
        addKAAStone(on: root)
        addKAASoil(on: root)
        addKAACloth(on: root)
        addKAABase(on: root)
        addKAAShadow(on: root)
        polishSoftLidBrushMossCrestMaterials(on: root)
    }

    private static func addKAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAAStems(on root: SCNNode) {
        if root.childNode(withName: "htKAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAABees(on root: SCNNode) {
        if root.childNode(withName: "htKAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAADew(on root: SCNNode) {
        if root.childNode(withName: "htKAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAAStone(on root: SCNNode) {
        if root.childNode(withName: "htKAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAASoil(on root: SCNNode) {
        if root.childNode(withName: "htKAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAACloth(on root: SCNNode) {
        if root.childNode(withName: "htKAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAABase(on root: SCNNode) {
        if root.childNode(withName: "htKAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
