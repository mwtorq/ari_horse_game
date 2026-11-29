import SceneKit
import UIKit

/// Soft HT SoftEntryGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEntryGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAEBlooms(on: root)
        addBAEStems(on: root)
        addBAELeaves(on: root)
        addBAEBees(on: root)
        addBAEDew(on: root)
        addBAEGrass(on: root)
        addBAEButterfly(on: root)
        addBAEStone(on: root)
        addBAESoil(on: root)
        addBAECloth(on: root)
        addBAEBase(on: root)
        addBAEShadow(on: root)
        polishSoftEntryGateMossCrestMaterials(on: root)
    }

    private static func addBAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEntryGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAEStems(on root: SCNNode) {
        if root.childNode(withName: "htBAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEntryGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEntryGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAEBees(on root: SCNNode) {
        if root.childNode(withName: "htBAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEntryGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAEDew(on root: SCNNode) {
        if root.childNode(withName: "htBAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEntryGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEntryGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEntryGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAEStone(on root: SCNNode) {
        if root.childNode(withName: "htBAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEntryGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAESoil(on root: SCNNode) {
        if root.childNode(withName: "htBAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEntryGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAECloth(on root: SCNNode) {
        if root.childNode(withName: "htBAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEntryGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAEBase(on root: SCNNode) {
        if root.childNode(withName: "htBAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEntryGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEntryGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEntryGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
