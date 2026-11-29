import SceneKit
import UIKit

/// Soft HT SoftLycheeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLycheeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMQBlooms(on: root)
        addAMQStems(on: root)
        addAMQLeaves(on: root)
        addAMQBees(on: root)
        addAMQDew(on: root)
        addAMQGrass(on: root)
        addAMQButterfly(on: root)
        addAMQStone(on: root)
        addAMQSoil(on: root)
        addAMQCloth(on: root)
        addAMQBase(on: root)
        addAMQShadow(on: root)
        polishSoftLycheeRowMossCrestMaterials(on: root)
    }

    private static func addAMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLycheeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMQStems(on root: SCNNode) {
        if root.childNode(withName: "htAMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLycheeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLycheeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMQBees(on root: SCNNode) {
        if root.childNode(withName: "htAMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLycheeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMQDew(on root: SCNNode) {
        if root.childNode(withName: "htAMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLycheeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLycheeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLycheeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMQStone(on root: SCNNode) {
        if root.childNode(withName: "htAMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLycheeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLycheeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLycheeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMQBase(on root: SCNNode) {
        if root.childNode(withName: "htAMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLycheeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLycheeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLycheeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
