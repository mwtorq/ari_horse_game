import SceneKit
import UIKit

/// Soft HT SoftSlipStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlipStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUEBlooms(on: root)
        addCUEStems(on: root)
        addCUELeaves(on: root)
        addCUEBees(on: root)
        addCUEDew(on: root)
        addCUEGrass(on: root)
        addCUEButterfly(on: root)
        addCUEStone(on: root)
        addCUESoil(on: root)
        addCUECloth(on: root)
        addCUEBase(on: root)
        addCUEShadow(on: root)
        polishSoftSlipStoneMossCrestMaterials(on: root)
    }

    private static func addCUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlipStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUEStems(on root: SCNNode) {
        if root.childNode(withName: "htCUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlipStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlipStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUEBees(on root: SCNNode) {
        if root.childNode(withName: "htCUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlipStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUEDew(on root: SCNNode) {
        if root.childNode(withName: "htCUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlipStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlipStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlipStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUEStone(on root: SCNNode) {
        if root.childNode(withName: "htCUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlipStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUESoil(on root: SCNNode) {
        if root.childNode(withName: "htCUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUECloth(on root: SCNNode) {
        if root.childNode(withName: "htCUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUEBase(on root: SCNNode) {
        if root.childNode(withName: "htCUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlipStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
