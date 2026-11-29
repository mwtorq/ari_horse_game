import SceneKit
import UIKit

/// Soft HT SoftCollemaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCollemaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCopBlooms(on: root)
        addCopStems(on: root)
        addCopLeaves(on: root)
        addCopBees(on: root)
        addCopDew(on: root)
        addCopGrass(on: root)
        addCopButterfly(on: root)
        addCopStone(on: root)
        addCopSoil(on: root)
        addCopCloth(on: root)
        addCopBase(on: root)
        addCopShadow(on: root)
        polishSoftCollemaCrestMaterials(on: root)
    }

    private static func addCopBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCopBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCollemaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCopStems(on root: SCNNode) {
        if root.childNode(withName: "htCopStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCollemaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCopLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCopLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCollemaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCopBees(on root: SCNNode) {
        if root.childNode(withName: "htCopBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCollemaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCopDew(on root: SCNNode) {
        if root.childNode(withName: "htCopDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCollemaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCopGrass(on root: SCNNode) {
        if root.childNode(withName: "htCopGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCollemaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCopButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCopButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCollemaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCopStone(on root: SCNNode) {
        if root.childNode(withName: "htCopStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCollemaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCopSoil(on root: SCNNode) {
        if root.childNode(withName: "htCopSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCollemaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCopCloth(on root: SCNNode) {
        if root.childNode(withName: "htCopCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCollemaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCopBase(on root: SCNNode) {
        if root.childNode(withName: "htCopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCollemaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCopShadow(on root: SCNNode) {
        if root.childNode(withName: "htCopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCopShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCollemaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCollemaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
