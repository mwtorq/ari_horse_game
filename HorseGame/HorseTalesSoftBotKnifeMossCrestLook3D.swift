import SceneKit
import UIKit

/// Soft HT SoftBotKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBotKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVQBlooms(on: root)
        addAVQStems(on: root)
        addAVQLeaves(on: root)
        addAVQBees(on: root)
        addAVQDew(on: root)
        addAVQGrass(on: root)
        addAVQButterfly(on: root)
        addAVQStone(on: root)
        addAVQSoil(on: root)
        addAVQCloth(on: root)
        addAVQBase(on: root)
        addAVQShadow(on: root)
        polishSoftBotKnifeMossCrestMaterials(on: root)
    }

    private static func addAVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBotKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVQStems(on root: SCNNode) {
        if root.childNode(withName: "htAVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBotKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBotKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVQBees(on root: SCNNode) {
        if root.childNode(withName: "htAVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBotKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVQDew(on root: SCNNode) {
        if root.childNode(withName: "htAVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBotKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBotKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBotKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVQStone(on root: SCNNode) {
        if root.childNode(withName: "htAVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBotKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBotKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBotKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVQBase(on root: SCNNode) {
        if root.childNode(withName: "htAVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBotKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBotKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBotKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
