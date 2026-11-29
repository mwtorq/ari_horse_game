import SceneKit
import UIKit

/// Soft HT SoftGarnetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGarnetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKmwBlooms(on: root)
        addKmwStems(on: root)
        addKmwLeaves(on: root)
        addKmwBees(on: root)
        addKmwDew(on: root)
        addKmwGrass(on: root)
        addKmwButterfly(on: root)
        addKmwStone(on: root)
        addKmwSoil(on: root)
        addKmwCloth(on: root)
        addKmwBase(on: root)
        addKmwShadow(on: root)
        polishSoftGarnetMossCrestMaterials(on: root)
    }

    private static func addKmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGarnetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmwStems(on root: SCNNode) {
        if root.childNode(withName: "htKmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGarnetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGarnetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKmwBees(on root: SCNNode) {
        if root.childNode(withName: "htKmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGarnetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmwDew(on root: SCNNode) {
        if root.childNode(withName: "htKmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGarnetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGarnetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGarnetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmwStone(on root: SCNNode) {
        if root.childNode(withName: "htKmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGarnetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGarnetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGarnetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmwBase(on root: SCNNode) {
        if root.childNode(withName: "htKmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGarnetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGarnetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGarnetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
