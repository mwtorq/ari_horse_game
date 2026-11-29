import SceneKit
import UIKit

/// Soft HT SoftHoopHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoopHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPQBlooms(on: root)
        addAPQStems(on: root)
        addAPQLeaves(on: root)
        addAPQBees(on: root)
        addAPQDew(on: root)
        addAPQGrass(on: root)
        addAPQButterfly(on: root)
        addAPQStone(on: root)
        addAPQSoil(on: root)
        addAPQCloth(on: root)
        addAPQBase(on: root)
        addAPQShadow(on: root)
        polishSoftHoopHouseMossCrestMaterials(on: root)
    }

    private static func addAPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoopHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPQStems(on root: SCNNode) {
        if root.childNode(withName: "htAPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoopHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoopHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPQBees(on root: SCNNode) {
        if root.childNode(withName: "htAPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoopHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPQDew(on root: SCNNode) {
        if root.childNode(withName: "htAPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoopHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoopHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoopHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPQStone(on root: SCNNode) {
        if root.childNode(withName: "htAPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoopHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoopHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoopHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPQBase(on root: SCNNode) {
        if root.childNode(withName: "htAPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoopHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoopHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoopHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
