import SceneKit
import UIKit

/// Soft HT SoftHalterBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSCBlooms(on: root)
        addHSCStems(on: root)
        addHSCLeaves(on: root)
        addHSCBees(on: root)
        addHSCDew(on: root)
        addHSCGrass(on: root)
        addHSCButterfly(on: root)
        addHSCStone(on: root)
        addHSCSoil(on: root)
        addHSCCloth(on: root)
        addHSCBase(on: root)
        addHSCShadow(on: root)
        polishSoftHalterBrushMossCrestMaterials(on: root)
    }

    private static func addHSCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSCStems(on root: SCNNode) {
        if root.childNode(withName: "htHSCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSCBees(on root: SCNNode) {
        if root.childNode(withName: "htHSCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSCDew(on root: SCNNode) {
        if root.childNode(withName: "htHSCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSCStone(on root: SCNNode) {
        if root.childNode(withName: "htHSCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSCBase(on root: SCNNode) {
        if root.childNode(withName: "htHSCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
