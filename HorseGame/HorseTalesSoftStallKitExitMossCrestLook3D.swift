import SceneKit
import UIKit

/// Soft HT SoftStallKitExitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitExitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJXBlooms(on: root)
        addHJXStems(on: root)
        addHJXLeaves(on: root)
        addHJXBees(on: root)
        addHJXDew(on: root)
        addHJXGrass(on: root)
        addHJXButterfly(on: root)
        addHJXStone(on: root)
        addHJXSoil(on: root)
        addHJXCloth(on: root)
        addHJXBase(on: root)
        addHJXShadow(on: root)
        polishSoftStallKitExitMossCrestMaterials(on: root)
    }

    private static func addHJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitExitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJXStems(on root: SCNNode) {
        if root.childNode(withName: "htHJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitExitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitExitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJXBees(on root: SCNNode) {
        if root.childNode(withName: "htHJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitExitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJXDew(on root: SCNNode) {
        if root.childNode(withName: "htHJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitExitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitExitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitExitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJXStone(on root: SCNNode) {
        if root.childNode(withName: "htHJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitExitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitExitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitExitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJXBase(on root: SCNNode) {
        if root.childNode(withName: "htHJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitExitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitExitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitExitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
