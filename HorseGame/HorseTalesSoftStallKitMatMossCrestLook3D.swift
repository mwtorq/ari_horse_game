import SceneKit
import UIKit

/// Soft HT SoftStallKitMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJCBlooms(on: root)
        addHJCStems(on: root)
        addHJCLeaves(on: root)
        addHJCBees(on: root)
        addHJCDew(on: root)
        addHJCGrass(on: root)
        addHJCButterfly(on: root)
        addHJCStone(on: root)
        addHJCSoil(on: root)
        addHJCCloth(on: root)
        addHJCBase(on: root)
        addHJCShadow(on: root)
        polishSoftStallKitMatMossCrestMaterials(on: root)
    }

    private static func addHJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJCStems(on root: SCNNode) {
        if root.childNode(withName: "htHJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJCBees(on root: SCNNode) {
        if root.childNode(withName: "htHJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJCDew(on root: SCNNode) {
        if root.childNode(withName: "htHJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJCStone(on root: SCNNode) {
        if root.childNode(withName: "htHJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJCBase(on root: SCNNode) {
        if root.childNode(withName: "htHJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
