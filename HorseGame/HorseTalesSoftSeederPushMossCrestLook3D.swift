import SceneKit
import UIKit

/// Soft HT SoftSeederPushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeederPushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMQBlooms(on: root)
        addDMQStems(on: root)
        addDMQLeaves(on: root)
        addDMQBees(on: root)
        addDMQDew(on: root)
        addDMQGrass(on: root)
        addDMQButterfly(on: root)
        addDMQStone(on: root)
        addDMQSoil(on: root)
        addDMQCloth(on: root)
        addDMQBase(on: root)
        addDMQShadow(on: root)
        polishSoftSeederPushMossCrestMaterials(on: root)
    }

    private static func addDMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeederPushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMQStems(on root: SCNNode) {
        if root.childNode(withName: "htDMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeederPushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeederPushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMQBees(on root: SCNNode) {
        if root.childNode(withName: "htDMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeederPushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMQDew(on root: SCNNode) {
        if root.childNode(withName: "htDMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeederPushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeederPushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeederPushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMQStone(on root: SCNNode) {
        if root.childNode(withName: "htDMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeederPushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeederPushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeederPushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMQBase(on root: SCNNode) {
        if root.childNode(withName: "htDMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeederPushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeederPushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeederPushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
