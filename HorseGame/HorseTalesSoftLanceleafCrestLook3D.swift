import SceneKit
import UIKit

/// Soft HT SoftLanceleafCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLanceleafCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLnxBlooms(on: root)
        addLnxStems(on: root)
        addLnxLeaves(on: root)
        addLnxBees(on: root)
        addLnxDew(on: root)
        addLnxGrass(on: root)
        addLnxButterfly(on: root)
        addLnxStone(on: root)
        addLnxSoil(on: root)
        addLnxCloth(on: root)
        addLnxBase(on: root)
        addLnxShadow(on: root)
        polishSoftLanceleafCrestMaterials(on: root)
    }

    private static func addLnxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLnxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLanceleafCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnxStems(on root: SCNNode) {
        if root.childNode(withName: "htLnxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLanceleafCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLnxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLanceleafCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLnxBees(on root: SCNNode) {
        if root.childNode(withName: "htLnxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLanceleafCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnxDew(on root: SCNNode) {
        if root.childNode(withName: "htLnxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLanceleafCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLnxGrass(on root: SCNNode) {
        if root.childNode(withName: "htLnxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLanceleafCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLnxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLnxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLanceleafCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnxStone(on root: SCNNode) {
        if root.childNode(withName: "htLnxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLanceleafCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnxSoil(on root: SCNNode) {
        if root.childNode(withName: "htLnxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLanceleafCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnxCloth(on root: SCNNode) {
        if root.childNode(withName: "htLnxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLanceleafCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnxBase(on root: SCNNode) {
        if root.childNode(withName: "htLnxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLanceleafCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnxShadow(on root: SCNNode) {
        if root.childNode(withName: "htLnxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLanceleafCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLanceleafCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
