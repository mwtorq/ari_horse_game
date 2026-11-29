import SceneKit
import UIKit

/// Soft HT SoftWildOatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildOatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWocBlooms(on: root)
        addWocStems(on: root)
        addWocLeaves(on: root)
        addWocBees(on: root)
        addWocDew(on: root)
        addWocGrass(on: root)
        addWocButterfly(on: root)
        addWocStone(on: root)
        addWocSoil(on: root)
        addWocCloth(on: root)
        addWocBase(on: root)
        addWocShadow(on: root)
        polishSoftWildOatCrestMaterials(on: root)
    }

    private static func addWocBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWocBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildOatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWocStems(on root: SCNNode) {
        if root.childNode(withName: "htWocStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildOatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWocLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWocLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildOatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWocBees(on root: SCNNode) {
        if root.childNode(withName: "htWocBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildOatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWocDew(on root: SCNNode) {
        if root.childNode(withName: "htWocDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildOatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWocGrass(on root: SCNNode) {
        if root.childNode(withName: "htWocGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildOatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWocButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWocButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildOatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWocStone(on root: SCNNode) {
        if root.childNode(withName: "htWocStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildOatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWocSoil(on root: SCNNode) {
        if root.childNode(withName: "htWocSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWildOatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWocCloth(on root: SCNNode) {
        if root.childNode(withName: "htWocCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWildOatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWocBase(on root: SCNNode) {
        if root.childNode(withName: "htWocBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWildOatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWocShadow(on root: SCNNode) {
        if root.childNode(withName: "htWocShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWocShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWildOatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildOatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
