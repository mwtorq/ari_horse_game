import SceneKit
import UIKit

/// Soft HT SoftSpinelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpinelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPmwBlooms(on: root)
        addPmwStems(on: root)
        addPmwLeaves(on: root)
        addPmwBees(on: root)
        addPmwDew(on: root)
        addPmwGrass(on: root)
        addPmwButterfly(on: root)
        addPmwStone(on: root)
        addPmwSoil(on: root)
        addPmwCloth(on: root)
        addPmwBase(on: root)
        addPmwShadow(on: root)
        polishSoftSpinelMossCrestMaterials(on: root)
    }

    private static func addPmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpinelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmwStems(on root: SCNNode) {
        if root.childNode(withName: "htPmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpinelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpinelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPmwBees(on root: SCNNode) {
        if root.childNode(withName: "htPmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpinelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmwDew(on root: SCNNode) {
        if root.childNode(withName: "htPmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpinelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpinelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpinelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmwStone(on root: SCNNode) {
        if root.childNode(withName: "htPmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpinelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmwBase(on root: SCNNode) {
        if root.childNode(withName: "htPmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpinelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
