import SceneKit
import UIKit

/// Soft HT SoftLicoriceCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLicoriceCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLidBlooms(on: root)
        addLidStems(on: root)
        addLidLeaves(on: root)
        addLidBees(on: root)
        addLidDew(on: root)
        addLidGrass(on: root)
        addLidButterfly(on: root)
        addLidStone(on: root)
        addLidSoil(on: root)
        addLidCloth(on: root)
        addLidBase(on: root)
        addLidShadow(on: root)
        polishSoftLicoriceCrestMaterials(on: root)
    }

    private static func addLidBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLidBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLicoriceCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLidStems(on root: SCNNode) {
        if root.childNode(withName: "htLidStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLicoriceCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLidLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLidLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLicoriceCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLidBees(on root: SCNNode) {
        if root.childNode(withName: "htLidBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLicoriceCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLidDew(on root: SCNNode) {
        if root.childNode(withName: "htLidDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLicoriceCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLidGrass(on root: SCNNode) {
        if root.childNode(withName: "htLidGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLicoriceCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLidButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLidButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLicoriceCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLidStone(on root: SCNNode) {
        if root.childNode(withName: "htLidStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLicoriceCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLidSoil(on root: SCNNode) {
        if root.childNode(withName: "htLidSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLicoriceCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLidCloth(on root: SCNNode) {
        if root.childNode(withName: "htLidCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLicoriceCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLidBase(on root: SCNNode) {
        if root.childNode(withName: "htLidBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLicoriceCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLidShadow(on root: SCNNode) {
        if root.childNode(withName: "htLidShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLidShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLicoriceCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLicoriceCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
