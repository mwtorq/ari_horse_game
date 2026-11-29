import SceneKit
import UIKit

/// Soft HT SoftBudVaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBudVaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWQBlooms(on: root)
        addDWQStems(on: root)
        addDWQLeaves(on: root)
        addDWQBees(on: root)
        addDWQDew(on: root)
        addDWQGrass(on: root)
        addDWQButterfly(on: root)
        addDWQStone(on: root)
        addDWQSoil(on: root)
        addDWQCloth(on: root)
        addDWQBase(on: root)
        addDWQShadow(on: root)
        polishSoftBudVaseMossCrestMaterials(on: root)
    }

    private static func addDWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBudVaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWQStems(on root: SCNNode) {
        if root.childNode(withName: "htDWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBudVaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBudVaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWQBees(on root: SCNNode) {
        if root.childNode(withName: "htDWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBudVaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWQDew(on root: SCNNode) {
        if root.childNode(withName: "htDWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBudVaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBudVaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBudVaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWQStone(on root: SCNNode) {
        if root.childNode(withName: "htDWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBudVaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBudVaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBudVaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWQBase(on root: SCNNode) {
        if root.childNode(withName: "htDWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBudVaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBudVaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBudVaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
