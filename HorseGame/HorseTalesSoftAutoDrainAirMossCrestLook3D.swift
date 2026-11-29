import SceneKit
import UIKit

/// Soft HT SoftAutoDrainAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutoDrainAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMQBlooms(on: root)
        addEMQStems(on: root)
        addEMQLeaves(on: root)
        addEMQBees(on: root)
        addEMQDew(on: root)
        addEMQGrass(on: root)
        addEMQButterfly(on: root)
        addEMQStone(on: root)
        addEMQSoil(on: root)
        addEMQCloth(on: root)
        addEMQBase(on: root)
        addEMQShadow(on: root)
        polishSoftAutoDrainAirMossCrestMaterials(on: root)
    }

    private static func addEMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutoDrainAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMQStems(on root: SCNNode) {
        if root.childNode(withName: "htEMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutoDrainAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutoDrainAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMQBees(on root: SCNNode) {
        if root.childNode(withName: "htEMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutoDrainAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMQDew(on root: SCNNode) {
        if root.childNode(withName: "htEMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutoDrainAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutoDrainAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutoDrainAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMQStone(on root: SCNNode) {
        if root.childNode(withName: "htEMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutoDrainAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoDrainAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoDrainAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMQBase(on root: SCNNode) {
        if root.childNode(withName: "htEMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoDrainAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoDrainAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutoDrainAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
