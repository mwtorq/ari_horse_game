import SceneKit
import UIKit

/// Soft HT SoftCraneNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCraneNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLIBlooms(on: root)
        addBLIStems(on: root)
        addBLILeaves(on: root)
        addBLIBees(on: root)
        addBLIDew(on: root)
        addBLIGrass(on: root)
        addBLIButterfly(on: root)
        addBLIStone(on: root)
        addBLISoil(on: root)
        addBLICloth(on: root)
        addBLIBase(on: root)
        addBLIShadow(on: root)
        polishSoftCraneNestMossCrestMaterials(on: root)
    }

    private static func addBLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCraneNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLIStems(on root: SCNNode) {
        if root.childNode(withName: "htBLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCraneNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCraneNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLIBees(on root: SCNNode) {
        if root.childNode(withName: "htBLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCraneNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLIDew(on root: SCNNode) {
        if root.childNode(withName: "htBLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCraneNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCraneNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCraneNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLIStone(on root: SCNNode) {
        if root.childNode(withName: "htBLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCraneNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLISoil(on root: SCNNode) {
        if root.childNode(withName: "htBLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCraneNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLICloth(on root: SCNNode) {
        if root.childNode(withName: "htBLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCraneNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLIBase(on root: SCNNode) {
        if root.childNode(withName: "htBLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCraneNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCraneNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCraneNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
