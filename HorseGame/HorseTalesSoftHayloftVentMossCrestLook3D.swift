import SceneKit
import UIKit

/// Soft HT SoftHayloftVentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftVentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTCBlooms(on: root)
        addGTCStems(on: root)
        addGTCLeaves(on: root)
        addGTCBees(on: root)
        addGTCDew(on: root)
        addGTCGrass(on: root)
        addGTCButterfly(on: root)
        addGTCStone(on: root)
        addGTCSoil(on: root)
        addGTCCloth(on: root)
        addGTCBase(on: root)
        addGTCShadow(on: root)
        polishSoftHayloftVentMossCrestMaterials(on: root)
    }

    private static func addGTCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftVentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTCStems(on root: SCNNode) {
        if root.childNode(withName: "htGTCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftVentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftVentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTCBees(on root: SCNNode) {
        if root.childNode(withName: "htGTCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftVentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTCDew(on root: SCNNode) {
        if root.childNode(withName: "htGTCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftVentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftVentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftVentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTCStone(on root: SCNNode) {
        if root.childNode(withName: "htGTCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftVentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftVentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftVentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTCBase(on root: SCNNode) {
        if root.childNode(withName: "htGTCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftVentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftVentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftVentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
