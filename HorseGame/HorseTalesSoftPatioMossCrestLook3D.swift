import SceneKit
import UIKit

/// Soft HT SoftPatioMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPatioMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWnwBlooms(on: root)
        addWnwStems(on: root)
        addWnwLeaves(on: root)
        addWnwBees(on: root)
        addWnwDew(on: root)
        addWnwGrass(on: root)
        addWnwButterfly(on: root)
        addWnwStone(on: root)
        addWnwSoil(on: root)
        addWnwCloth(on: root)
        addWnwBase(on: root)
        addWnwShadow(on: root)
        polishSoftPatioMossCrestMaterials(on: root)
    }

    private static func addWnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPatioMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWnwStems(on root: SCNNode) {
        if root.childNode(withName: "htWnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPatioMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPatioMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWnwBees(on root: SCNNode) {
        if root.childNode(withName: "htWnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPatioMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWnwDew(on root: SCNNode) {
        if root.childNode(withName: "htWnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPatioMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPatioMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPatioMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWnwStone(on root: SCNNode) {
        if root.childNode(withName: "htWnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPatioMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPatioMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPatioMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWnwBase(on root: SCNNode) {
        if root.childNode(withName: "htWnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPatioMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWnwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPatioMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPatioMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
