import SceneKit
import UIKit

/// Soft HT SoftRusavskiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRusavskiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addInwBlooms(on: root)
        addInwStems(on: root)
        addInwLeaves(on: root)
        addInwBees(on: root)
        addInwDew(on: root)
        addInwGrass(on: root)
        addInwButterfly(on: root)
        addInwStone(on: root)
        addInwSoil(on: root)
        addInwCloth(on: root)
        addInwBase(on: root)
        addInwShadow(on: root)
        polishSoftRusavskiaCrestMaterials(on: root)
    }

    private static func addInwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htInwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRusavskiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInwStems(on root: SCNNode) {
        if root.childNode(withName: "htInwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRusavskiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htInwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRusavskiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addInwBees(on root: SCNNode) {
        if root.childNode(withName: "htInwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRusavskiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInwDew(on root: SCNNode) {
        if root.childNode(withName: "htInwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRusavskiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addInwGrass(on root: SCNNode) {
        if root.childNode(withName: "htInwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRusavskiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addInwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htInwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRusavskiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInwStone(on root: SCNNode) {
        if root.childNode(withName: "htInwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRusavskiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInwSoil(on root: SCNNode) {
        if root.childNode(withName: "htInwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRusavskiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInwCloth(on root: SCNNode) {
        if root.childNode(withName: "htInwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRusavskiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInwBase(on root: SCNNode) {
        if root.childNode(withName: "htInwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRusavskiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInwShadow(on root: SCNNode) {
        if root.childNode(withName: "htInwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRusavskiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRusavskiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
