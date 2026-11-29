import SceneKit
import UIKit

/// Soft HT SoftTireSwingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTireSwingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYeiBlooms(on: root)
        addYeiStems(on: root)
        addYeiLeaves(on: root)
        addYeiBees(on: root)
        addYeiDew(on: root)
        addYeiGrass(on: root)
        addYeiButterfly(on: root)
        addYeiStone(on: root)
        addYeiSoil(on: root)
        addYeiCloth(on: root)
        addYeiBase(on: root)
        addYeiShadow(on: root)
        polishSoftTireSwingMossCrestMaterials(on: root)
    }

    private static func addYeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTireSwingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYeiStems(on root: SCNNode) {
        if root.childNode(withName: "htYeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTireSwingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTireSwingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYeiBees(on root: SCNNode) {
        if root.childNode(withName: "htYeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTireSwingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYeiDew(on root: SCNNode) {
        if root.childNode(withName: "htYeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTireSwingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTireSwingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTireSwingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYeiStone(on root: SCNNode) {
        if root.childNode(withName: "htYeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTireSwingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTireSwingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTireSwingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYeiBase(on root: SCNNode) {
        if root.childNode(withName: "htYeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTireSwingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTireSwingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTireSwingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
