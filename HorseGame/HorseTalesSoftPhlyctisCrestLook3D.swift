import SceneKit
import UIKit

/// Soft HT SoftPhlyctisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhlyctisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAgwBlooms(on: root)
        addAgwStems(on: root)
        addAgwLeaves(on: root)
        addAgwBees(on: root)
        addAgwDew(on: root)
        addAgwGrass(on: root)
        addAgwButterfly(on: root)
        addAgwStone(on: root)
        addAgwSoil(on: root)
        addAgwCloth(on: root)
        addAgwBase(on: root)
        addAgwShadow(on: root)
        polishSoftPhlyctisCrestMaterials(on: root)
    }

    private static func addAgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhlyctisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAgwStems(on root: SCNNode) {
        if root.childNode(withName: "htAgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhlyctisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhlyctisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAgwBees(on root: SCNNode) {
        if root.childNode(withName: "htAgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhlyctisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAgwDew(on root: SCNNode) {
        if root.childNode(withName: "htAgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhlyctisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhlyctisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhlyctisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAgwStone(on root: SCNNode) {
        if root.childNode(withName: "htAgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhlyctisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhlyctisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhlyctisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAgwBase(on root: SCNNode) {
        if root.childNode(withName: "htAgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhlyctisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhlyctisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhlyctisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
