import SceneKit
import UIKit

/// Soft HT SoftStableFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQQBlooms(on: root)
        addGQQStems(on: root)
        addGQQLeaves(on: root)
        addGQQBees(on: root)
        addGQQDew(on: root)
        addGQQGrass(on: root)
        addGQQButterfly(on: root)
        addGQQStone(on: root)
        addGQQSoil(on: root)
        addGQQCloth(on: root)
        addGQQBase(on: root)
        addGQQShadow(on: root)
        polishSoftStableFanMossCrestMaterials(on: root)
    }

    private static func addGQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQQStems(on root: SCNNode) {
        if root.childNode(withName: "htGQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQQBees(on root: SCNNode) {
        if root.childNode(withName: "htGQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQQDew(on root: SCNNode) {
        if root.childNode(withName: "htGQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQQStone(on root: SCNNode) {
        if root.childNode(withName: "htGQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQQBase(on root: SCNNode) {
        if root.childNode(withName: "htGQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
