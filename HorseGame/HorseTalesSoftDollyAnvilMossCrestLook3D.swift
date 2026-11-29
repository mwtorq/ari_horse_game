import SceneKit
import UIKit

/// Soft HT SoftDollyAnvilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDollyAnvilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETQBlooms(on: root)
        addETQStems(on: root)
        addETQLeaves(on: root)
        addETQBees(on: root)
        addETQDew(on: root)
        addETQGrass(on: root)
        addETQButterfly(on: root)
        addETQStone(on: root)
        addETQSoil(on: root)
        addETQCloth(on: root)
        addETQBase(on: root)
        addETQShadow(on: root)
        polishSoftDollyAnvilMossCrestMaterials(on: root)
    }

    private static func addETQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDollyAnvilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETQStems(on root: SCNNode) {
        if root.childNode(withName: "htETQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDollyAnvilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDollyAnvilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETQBees(on root: SCNNode) {
        if root.childNode(withName: "htETQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDollyAnvilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETQDew(on root: SCNNode) {
        if root.childNode(withName: "htETQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDollyAnvilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETQGrass(on root: SCNNode) {
        if root.childNode(withName: "htETQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDollyAnvilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDollyAnvilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETQStone(on root: SCNNode) {
        if root.childNode(withName: "htETQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDollyAnvilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETQSoil(on root: SCNNode) {
        if root.childNode(withName: "htETQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDollyAnvilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETQCloth(on root: SCNNode) {
        if root.childNode(withName: "htETQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDollyAnvilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETQBase(on root: SCNNode) {
        if root.childNode(withName: "htETQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDollyAnvilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETQShadow(on root: SCNNode) {
        if root.childNode(withName: "htETQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDollyAnvilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDollyAnvilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
