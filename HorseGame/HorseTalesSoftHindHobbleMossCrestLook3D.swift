import SceneKit
import UIKit

/// Soft HT SoftHindHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHindHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNNBlooms(on: root)
        addCNNStems(on: root)
        addCNNLeaves(on: root)
        addCNNBees(on: root)
        addCNNDew(on: root)
        addCNNGrass(on: root)
        addCNNButterfly(on: root)
        addCNNStone(on: root)
        addCNNSoil(on: root)
        addCNNCloth(on: root)
        addCNNBase(on: root)
        addCNNShadow(on: root)
        polishSoftHindHobbleMossCrestMaterials(on: root)
    }

    private static func addCNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHindHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNNStems(on root: SCNNode) {
        if root.childNode(withName: "htCNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHindHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHindHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNNBees(on root: SCNNode) {
        if root.childNode(withName: "htCNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHindHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNNDew(on root: SCNNode) {
        if root.childNode(withName: "htCNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHindHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHindHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHindHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNNStone(on root: SCNNode) {
        if root.childNode(withName: "htCNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHindHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHindHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHindHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNNBase(on root: SCNNode) {
        if root.childNode(withName: "htCNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHindHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHindHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHindHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
