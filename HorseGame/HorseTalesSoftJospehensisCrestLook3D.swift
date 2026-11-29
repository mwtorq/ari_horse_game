import SceneKit
import UIKit

/// Soft HT SoftJospehensisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJospehensisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGgwBlooms(on: root)
        addGgwStems(on: root)
        addGgwLeaves(on: root)
        addGgwBees(on: root)
        addGgwDew(on: root)
        addGgwGrass(on: root)
        addGgwButterfly(on: root)
        addGgwStone(on: root)
        addGgwSoil(on: root)
        addGgwCloth(on: root)
        addGgwBase(on: root)
        addGgwShadow(on: root)
        polishSoftJospehensisCrestMaterials(on: root)
    }

    private static func addGgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJospehensisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGgwStems(on root: SCNNode) {
        if root.childNode(withName: "htGgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJospehensisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJospehensisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGgwBees(on root: SCNNode) {
        if root.childNode(withName: "htGgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJospehensisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGgwDew(on root: SCNNode) {
        if root.childNode(withName: "htGgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJospehensisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htGgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJospehensisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJospehensisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGgwStone(on root: SCNNode) {
        if root.childNode(withName: "htGgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJospehensisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htGgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJospehensisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htGgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJospehensisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGgwBase(on root: SCNNode) {
        if root.childNode(withName: "htGgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJospehensisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htGgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGgwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJospehensisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJospehensisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
