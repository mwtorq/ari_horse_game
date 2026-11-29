import SceneKit
import UIKit

/// Soft HT SoftWhipHolderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhipHolderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEIBlooms(on: root)
        addBEIStems(on: root)
        addBEILeaves(on: root)
        addBEIBees(on: root)
        addBEIDew(on: root)
        addBEIGrass(on: root)
        addBEIButterfly(on: root)
        addBEIStone(on: root)
        addBEISoil(on: root)
        addBEICloth(on: root)
        addBEIBase(on: root)
        addBEIShadow(on: root)
        polishSoftWhipHolderMossCrestMaterials(on: root)
    }

    private static func addBEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhipHolderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEIStems(on root: SCNNode) {
        if root.childNode(withName: "htBEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhipHolderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhipHolderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEIBees(on root: SCNNode) {
        if root.childNode(withName: "htBEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhipHolderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEIDew(on root: SCNNode) {
        if root.childNode(withName: "htBEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhipHolderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhipHolderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhipHolderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEIStone(on root: SCNNode) {
        if root.childNode(withName: "htBEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhipHolderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEISoil(on root: SCNNode) {
        if root.childNode(withName: "htBEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhipHolderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEICloth(on root: SCNNode) {
        if root.childNode(withName: "htBEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhipHolderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEIBase(on root: SCNNode) {
        if root.childNode(withName: "htBEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhipHolderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhipHolderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhipHolderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
