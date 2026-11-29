import SceneKit
import UIKit

/// Soft HT SoftStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStqBlooms(on: root)
        addStqStems(on: root)
        addStqLeaves(on: root)
        addStqBees(on: root)
        addStqDew(on: root)
        addStqGrass(on: root)
        addStqButterfly(on: root)
        addStqStone(on: root)
        addStqSoil(on: root)
        addStqCloth(on: root)
        addStqBase(on: root)
        addStqShadow(on: root)
        polishSoftStoneMossCrestMaterials(on: root)
    }

    private static func addStqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStqStems(on root: SCNNode) {
        if root.childNode(withName: "htStqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStqBees(on root: SCNNode) {
        if root.childNode(withName: "htStqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStqDew(on root: SCNNode) {
        if root.childNode(withName: "htStqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStqGrass(on root: SCNNode) {
        if root.childNode(withName: "htStqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStqStone(on root: SCNNode) {
        if root.childNode(withName: "htStqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStqSoil(on root: SCNNode) {
        if root.childNode(withName: "htStqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStqCloth(on root: SCNNode) {
        if root.childNode(withName: "htStqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStqBase(on root: SCNNode) {
        if root.childNode(withName: "htStqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStqShadow(on root: SCNNode) {
        if root.childNode(withName: "htStqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
