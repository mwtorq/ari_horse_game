import SceneKit
import UIKit

/// Soft HT SoftWillowArchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWillowArchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPCBlooms(on: root)
        addAPCStems(on: root)
        addAPCLeaves(on: root)
        addAPCBees(on: root)
        addAPCDew(on: root)
        addAPCGrass(on: root)
        addAPCButterfly(on: root)
        addAPCStone(on: root)
        addAPCSoil(on: root)
        addAPCCloth(on: root)
        addAPCBase(on: root)
        addAPCShadow(on: root)
        polishSoftWillowArchMossCrestMaterials(on: root)
    }

    private static func addAPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWillowArchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPCStems(on root: SCNNode) {
        if root.childNode(withName: "htAPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWillowArchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWillowArchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPCBees(on root: SCNNode) {
        if root.childNode(withName: "htAPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWillowArchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPCDew(on root: SCNNode) {
        if root.childNode(withName: "htAPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWillowArchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWillowArchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWillowArchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPCStone(on root: SCNNode) {
        if root.childNode(withName: "htAPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWillowArchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWillowArchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWillowArchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPCBase(on root: SCNNode) {
        if root.childNode(withName: "htAPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWillowArchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWillowArchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWillowArchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
