import SceneKit
import UIKit

/// Soft HT SoftGuyLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuyLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNqjBlooms(on: root)
        addNqjStems(on: root)
        addNqjLeaves(on: root)
        addNqjBees(on: root)
        addNqjDew(on: root)
        addNqjGrass(on: root)
        addNqjButterfly(on: root)
        addNqjStone(on: root)
        addNqjSoil(on: root)
        addNqjCloth(on: root)
        addNqjBase(on: root)
        addNqjShadow(on: root)
        polishSoftGuyLineMossCrestMaterials(on: root)
    }

    private static func addNqjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNqjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuyLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqjStems(on root: SCNNode) {
        if root.childNode(withName: "htNqjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuyLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNqjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNqjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuyLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNqjBees(on root: SCNNode) {
        if root.childNode(withName: "htNqjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuyLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqjDew(on root: SCNNode) {
        if root.childNode(withName: "htNqjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuyLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNqjGrass(on root: SCNNode) {
        if root.childNode(withName: "htNqjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuyLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNqjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNqjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuyLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqjStone(on root: SCNNode) {
        if root.childNode(withName: "htNqjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuyLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNqjSoil(on root: SCNNode) {
        if root.childNode(withName: "htNqjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGuyLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqjCloth(on root: SCNNode) {
        if root.childNode(withName: "htNqjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGuyLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqjBase(on root: SCNNode) {
        if root.childNode(withName: "htNqjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGuyLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqjShadow(on root: SCNNode) {
        if root.childNode(withName: "htNqjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGuyLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuyLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
