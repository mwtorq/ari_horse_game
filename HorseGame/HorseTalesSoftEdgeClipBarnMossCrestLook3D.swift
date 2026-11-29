import SceneKit
import UIKit

/// Soft HT SoftEdgeClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKQBlooms(on: root)
        addKKQStems(on: root)
        addKKQLeaves(on: root)
        addKKQBees(on: root)
        addKKQDew(on: root)
        addKKQGrass(on: root)
        addKKQButterfly(on: root)
        addKKQStone(on: root)
        addKKQSoil(on: root)
        addKKQCloth(on: root)
        addKKQBase(on: root)
        addKKQShadow(on: root)
        polishSoftEdgeClipBarnMossCrestMaterials(on: root)
    }

    private static func addKKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKQStems(on root: SCNNode) {
        if root.childNode(withName: "htKKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKQBees(on root: SCNNode) {
        if root.childNode(withName: "htKKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKQDew(on root: SCNNode) {
        if root.childNode(withName: "htKKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKQStone(on root: SCNNode) {
        if root.childNode(withName: "htKKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKQBase(on root: SCNNode) {
        if root.childNode(withName: "htKKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
