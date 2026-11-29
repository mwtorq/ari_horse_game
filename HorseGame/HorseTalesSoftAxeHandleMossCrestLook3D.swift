import SceneKit
import UIKit

/// Soft HT SoftAxeHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAxeHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKPBlooms(on: root)
        addDKPStems(on: root)
        addDKPLeaves(on: root)
        addDKPBees(on: root)
        addDKPDew(on: root)
        addDKPGrass(on: root)
        addDKPButterfly(on: root)
        addDKPStone(on: root)
        addDKPSoil(on: root)
        addDKPCloth(on: root)
        addDKPBase(on: root)
        addDKPShadow(on: root)
        polishSoftAxeHandleMossCrestMaterials(on: root)
    }

    private static func addDKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAxeHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKPStems(on root: SCNNode) {
        if root.childNode(withName: "htDKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAxeHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAxeHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKPBees(on root: SCNNode) {
        if root.childNode(withName: "htDKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAxeHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKPDew(on root: SCNNode) {
        if root.childNode(withName: "htDKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAxeHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAxeHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAxeHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKPStone(on root: SCNNode) {
        if root.childNode(withName: "htDKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAxeHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKPBase(on root: SCNNode) {
        if root.childNode(withName: "htDKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAxeHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
