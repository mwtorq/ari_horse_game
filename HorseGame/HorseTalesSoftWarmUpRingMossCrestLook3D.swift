import SceneKit
import UIKit

/// Soft HT SoftWarmUpRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarmUpRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZOBlooms(on: root)
        addAZOStems(on: root)
        addAZOLeaves(on: root)
        addAZOBees(on: root)
        addAZODew(on: root)
        addAZOGrass(on: root)
        addAZOButterfly(on: root)
        addAZOStone(on: root)
        addAZOSoil(on: root)
        addAZOCloth(on: root)
        addAZOBase(on: root)
        addAZOShadow(on: root)
        polishSoftWarmUpRingMossCrestMaterials(on: root)
    }

    private static func addAZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarmUpRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZOStems(on root: SCNNode) {
        if root.childNode(withName: "htAZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarmUpRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarmUpRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZOBees(on root: SCNNode) {
        if root.childNode(withName: "htAZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarmUpRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZODew(on root: SCNNode) {
        if root.childNode(withName: "htAZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarmUpRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarmUpRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarmUpRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZOStone(on root: SCNNode) {
        if root.childNode(withName: "htAZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarmUpRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWarmUpRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWarmUpRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZOBase(on root: SCNNode) {
        if root.childNode(withName: "htAZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWarmUpRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWarmUpRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarmUpRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
