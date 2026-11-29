import SceneKit
import UIKit

/// Soft HT SoftScouringRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScouringRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDaaBlooms(on: root)
        addDaaStems(on: root)
        addDaaLeaves(on: root)
        addDaaBees(on: root)
        addDaaDew(on: root)
        addDaaGrass(on: root)
        addDaaButterfly(on: root)
        addDaaStone(on: root)
        addDaaSoil(on: root)
        addDaaCloth(on: root)
        addDaaBase(on: root)
        addDaaShadow(on: root)
        polishSoftScouringRushCrestMaterials(on: root)
    }

    private static func addDaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScouringRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDaaStems(on root: SCNNode) {
        if root.childNode(withName: "htDaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScouringRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScouringRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDaaBees(on root: SCNNode) {
        if root.childNode(withName: "htDaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScouringRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDaaDew(on root: SCNNode) {
        if root.childNode(withName: "htDaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScouringRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htDaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScouringRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScouringRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDaaStone(on root: SCNNode) {
        if root.childNode(withName: "htDaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScouringRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htDaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScouringRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htDaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScouringRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDaaBase(on root: SCNNode) {
        if root.childNode(withName: "htDaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScouringRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htDaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScouringRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScouringRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
