import SceneKit
import UIKit

/// Soft HT SoftShoulderTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoulderTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEQBlooms(on: root)
        addGEQStems(on: root)
        addGEQLeaves(on: root)
        addGEQBees(on: root)
        addGEQDew(on: root)
        addGEQGrass(on: root)
        addGEQButterfly(on: root)
        addGEQStone(on: root)
        addGEQSoil(on: root)
        addGEQCloth(on: root)
        addGEQBase(on: root)
        addGEQShadow(on: root)
        polishSoftShoulderTwitchMossCrestMaterials(on: root)
    }

    private static func addGEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoulderTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEQStems(on root: SCNNode) {
        if root.childNode(withName: "htGEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoulderTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoulderTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEQBees(on root: SCNNode) {
        if root.childNode(withName: "htGEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoulderTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEQDew(on root: SCNNode) {
        if root.childNode(withName: "htGEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoulderTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoulderTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoulderTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEQStone(on root: SCNNode) {
        if root.childNode(withName: "htGEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoulderTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoulderTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoulderTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEQBase(on root: SCNNode) {
        if root.childNode(withName: "htGEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoulderTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoulderTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoulderTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
