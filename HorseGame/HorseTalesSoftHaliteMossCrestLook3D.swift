import SceneKit
import UIKit

/// Soft HT SoftHaliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHaliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSguBlooms(on: root)
        addSguStems(on: root)
        addSguLeaves(on: root)
        addSguBees(on: root)
        addSguDew(on: root)
        addSguGrass(on: root)
        addSguButterfly(on: root)
        addSguStone(on: root)
        addSguSoil(on: root)
        addSguCloth(on: root)
        addSguBase(on: root)
        addSguShadow(on: root)
        polishSoftHaliteMossCrestMaterials(on: root)
    }

    private static func addSguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHaliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSguStems(on root: SCNNode) {
        if root.childNode(withName: "htSguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHaliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHaliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSguBees(on root: SCNNode) {
        if root.childNode(withName: "htSguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHaliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSguDew(on root: SCNNode) {
        if root.childNode(withName: "htSguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHaliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSguGrass(on root: SCNNode) {
        if root.childNode(withName: "htSguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHaliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHaliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSguStone(on root: SCNNode) {
        if root.childNode(withName: "htSguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHaliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSguSoil(on root: SCNNode) {
        if root.childNode(withName: "htSguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHaliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSguCloth(on root: SCNNode) {
        if root.childNode(withName: "htSguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHaliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSguBase(on root: SCNNode) {
        if root.childNode(withName: "htSguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHaliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSguShadow(on root: SCNNode) {
        if root.childNode(withName: "htSguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSguShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHaliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHaliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
