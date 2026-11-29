import SceneKit
import UIKit

/// Soft HT SoftWindowFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindowFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSNBlooms(on: root)
        addDSNStems(on: root)
        addDSNLeaves(on: root)
        addDSNBees(on: root)
        addDSNDew(on: root)
        addDSNGrass(on: root)
        addDSNButterfly(on: root)
        addDSNStone(on: root)
        addDSNSoil(on: root)
        addDSNCloth(on: root)
        addDSNBase(on: root)
        addDSNShadow(on: root)
        polishSoftWindowFeederMossCrestMaterials(on: root)
    }

    private static func addDSNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindowFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSNStems(on root: SCNNode) {
        if root.childNode(withName: "htDSNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindowFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindowFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSNBees(on root: SCNNode) {
        if root.childNode(withName: "htDSNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindowFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSNDew(on root: SCNNode) {
        if root.childNode(withName: "htDSNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindowFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindowFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindowFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSNStone(on root: SCNNode) {
        if root.childNode(withName: "htDSNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindowFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWindowFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWindowFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSNBase(on root: SCNNode) {
        if root.childNode(withName: "htDSNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWindowFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWindowFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindowFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
