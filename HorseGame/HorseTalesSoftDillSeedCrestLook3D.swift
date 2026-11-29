import SceneKit
import UIKit

/// Soft HT SoftDillSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDillSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDsdBlooms(on: root)
        addDsdStems(on: root)
        addDsdLeaves(on: root)
        addDsdBees(on: root)
        addDsdDew(on: root)
        addDsdGrass(on: root)
        addDsdButterfly(on: root)
        addDsdStone(on: root)
        addDsdSoil(on: root)
        addDsdCloth(on: root)
        addDsdBase(on: root)
        addDsdShadow(on: root)
        polishSoftDillSeedCrestMaterials(on: root)
    }

    private static func addDsdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDsdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDillSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDsdStems(on root: SCNNode) {
        if root.childNode(withName: "htDsdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDillSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDsdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDsdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDillSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDsdBees(on root: SCNNode) {
        if root.childNode(withName: "htDsdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDillSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDsdDew(on root: SCNNode) {
        if root.childNode(withName: "htDsdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDillSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDsdGrass(on root: SCNNode) {
        if root.childNode(withName: "htDsdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDillSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDsdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDsdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDillSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDsdStone(on root: SCNNode) {
        if root.childNode(withName: "htDsdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDillSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDsdSoil(on root: SCNNode) {
        if root.childNode(withName: "htDsdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDillSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDsdCloth(on root: SCNNode) {
        if root.childNode(withName: "htDsdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDillSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDsdBase(on root: SCNNode) {
        if root.childNode(withName: "htDsdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDillSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDsdShadow(on root: SCNNode) {
        if root.childNode(withName: "htDsdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsdShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDillSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDillSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
