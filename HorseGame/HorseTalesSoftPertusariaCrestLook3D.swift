import SceneKit
import UIKit

/// Soft HT SoftPertusariaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPertusariaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWgwBlooms(on: root)
        addWgwStems(on: root)
        addWgwLeaves(on: root)
        addWgwBees(on: root)
        addWgwDew(on: root)
        addWgwGrass(on: root)
        addWgwButterfly(on: root)
        addWgwStone(on: root)
        addWgwSoil(on: root)
        addWgwCloth(on: root)
        addWgwBase(on: root)
        addWgwShadow(on: root)
        polishSoftPertusariaCrestMaterials(on: root)
    }

    private static func addWgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPertusariaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgwStems(on root: SCNNode) {
        if root.childNode(withName: "htWgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPertusariaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPertusariaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWgwBees(on root: SCNNode) {
        if root.childNode(withName: "htWgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPertusariaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgwDew(on root: SCNNode) {
        if root.childNode(withName: "htWgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPertusariaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPertusariaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPertusariaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgwStone(on root: SCNNode) {
        if root.childNode(withName: "htWgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPertusariaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPertusariaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPertusariaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgwBase(on root: SCNNode) {
        if root.childNode(withName: "htWgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPertusariaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPertusariaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPertusariaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
