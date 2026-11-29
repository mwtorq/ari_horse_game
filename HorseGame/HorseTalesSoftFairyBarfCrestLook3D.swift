import SceneKit
import UIKit

/// Soft HT SoftFairyBarfCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFairyBarfCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDviBlooms(on: root)
        addDviStems(on: root)
        addDviLeaves(on: root)
        addDviBees(on: root)
        addDviDew(on: root)
        addDviGrass(on: root)
        addDviButterfly(on: root)
        addDviStone(on: root)
        addDviSoil(on: root)
        addDviCloth(on: root)
        addDviBase(on: root)
        addDviShadow(on: root)
        polishSoftFairyBarfCrestMaterials(on: root)
    }

    private static func addDviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFairyBarfCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDviStems(on root: SCNNode) {
        if root.childNode(withName: "htDviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFairyBarfCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFairyBarfCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDviBees(on root: SCNNode) {
        if root.childNode(withName: "htDviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFairyBarfCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDviDew(on root: SCNNode) {
        if root.childNode(withName: "htDviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFairyBarfCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDviGrass(on root: SCNNode) {
        if root.childNode(withName: "htDviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFairyBarfCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFairyBarfCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDviStone(on root: SCNNode) {
        if root.childNode(withName: "htDviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFairyBarfCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDviSoil(on root: SCNNode) {
        if root.childNode(withName: "htDviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFairyBarfCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDviCloth(on root: SCNNode) {
        if root.childNode(withName: "htDviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFairyBarfCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDviBase(on root: SCNNode) {
        if root.childNode(withName: "htDviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFairyBarfCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDviShadow(on root: SCNNode) {
        if root.childNode(withName: "htDviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDviShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFairyBarfCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFairyBarfCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
