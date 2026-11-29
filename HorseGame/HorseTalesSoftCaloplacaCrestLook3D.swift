import SceneKit
import UIKit

/// Soft HT SoftCaloplacaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaloplacaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCaqBlooms(on: root)
        addCaqStems(on: root)
        addCaqLeaves(on: root)
        addCaqBees(on: root)
        addCaqDew(on: root)
        addCaqGrass(on: root)
        addCaqButterfly(on: root)
        addCaqStone(on: root)
        addCaqSoil(on: root)
        addCaqCloth(on: root)
        addCaqBase(on: root)
        addCaqShadow(on: root)
        polishSoftCaloplacaCrestMaterials(on: root)
    }

    private static func addCaqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCaqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaloplacaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaqStems(on root: SCNNode) {
        if root.childNode(withName: "htCaqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaloplacaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCaqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaloplacaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCaqBees(on root: SCNNode) {
        if root.childNode(withName: "htCaqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaloplacaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaqDew(on root: SCNNode) {
        if root.childNode(withName: "htCaqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaloplacaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCaqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCaqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaloplacaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCaqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCaqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaloplacaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaqStone(on root: SCNNode) {
        if root.childNode(withName: "htCaqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaloplacaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCaqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaloplacaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCaqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaloplacaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaqBase(on root: SCNNode) {
        if root.childNode(withName: "htCaqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaloplacaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCaqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaloplacaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaloplacaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
