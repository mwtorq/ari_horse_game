import SceneKit
import UIKit

/// Soft HT SoftRomanOgeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRomanOgeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEQBlooms(on: root)
        addDEQStems(on: root)
        addDEQLeaves(on: root)
        addDEQBees(on: root)
        addDEQDew(on: root)
        addDEQGrass(on: root)
        addDEQButterfly(on: root)
        addDEQStone(on: root)
        addDEQSoil(on: root)
        addDEQCloth(on: root)
        addDEQBase(on: root)
        addDEQShadow(on: root)
        polishSoftRomanOgeeMossCrestMaterials(on: root)
    }

    private static func addDEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRomanOgeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEQStems(on root: SCNNode) {
        if root.childNode(withName: "htDEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRomanOgeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRomanOgeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEQBees(on root: SCNNode) {
        if root.childNode(withName: "htDEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRomanOgeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEQDew(on root: SCNNode) {
        if root.childNode(withName: "htDEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRomanOgeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRomanOgeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRomanOgeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEQStone(on root: SCNNode) {
        if root.childNode(withName: "htDEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRomanOgeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRomanOgeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRomanOgeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEQBase(on root: SCNNode) {
        if root.childNode(withName: "htDEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRomanOgeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRomanOgeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRomanOgeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
