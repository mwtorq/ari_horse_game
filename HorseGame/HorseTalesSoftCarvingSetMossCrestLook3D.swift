import SceneKit
import UIKit

/// Soft HT SoftCarvingSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarvingSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXNBlooms(on: root)
        addDXNStems(on: root)
        addDXNLeaves(on: root)
        addDXNBees(on: root)
        addDXNDew(on: root)
        addDXNGrass(on: root)
        addDXNButterfly(on: root)
        addDXNStone(on: root)
        addDXNSoil(on: root)
        addDXNCloth(on: root)
        addDXNBase(on: root)
        addDXNShadow(on: root)
        polishSoftCarvingSetMossCrestMaterials(on: root)
    }

    private static func addDXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarvingSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXNStems(on root: SCNNode) {
        if root.childNode(withName: "htDXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarvingSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarvingSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXNBees(on root: SCNNode) {
        if root.childNode(withName: "htDXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarvingSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXNDew(on root: SCNNode) {
        if root.childNode(withName: "htDXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarvingSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarvingSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarvingSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXNStone(on root: SCNNode) {
        if root.childNode(withName: "htDXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarvingSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarvingSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarvingSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXNBase(on root: SCNNode) {
        if root.childNode(withName: "htDXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarvingSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarvingSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarvingSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
