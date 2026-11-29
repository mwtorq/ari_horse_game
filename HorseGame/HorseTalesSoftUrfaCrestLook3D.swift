import SceneKit
import UIKit

/// Soft HT SoftUrfaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUrfaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUrfBlooms(on: root)
        addUrfStems(on: root)
        addUrfLeaves(on: root)
        addUrfBees(on: root)
        addUrfDew(on: root)
        addUrfGrass(on: root)
        addUrfButterfly(on: root)
        addUrfStone(on: root)
        addUrfSoil(on: root)
        addUrfCloth(on: root)
        addUrfBase(on: root)
        addUrfShadow(on: root)
        polishSoftUrfaCrestMaterials(on: root)
    }

    private static func addUrfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUrfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUrfaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUrfStems(on root: SCNNode) {
        if root.childNode(withName: "htUrfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUrfaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUrfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUrfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUrfaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUrfBees(on root: SCNNode) {
        if root.childNode(withName: "htUrfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUrfaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUrfDew(on root: SCNNode) {
        if root.childNode(withName: "htUrfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUrfaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUrfGrass(on root: SCNNode) {
        if root.childNode(withName: "htUrfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUrfaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUrfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUrfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUrfaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUrfStone(on root: SCNNode) {
        if root.childNode(withName: "htUrfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUrfaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUrfSoil(on root: SCNNode) {
        if root.childNode(withName: "htUrfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUrfCloth(on root: SCNNode) {
        if root.childNode(withName: "htUrfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUrfBase(on root: SCNNode) {
        if root.childNode(withName: "htUrfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUrfShadow(on root: SCNNode) {
        if root.childNode(withName: "htUrfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUrfShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrfaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUrfaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
