import SceneKit
import UIKit

/// Soft HT SoftConeflowerHerbCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeflowerHerbCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCfhBlooms(on: root)
        addCfhStems(on: root)
        addCfhLeaves(on: root)
        addCfhBees(on: root)
        addCfhDew(on: root)
        addCfhGrass(on: root)
        addCfhButterfly(on: root)
        addCfhStone(on: root)
        addCfhSoil(on: root)
        addCfhCloth(on: root)
        addCfhBase(on: root)
        addCfhShadow(on: root)
        polishSoftConeflowerHerbCrestMaterials(on: root)
    }

    private static func addCfhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeflowerHerbCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfhStems(on root: SCNNode) {
        if root.childNode(withName: "htCfhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeflowerHerbCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeflowerHerbCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfhBees(on root: SCNNode) {
        if root.childNode(withName: "htCfhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeflowerHerbCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfhDew(on root: SCNNode) {
        if root.childNode(withName: "htCfhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeflowerHerbCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfhGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeflowerHerbCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeflowerHerbCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfhStone(on root: SCNNode) {
        if root.childNode(withName: "htCfhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeflowerHerbCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfhSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConeflowerHerbCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfhCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConeflowerHerbCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfhBase(on root: SCNNode) {
        if root.childNode(withName: "htCfhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConeflowerHerbCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfhShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfhShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConeflowerHerbCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeflowerHerbCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
