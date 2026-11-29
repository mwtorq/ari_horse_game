import SceneKit
import UIKit

/// Soft HT SoftHybridWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHybridWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHywBlooms(on: root)
        addHywStems(on: root)
        addHywLeaves(on: root)
        addHywBees(on: root)
        addHywDew(on: root)
        addHywGrass(on: root)
        addHywButterfly(on: root)
        addHywStone(on: root)
        addHywSoil(on: root)
        addHywCloth(on: root)
        addHywBase(on: root)
        addHywShadow(on: root)
        polishSoftHybridWheatCrestMaterials(on: root)
    }

    private static func addHywBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHywBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHybridWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHywStems(on root: SCNNode) {
        if root.childNode(withName: "htHywStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHybridWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHywLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHywLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHybridWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHywBees(on root: SCNNode) {
        if root.childNode(withName: "htHywBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHybridWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHywDew(on root: SCNNode) {
        if root.childNode(withName: "htHywDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHybridWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHywGrass(on root: SCNNode) {
        if root.childNode(withName: "htHywGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHybridWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHywButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHywButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHybridWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHywStone(on root: SCNNode) {
        if root.childNode(withName: "htHywStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHybridWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHywSoil(on root: SCNNode) {
        if root.childNode(withName: "htHywSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHybridWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHywCloth(on root: SCNNode) {
        if root.childNode(withName: "htHywCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHybridWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHywBase(on root: SCNNode) {
        if root.childNode(withName: "htHywBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHybridWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHywShadow(on root: SCNNode) {
        if root.childNode(withName: "htHywShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHywShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHybridWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHybridWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
