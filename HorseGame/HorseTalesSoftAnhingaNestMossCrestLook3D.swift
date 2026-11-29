import SceneKit
import UIKit

/// Soft HT SoftAnhingaNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnhingaNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLQBlooms(on: root)
        addBLQStems(on: root)
        addBLQLeaves(on: root)
        addBLQBees(on: root)
        addBLQDew(on: root)
        addBLQGrass(on: root)
        addBLQButterfly(on: root)
        addBLQStone(on: root)
        addBLQSoil(on: root)
        addBLQCloth(on: root)
        addBLQBase(on: root)
        addBLQShadow(on: root)
        polishSoftAnhingaNestMossCrestMaterials(on: root)
    }

    private static func addBLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnhingaNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLQStems(on root: SCNNode) {
        if root.childNode(withName: "htBLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnhingaNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnhingaNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLQBees(on root: SCNNode) {
        if root.childNode(withName: "htBLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnhingaNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLQDew(on root: SCNNode) {
        if root.childNode(withName: "htBLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnhingaNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnhingaNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnhingaNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLQStone(on root: SCNNode) {
        if root.childNode(withName: "htBLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnhingaNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnhingaNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnhingaNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLQBase(on root: SCNNode) {
        if root.childNode(withName: "htBLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnhingaNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnhingaNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnhingaNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
