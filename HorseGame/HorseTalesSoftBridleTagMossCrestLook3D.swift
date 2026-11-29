import SceneKit
import UIKit

/// Soft HT SoftBridleTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDQBlooms(on: root)
        addBDQStems(on: root)
        addBDQLeaves(on: root)
        addBDQBees(on: root)
        addBDQDew(on: root)
        addBDQGrass(on: root)
        addBDQButterfly(on: root)
        addBDQStone(on: root)
        addBDQSoil(on: root)
        addBDQCloth(on: root)
        addBDQBase(on: root)
        addBDQShadow(on: root)
        polishSoftBridleTagMossCrestMaterials(on: root)
    }

    private static func addBDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDQStems(on root: SCNNode) {
        if root.childNode(withName: "htBDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDQBees(on root: SCNNode) {
        if root.childNode(withName: "htBDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDQDew(on root: SCNNode) {
        if root.childNode(withName: "htBDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDQStone(on root: SCNNode) {
        if root.childNode(withName: "htBDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDQBase(on root: SCNNode) {
        if root.childNode(withName: "htBDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
