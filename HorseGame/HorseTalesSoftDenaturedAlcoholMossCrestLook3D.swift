import SceneKit
import UIKit

/// Soft HT SoftDenaturedAlcoholMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenaturedAlcoholMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIQBlooms(on: root)
        addDIQStems(on: root)
        addDIQLeaves(on: root)
        addDIQBees(on: root)
        addDIQDew(on: root)
        addDIQGrass(on: root)
        addDIQButterfly(on: root)
        addDIQStone(on: root)
        addDIQSoil(on: root)
        addDIQCloth(on: root)
        addDIQBase(on: root)
        addDIQShadow(on: root)
        polishSoftDenaturedAlcoholMossCrestMaterials(on: root)
    }

    private static func addDIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenaturedAlcoholMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIQStems(on root: SCNNode) {
        if root.childNode(withName: "htDIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenaturedAlcoholMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenaturedAlcoholMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIQBees(on root: SCNNode) {
        if root.childNode(withName: "htDIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenaturedAlcoholMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIQDew(on root: SCNNode) {
        if root.childNode(withName: "htDIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenaturedAlcoholMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenaturedAlcoholMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenaturedAlcoholMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIQStone(on root: SCNNode) {
        if root.childNode(withName: "htDIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenaturedAlcoholMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDenaturedAlcoholMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDenaturedAlcoholMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIQBase(on root: SCNNode) {
        if root.childNode(withName: "htDIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDenaturedAlcoholMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDenaturedAlcoholMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenaturedAlcoholMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
