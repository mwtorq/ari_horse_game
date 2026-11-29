import SceneKit
import UIKit

/// Soft HT SoftConeflowerRayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeflowerRayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCiyBlooms(on: root)
        addCiyStems(on: root)
        addCiyLeaves(on: root)
        addCiyBees(on: root)
        addCiyDew(on: root)
        addCiyGrass(on: root)
        addCiyButterfly(on: root)
        addCiyStone(on: root)
        addCiySoil(on: root)
        addCiyCloth(on: root)
        addCiyBase(on: root)
        addCiyShadow(on: root)
        polishSoftConeflowerRayMossCrestMaterials(on: root)
    }

    private static func addCiyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCiyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeflowerRayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiyStems(on root: SCNNode) {
        if root.childNode(withName: "htCiyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeflowerRayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCiyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeflowerRayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCiyBees(on root: SCNNode) {
        if root.childNode(withName: "htCiyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeflowerRayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiyDew(on root: SCNNode) {
        if root.childNode(withName: "htCiyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeflowerRayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCiyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCiyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeflowerRayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCiyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCiyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeflowerRayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiyStone(on root: SCNNode) {
        if root.childNode(withName: "htCiyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeflowerRayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiySoil(on root: SCNNode) {
        if root.childNode(withName: "htCiySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConeflowerRayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCiyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConeflowerRayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiyBase(on root: SCNNode) {
        if root.childNode(withName: "htCiyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConeflowerRayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCiyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConeflowerRayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeflowerRayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
