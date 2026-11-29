import SceneKit
import UIKit

/// Soft HT SoftEasternWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasternWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEwwBlooms(on: root)
        addEwwStems(on: root)
        addEwwLeaves(on: root)
        addEwwBees(on: root)
        addEwwDew(on: root)
        addEwwGrass(on: root)
        addEwwButterfly(on: root)
        addEwwStone(on: root)
        addEwwSoil(on: root)
        addEwwCloth(on: root)
        addEwwBase(on: root)
        addEwwShadow(on: root)
        polishSoftEasternWheatCrestMaterials(on: root)
    }

    private static func addEwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasternWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwwStems(on root: SCNNode) {
        if root.childNode(withName: "htEwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasternWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasternWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEwwBees(on root: SCNNode) {
        if root.childNode(withName: "htEwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasternWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwwDew(on root: SCNNode) {
        if root.childNode(withName: "htEwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasternWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htEwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasternWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasternWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwwStone(on root: SCNNode) {
        if root.childNode(withName: "htEwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasternWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htEwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htEwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwwBase(on root: SCNNode) {
        if root.childNode(withName: "htEwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htEwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasternWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
