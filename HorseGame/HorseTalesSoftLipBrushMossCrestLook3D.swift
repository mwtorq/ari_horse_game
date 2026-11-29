import SceneKit
import UIKit

/// Soft HT SoftLipBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLCBlooms(on: root)
        addKLCStems(on: root)
        addKLCLeaves(on: root)
        addKLCBees(on: root)
        addKLCDew(on: root)
        addKLCGrass(on: root)
        addKLCButterfly(on: root)
        addKLCStone(on: root)
        addKLCSoil(on: root)
        addKLCCloth(on: root)
        addKLCBase(on: root)
        addKLCShadow(on: root)
        polishSoftLipBrushMossCrestMaterials(on: root)
    }

    private static func addKLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLCStems(on root: SCNNode) {
        if root.childNode(withName: "htKLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLCBees(on root: SCNNode) {
        if root.childNode(withName: "htKLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLCDew(on root: SCNNode) {
        if root.childNode(withName: "htKLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLCStone(on root: SCNNode) {
        if root.childNode(withName: "htKLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLCBase(on root: SCNNode) {
        if root.childNode(withName: "htKLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
