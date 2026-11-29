import SceneKit
import UIKit

/// Soft HT SoftTabascoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTabascoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTabBlooms(on: root)
        addTabStems(on: root)
        addTabLeaves(on: root)
        addTabBees(on: root)
        addTabDew(on: root)
        addTabGrass(on: root)
        addTabButterfly(on: root)
        addTabStone(on: root)
        addTabSoil(on: root)
        addTabCloth(on: root)
        addTabBase(on: root)
        addTabShadow(on: root)
        polishSoftTabascoCrestMaterials(on: root)
    }

    private static func addTabBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTabBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTabascoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTabStems(on root: SCNNode) {
        if root.childNode(withName: "htTabStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTabascoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTabLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTabLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTabascoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTabBees(on root: SCNNode) {
        if root.childNode(withName: "htTabBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTabascoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTabDew(on root: SCNNode) {
        if root.childNode(withName: "htTabDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTabascoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTabGrass(on root: SCNNode) {
        if root.childNode(withName: "htTabGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTabascoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTabButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTabButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTabascoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTabStone(on root: SCNNode) {
        if root.childNode(withName: "htTabStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTabascoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTabSoil(on root: SCNNode) {
        if root.childNode(withName: "htTabSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTabascoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTabCloth(on root: SCNNode) {
        if root.childNode(withName: "htTabCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTabascoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTabBase(on root: SCNNode) {
        if root.childNode(withName: "htTabBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTabascoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTabShadow(on root: SCNNode) {
        if root.childNode(withName: "htTabShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTabShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTabascoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTabascoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
