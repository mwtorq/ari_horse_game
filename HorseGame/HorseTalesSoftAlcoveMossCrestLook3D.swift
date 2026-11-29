import SceneKit
import UIKit

/// Soft HT SoftAlcoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlcoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRugBlooms(on: root)
        addRugStems(on: root)
        addRugLeaves(on: root)
        addRugBees(on: root)
        addRugDew(on: root)
        addRugGrass(on: root)
        addRugButterfly(on: root)
        addRugStone(on: root)
        addRugSoil(on: root)
        addRugCloth(on: root)
        addRugBase(on: root)
        addRugShadow(on: root)
        polishSoftAlcoveMossCrestMaterials(on: root)
    }

    private static func addRugBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRugBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlcoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRugStems(on root: SCNNode) {
        if root.childNode(withName: "htRugStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlcoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRugLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRugLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlcoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRugBees(on root: SCNNode) {
        if root.childNode(withName: "htRugBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlcoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRugDew(on root: SCNNode) {
        if root.childNode(withName: "htRugDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlcoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRugGrass(on root: SCNNode) {
        if root.childNode(withName: "htRugGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlcoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRugButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRugButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlcoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRugStone(on root: SCNNode) {
        if root.childNode(withName: "htRugStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlcoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRugSoil(on root: SCNNode) {
        if root.childNode(withName: "htRugSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlcoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRugCloth(on root: SCNNode) {
        if root.childNode(withName: "htRugCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlcoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRugBase(on root: SCNNode) {
        if root.childNode(withName: "htRugBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlcoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRugShadow(on root: SCNNode) {
        if root.childNode(withName: "htRugShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRugShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlcoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlcoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
