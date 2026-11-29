import SceneKit
import UIKit

/// Soft HT SoftIngaderiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIngaderiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNviBlooms(on: root)
        addNviStems(on: root)
        addNviLeaves(on: root)
        addNviBees(on: root)
        addNviDew(on: root)
        addNviGrass(on: root)
        addNviButterfly(on: root)
        addNviStone(on: root)
        addNviSoil(on: root)
        addNviCloth(on: root)
        addNviBase(on: root)
        addNviShadow(on: root)
        polishSoftIngaderiaCrestMaterials(on: root)
    }

    private static func addNviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIngaderiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNviStems(on root: SCNNode) {
        if root.childNode(withName: "htNviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIngaderiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIngaderiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNviBees(on root: SCNNode) {
        if root.childNode(withName: "htNviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIngaderiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNviDew(on root: SCNNode) {
        if root.childNode(withName: "htNviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIngaderiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNviGrass(on root: SCNNode) {
        if root.childNode(withName: "htNviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIngaderiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIngaderiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNviStone(on root: SCNNode) {
        if root.childNode(withName: "htNviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIngaderiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNviSoil(on root: SCNNode) {
        if root.childNode(withName: "htNviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIngaderiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNviCloth(on root: SCNNode) {
        if root.childNode(withName: "htNviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIngaderiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNviBase(on root: SCNNode) {
        if root.childNode(withName: "htNviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIngaderiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNviShadow(on root: SCNNode) {
        if root.childNode(withName: "htNviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNviShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIngaderiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIngaderiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
