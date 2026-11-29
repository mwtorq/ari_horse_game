import SceneKit
import UIKit

/// Soft HT SoftSlopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSlqBlooms(on: root)
        addSlqStems(on: root)
        addSlqLeaves(on: root)
        addSlqBees(on: root)
        addSlqDew(on: root)
        addSlqGrass(on: root)
        addSlqButterfly(on: root)
        addSlqStone(on: root)
        addSlqSoil(on: root)
        addSlqCloth(on: root)
        addSlqBase(on: root)
        addSlqShadow(on: root)
        polishSoftSlopeMossCrestMaterials(on: root)
    }

    private static func addSlqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlqStems(on root: SCNNode) {
        if root.childNode(withName: "htSlqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlqBees(on root: SCNNode) {
        if root.childNode(withName: "htSlqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlqDew(on root: SCNNode) {
        if root.childNode(withName: "htSlqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlqStone(on root: SCNNode) {
        if root.childNode(withName: "htSlqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlqBase(on root: SCNNode) {
        if root.childNode(withName: "htSlqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
