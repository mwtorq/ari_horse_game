import SceneKit
import UIKit

/// Soft HT SoftHornwortCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHornwortCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTaaBlooms(on: root)
        addTaaStems(on: root)
        addTaaLeaves(on: root)
        addTaaBees(on: root)
        addTaaDew(on: root)
        addTaaGrass(on: root)
        addTaaButterfly(on: root)
        addTaaStone(on: root)
        addTaaSoil(on: root)
        addTaaCloth(on: root)
        addTaaBase(on: root)
        addTaaShadow(on: root)
        polishSoftHornwortCrestMaterials(on: root)
    }

    private static func addTaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHornwortCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaaStems(on root: SCNNode) {
        if root.childNode(withName: "htTaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHornwortCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHornwortCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTaaBees(on root: SCNNode) {
        if root.childNode(withName: "htTaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHornwortCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaaDew(on root: SCNNode) {
        if root.childNode(withName: "htTaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHornwortCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htTaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHornwortCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHornwortCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaaStone(on root: SCNNode) {
        if root.childNode(withName: "htTaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHornwortCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htTaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornwortCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htTaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornwortCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaaBase(on root: SCNNode) {
        if root.childNode(withName: "htTaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornwortCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htTaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornwortCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHornwortCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
