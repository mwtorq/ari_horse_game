import SceneKit
import UIKit

/// Soft HT SoftEvaporiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEvaporiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTguBlooms(on: root)
        addTguStems(on: root)
        addTguLeaves(on: root)
        addTguBees(on: root)
        addTguDew(on: root)
        addTguGrass(on: root)
        addTguButterfly(on: root)
        addTguStone(on: root)
        addTguSoil(on: root)
        addTguCloth(on: root)
        addTguBase(on: root)
        addTguShadow(on: root)
        polishSoftEvaporiteMossCrestMaterials(on: root)
    }

    private static func addTguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEvaporiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTguStems(on root: SCNNode) {
        if root.childNode(withName: "htTguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEvaporiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEvaporiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTguBees(on root: SCNNode) {
        if root.childNode(withName: "htTguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEvaporiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTguDew(on root: SCNNode) {
        if root.childNode(withName: "htTguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEvaporiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTguGrass(on root: SCNNode) {
        if root.childNode(withName: "htTguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEvaporiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEvaporiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTguStone(on root: SCNNode) {
        if root.childNode(withName: "htTguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEvaporiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTguSoil(on root: SCNNode) {
        if root.childNode(withName: "htTguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvaporiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTguCloth(on root: SCNNode) {
        if root.childNode(withName: "htTguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvaporiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTguBase(on root: SCNNode) {
        if root.childNode(withName: "htTguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvaporiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTguShadow(on root: SCNNode) {
        if root.childNode(withName: "htTguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTguShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvaporiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEvaporiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
