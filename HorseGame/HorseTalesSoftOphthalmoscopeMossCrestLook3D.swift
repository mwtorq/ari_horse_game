import SceneKit
import UIKit

/// Soft HT SoftOphthalmoscopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOphthalmoscopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKABlooms(on: root)
        addCKAStems(on: root)
        addCKALeaves(on: root)
        addCKABees(on: root)
        addCKADew(on: root)
        addCKAGrass(on: root)
        addCKAButterfly(on: root)
        addCKAStone(on: root)
        addCKASoil(on: root)
        addCKACloth(on: root)
        addCKABase(on: root)
        addCKAShadow(on: root)
        polishSoftOphthalmoscopeMossCrestMaterials(on: root)
    }

    private static func addCKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOphthalmoscopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKAStems(on root: SCNNode) {
        if root.childNode(withName: "htCKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOphthalmoscopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOphthalmoscopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKABees(on root: SCNNode) {
        if root.childNode(withName: "htCKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOphthalmoscopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKADew(on root: SCNNode) {
        if root.childNode(withName: "htCKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOphthalmoscopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOphthalmoscopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOphthalmoscopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKAStone(on root: SCNNode) {
        if root.childNode(withName: "htCKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOphthalmoscopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKASoil(on root: SCNNode) {
        if root.childNode(withName: "htCKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOphthalmoscopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKACloth(on root: SCNNode) {
        if root.childNode(withName: "htCKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOphthalmoscopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKABase(on root: SCNNode) {
        if root.childNode(withName: "htCKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOphthalmoscopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOphthalmoscopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOphthalmoscopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
