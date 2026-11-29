import SceneKit
import UIKit

/// Soft HT SoftClevisPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClevisPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBNBlooms(on: root)
        addCBNStems(on: root)
        addCBNLeaves(on: root)
        addCBNBees(on: root)
        addCBNDew(on: root)
        addCBNGrass(on: root)
        addCBNButterfly(on: root)
        addCBNStone(on: root)
        addCBNSoil(on: root)
        addCBNCloth(on: root)
        addCBNBase(on: root)
        addCBNShadow(on: root)
        polishSoftClevisPinMossCrestMaterials(on: root)
    }

    private static func addCBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softClevisPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBNStems(on root: SCNNode) {
        if root.childNode(withName: "htCBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softClevisPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softClevisPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBNBees(on root: SCNNode) {
        if root.childNode(withName: "htCBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softClevisPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBNDew(on root: SCNNode) {
        if root.childNode(withName: "htCBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softClevisPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softClevisPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softClevisPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBNStone(on root: SCNNode) {
        if root.childNode(withName: "htCBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softClevisPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClevisPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClevisPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBNBase(on root: SCNNode) {
        if root.childNode(withName: "htCBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClevisPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClevisPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClevisPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
