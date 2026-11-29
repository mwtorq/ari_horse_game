import SceneKit
import UIKit

/// Soft HT SoftArenaLetterAMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterAMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMQBlooms(on: root)
        addFMQStems(on: root)
        addFMQLeaves(on: root)
        addFMQBees(on: root)
        addFMQDew(on: root)
        addFMQGrass(on: root)
        addFMQButterfly(on: root)
        addFMQStone(on: root)
        addFMQSoil(on: root)
        addFMQCloth(on: root)
        addFMQBase(on: root)
        addFMQShadow(on: root)
        polishSoftArenaLetterAMossCrestMaterials(on: root)
    }

    private static func addFMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterAMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMQStems(on root: SCNNode) {
        if root.childNode(withName: "htFMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterAMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterAMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMQBees(on root: SCNNode) {
        if root.childNode(withName: "htFMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterAMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMQDew(on root: SCNNode) {
        if root.childNode(withName: "htFMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterAMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterAMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterAMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMQStone(on root: SCNNode) {
        if root.childNode(withName: "htFMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterAMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterAMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterAMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMQBase(on root: SCNNode) {
        if root.childNode(withName: "htFMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterAMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterAMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterAMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
