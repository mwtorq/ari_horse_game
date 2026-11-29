import SceneKit
import UIKit

/// Soft HT SoftStallKitLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJNBlooms(on: root)
        addHJNStems(on: root)
        addHJNLeaves(on: root)
        addHJNBees(on: root)
        addHJNDew(on: root)
        addHJNGrass(on: root)
        addHJNButterfly(on: root)
        addHJNStone(on: root)
        addHJNSoil(on: root)
        addHJNCloth(on: root)
        addHJNBase(on: root)
        addHJNShadow(on: root)
        polishSoftStallKitLatchMossCrestMaterials(on: root)
    }

    private static func addHJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJNStems(on root: SCNNode) {
        if root.childNode(withName: "htHJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJNBees(on root: SCNNode) {
        if root.childNode(withName: "htHJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJNDew(on root: SCNNode) {
        if root.childNode(withName: "htHJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJNStone(on root: SCNNode) {
        if root.childNode(withName: "htHJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJNBase(on root: SCNNode) {
        if root.childNode(withName: "htHJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
