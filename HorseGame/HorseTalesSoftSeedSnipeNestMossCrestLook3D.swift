import SceneKit
import UIKit

/// Soft HT SoftSeedSnipeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeedSnipeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMQBlooms(on: root)
        addBMQStems(on: root)
        addBMQLeaves(on: root)
        addBMQBees(on: root)
        addBMQDew(on: root)
        addBMQGrass(on: root)
        addBMQButterfly(on: root)
        addBMQStone(on: root)
        addBMQSoil(on: root)
        addBMQCloth(on: root)
        addBMQBase(on: root)
        addBMQShadow(on: root)
        polishSoftSeedSnipeNestMossCrestMaterials(on: root)
    }

    private static func addBMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeedSnipeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMQStems(on root: SCNNode) {
        if root.childNode(withName: "htBMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeedSnipeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeedSnipeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMQBees(on root: SCNNode) {
        if root.childNode(withName: "htBMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeedSnipeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMQDew(on root: SCNNode) {
        if root.childNode(withName: "htBMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeedSnipeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeedSnipeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeedSnipeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMQStone(on root: SCNNode) {
        if root.childNode(withName: "htBMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeedSnipeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeedSnipeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeedSnipeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMQBase(on root: SCNNode) {
        if root.childNode(withName: "htBMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeedSnipeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeedSnipeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeedSnipeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
