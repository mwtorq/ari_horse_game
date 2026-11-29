import SceneKit
import UIKit

/// Soft HT SoftSprayNozzleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSprayNozzleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMXBlooms(on: root)
        addDMXStems(on: root)
        addDMXLeaves(on: root)
        addDMXBees(on: root)
        addDMXDew(on: root)
        addDMXGrass(on: root)
        addDMXButterfly(on: root)
        addDMXStone(on: root)
        addDMXSoil(on: root)
        addDMXCloth(on: root)
        addDMXBase(on: root)
        addDMXShadow(on: root)
        polishSoftSprayNozzleMossCrestMaterials(on: root)
    }

    private static func addDMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSprayNozzleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMXStems(on root: SCNNode) {
        if root.childNode(withName: "htDMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSprayNozzleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSprayNozzleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMXBees(on root: SCNNode) {
        if root.childNode(withName: "htDMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSprayNozzleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMXDew(on root: SCNNode) {
        if root.childNode(withName: "htDMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSprayNozzleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSprayNozzleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSprayNozzleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMXStone(on root: SCNNode) {
        if root.childNode(withName: "htDMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSprayNozzleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayNozzleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayNozzleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMXBase(on root: SCNNode) {
        if root.childNode(withName: "htDMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayNozzleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSprayNozzleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSprayNozzleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
