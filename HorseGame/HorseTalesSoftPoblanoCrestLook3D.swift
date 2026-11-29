import SceneKit
import UIKit

/// Soft HT SoftPoblanoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoblanoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPocBlooms(on: root)
        addPocStems(on: root)
        addPocLeaves(on: root)
        addPocBees(on: root)
        addPocDew(on: root)
        addPocGrass(on: root)
        addPocButterfly(on: root)
        addPocStone(on: root)
        addPocSoil(on: root)
        addPocCloth(on: root)
        addPocBase(on: root)
        addPocShadow(on: root)
        polishSoftPoblanoCrestMaterials(on: root)
    }

    private static func addPocBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPocBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoblanoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPocStems(on root: SCNNode) {
        if root.childNode(withName: "htPocStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoblanoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPocLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPocLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoblanoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPocBees(on root: SCNNode) {
        if root.childNode(withName: "htPocBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoblanoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPocDew(on root: SCNNode) {
        if root.childNode(withName: "htPocDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoblanoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPocGrass(on root: SCNNode) {
        if root.childNode(withName: "htPocGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoblanoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPocButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPocButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoblanoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPocStone(on root: SCNNode) {
        if root.childNode(withName: "htPocStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoblanoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPocSoil(on root: SCNNode) {
        if root.childNode(withName: "htPocSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoblanoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPocCloth(on root: SCNNode) {
        if root.childNode(withName: "htPocCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoblanoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPocBase(on root: SCNNode) {
        if root.childNode(withName: "htPocBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoblanoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPocShadow(on root: SCNNode) {
        if root.childNode(withName: "htPocShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPocShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoblanoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoblanoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
