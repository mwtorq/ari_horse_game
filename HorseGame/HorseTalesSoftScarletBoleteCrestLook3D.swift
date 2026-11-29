import SceneKit
import UIKit

/// Soft HT SoftScarletBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarletBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addScgBlooms(on: root)
        addScgStems(on: root)
        addScgLeaves(on: root)
        addScgBees(on: root)
        addScgDew(on: root)
        addScgGrass(on: root)
        addScgButterfly(on: root)
        addScgStone(on: root)
        addScgSoil(on: root)
        addScgCloth(on: root)
        addScgBase(on: root)
        addScgShadow(on: root)
        polishSoftScarletBoleteCrestMaterials(on: root)
    }

    private static func addScgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarletBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScgStems(on root: SCNNode) {
        if root.childNode(withName: "htScgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarletBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarletBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScgBees(on root: SCNNode) {
        if root.childNode(withName: "htScgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarletBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScgDew(on root: SCNNode) {
        if root.childNode(withName: "htScgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarletBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScgGrass(on root: SCNNode) {
        if root.childNode(withName: "htScgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarletBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarletBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScgStone(on root: SCNNode) {
        if root.childNode(withName: "htScgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarletBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScgSoil(on root: SCNNode) {
        if root.childNode(withName: "htScgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScgCloth(on root: SCNNode) {
        if root.childNode(withName: "htScgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScgBase(on root: SCNNode) {
        if root.childNode(withName: "htScgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScgShadow(on root: SCNNode) {
        if root.childNode(withName: "htScgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScgShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarletBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
