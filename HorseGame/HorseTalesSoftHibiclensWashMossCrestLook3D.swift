import SceneKit
import UIKit

/// Soft HT SoftHibiclensWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHibiclensWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJNBlooms(on: root)
        addCJNStems(on: root)
        addCJNLeaves(on: root)
        addCJNBees(on: root)
        addCJNDew(on: root)
        addCJNGrass(on: root)
        addCJNButterfly(on: root)
        addCJNStone(on: root)
        addCJNSoil(on: root)
        addCJNCloth(on: root)
        addCJNBase(on: root)
        addCJNShadow(on: root)
        polishSoftHibiclensWashMossCrestMaterials(on: root)
    }

    private static func addCJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHibiclensWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJNStems(on root: SCNNode) {
        if root.childNode(withName: "htCJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHibiclensWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHibiclensWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJNBees(on root: SCNNode) {
        if root.childNode(withName: "htCJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHibiclensWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJNDew(on root: SCNNode) {
        if root.childNode(withName: "htCJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHibiclensWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHibiclensWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHibiclensWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJNStone(on root: SCNNode) {
        if root.childNode(withName: "htCJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHibiclensWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHibiclensWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHibiclensWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJNBase(on root: SCNNode) {
        if root.childNode(withName: "htCJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHibiclensWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHibiclensWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHibiclensWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
