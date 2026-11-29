import SceneKit
import UIKit

/// Soft HT SoftRidgecrestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidgecrestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYkwBlooms(on: root)
        addYkwStems(on: root)
        addYkwLeaves(on: root)
        addYkwBees(on: root)
        addYkwDew(on: root)
        addYkwGrass(on: root)
        addYkwButterfly(on: root)
        addYkwStone(on: root)
        addYkwSoil(on: root)
        addYkwCloth(on: root)
        addYkwBase(on: root)
        addYkwShadow(on: root)
        polishSoftRidgecrestMossCrestMaterials(on: root)
    }

    private static func addYkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidgecrestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkwStems(on root: SCNNode) {
        if root.childNode(withName: "htYkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidgecrestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidgecrestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYkwBees(on root: SCNNode) {
        if root.childNode(withName: "htYkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidgecrestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkwDew(on root: SCNNode) {
        if root.childNode(withName: "htYkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidgecrestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidgecrestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidgecrestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkwStone(on root: SCNNode) {
        if root.childNode(withName: "htYkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidgecrestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRidgecrestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRidgecrestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkwBase(on root: SCNNode) {
        if root.childNode(withName: "htYkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRidgecrestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRidgecrestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidgecrestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
