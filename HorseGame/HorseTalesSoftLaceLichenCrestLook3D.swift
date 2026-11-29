import SceneKit
import UIKit

/// Soft HT SoftLaceLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaceLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLacBlooms(on: root)
        addLacStems(on: root)
        addLacLeaves(on: root)
        addLacBees(on: root)
        addLacDew(on: root)
        addLacGrass(on: root)
        addLacButterfly(on: root)
        addLacStone(on: root)
        addLacSoil(on: root)
        addLacCloth(on: root)
        addLacBase(on: root)
        addLacShadow(on: root)
        polishSoftLaceLichenCrestMaterials(on: root)
    }

    private static func addLacBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLacBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaceLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLacStems(on root: SCNNode) {
        if root.childNode(withName: "htLacStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaceLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLacLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLacLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaceLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLacBees(on root: SCNNode) {
        if root.childNode(withName: "htLacBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaceLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLacDew(on root: SCNNode) {
        if root.childNode(withName: "htLacDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaceLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLacGrass(on root: SCNNode) {
        if root.childNode(withName: "htLacGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaceLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLacButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLacButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaceLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLacStone(on root: SCNNode) {
        if root.childNode(withName: "htLacStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaceLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLacSoil(on root: SCNNode) {
        if root.childNode(withName: "htLacSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaceLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLacCloth(on root: SCNNode) {
        if root.childNode(withName: "htLacCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaceLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLacBase(on root: SCNNode) {
        if root.childNode(withName: "htLacBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaceLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLacShadow(on root: SCNNode) {
        if root.childNode(withName: "htLacShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLacShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaceLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaceLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
